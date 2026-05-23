import 'package:drift/drift.dart';
import '../database.dart';

part 'prescriptions_dao.g.dart';

@DriftAccessor(tables: [PrescriptionsTable, PrescriptionItemsTable])
class PrescriptionsDao extends DatabaseAccessor<AppDatabase>
    with _$PrescriptionsDaoMixin {
  PrescriptionsDao(super.db);

  Stream<List<Prescription>> watchPatientPrescriptions(String patientId) =>
      (select(prescriptionsTable)
            ..where(
              (t) =>
                  t.patientId.equals(patientId) &
                  t.isVoid.equals(false),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.issuedDate)]))
          .watch();

  Future<Prescription?> getPrescription(String id) =>
      (select(prescriptionsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<List<PrescriptionItem>> getPrescriptionItems(String prescriptionId) =>
      (select(prescriptionItemsTable)
            ..where((t) => t.prescriptionId.equals(prescriptionId))
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .get();

  Future<void> savePrescriptionWithItems({
    required PrescriptionsTableCompanion prescription,
    required List<PrescriptionItemsTableCompanion> items,
  }) =>
      transaction(() async {
        await into(prescriptionsTable).insertOnConflictUpdate(prescription);
        for (final item in items) {
          await into(prescriptionItemsTable).insertOnConflictUpdate(item);
        }
      });

  Future<void> markPrinted(String id) async {
    final rx = await getPrescription(id);
    if (rx == null) return;
    await (update(prescriptionsTable)..where((t) => t.id.equals(id))).write(
      PrescriptionsTableCompanion(
        printCount: Value(rx.printCount + 1),
        lastPrintedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> voidPrescription(String id) => (update(prescriptionsTable)
        ..where((t) => t.id.equals(id)))
      .write(const PrescriptionsTableCompanion(isVoid: Value(true)));
}
