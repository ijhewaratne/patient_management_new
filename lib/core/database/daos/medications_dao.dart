import 'package:drift/drift.dart';
import '../database.dart';

part 'medications_dao.g.dart';

@DriftAccessor(tables: [MedicationsTable, MedicationHistoryTable])
class MedicationsDao extends DatabaseAccessor<AppDatabase>
    with _$MedicationsDaoMixin {
  MedicationsDao(super.db);

  Future<int> countMedications() async {
    final count = await customSelect(
      'SELECT COUNT(*) AS c FROM medications',
      readsFrom: {medicationsTable},
    ).getSingle();
    return count.read<int>('c');
  }

  Future<List<Medication>> searchMedications(String query) {
    final q = '%${query.toLowerCase()}%';
    return (select(medicationsTable)
          ..where(
            (t) =>
                t.genericName.lower().like(q) |
                t.localBrandNames.lower().like(q),
          )
          ..limit(20))
        .get();
  }

  Future<Medication?> getMedication(String id) =>
      (select(medicationsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<void> insertMedication(MedicationsTableCompanion data) =>
      into(medicationsTable).insertOnConflictUpdate(data);

  Stream<List<MedicationHistory>> watchPatientMedicationHistory(
          String patientId) =>
      (select(medicationHistoryTable)
            ..where((t) => t.patientId.equals(patientId))
            ..orderBy([(t) => OrderingTerm.desc(t.startDate)]))
          .watch();

  Future<void> insertMedicationHistory(
          MedicationHistoryTableCompanion data) =>
      into(medicationHistoryTable).insert(data);

  Future<void> updateMedicationHistory(
          MedicationHistoryTableCompanion data) =>
      update(medicationHistoryTable).replace(data);

  Future<List<MedicationHistory>> getActiveMedications(String patientId) =>
      (select(medicationHistoryTable)
            ..where(
              (t) =>
                  t.patientId.equals(patientId) &
                  t.endDate.isNull(),
            ))
          .get();
}
