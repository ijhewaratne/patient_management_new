import 'package:drift/drift.dart';
import '../database.dart';

part 'doctor_dao.g.dart';

@DriftAccessor(tables: [DoctorProfileTable])
class DoctorDao extends DatabaseAccessor<AppDatabase> with _$DoctorDaoMixin {
  DoctorDao(super.db);

  Future<DoctorProfile?> getProfile() =>
      (select(doctorProfileTable)..limit(1)).getSingleOrNull();

  Future<int> upsertProfile(DoctorProfileTableCompanion data) =>
      into(doctorProfileTable).insertOnConflictUpdate(data);
}
