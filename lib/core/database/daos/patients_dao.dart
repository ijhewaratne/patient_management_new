import 'package:drift/drift.dart';
import '../database.dart';

part 'patients_dao.g.dart';

@DriftAccessor(tables: [PatientsTable])
class PatientsDao extends DatabaseAccessor<AppDatabase> with _$PatientsDaoMixin {
  PatientsDao(super.db);

  Stream<List<Patient>> watchActivePatients() =>
      (select(patientsTable)
            ..where((t) => t.isArchived.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.fullName)]))
          .watch();

  Future<Patient?> getPatient(String id) =>
      (select(patientsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<String> insertPatient(PatientsTableCompanion data) =>
      into(patientsTable).insert(data).then((_) => data.id.value);

  Future<bool> updatePatient(PatientsTableCompanion data) =>
      update(patientsTable).replace(data);

  Future<void> archivePatient(String id) => (update(patientsTable)
        ..where((t) => t.id.equals(id)))
      .write(const PatientsTableCompanion(isArchived: Value(true)));

  Future<int> countActivePatients() async {
    final count = patientsTable.id.count();
    final query = selectOnly(patientsTable)
      ..addColumns([count])
      ..where(patientsTable.isArchived.equals(false));
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  Future<String> nextDisplayId() async {
    final n = await countActivePatients();
    return 'PT-${(n + 1).toString().padLeft(4, '0')}';
  }
}
