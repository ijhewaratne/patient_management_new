import 'package:drift/drift.dart';

@DataClassName('DoctorProfile')
class DoctorProfileTable extends Table {
  @override
  String get tableName => 'doctor_profile';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get fullName => text().withDefault(const Constant(''))();
  TextColumn get slmcRegistrationNo => text().withDefault(const Constant(''))();
  TextColumn get qualifications => text().withDefault(const Constant(''))();
  TextColumn get clinicName => text().withDefault(const Constant(''))();
  TextColumn get clinicAddress => text().withDefault(const Constant(''))();
  TextColumn get clinicPhone => text().withDefault(const Constant(''))();
  TextColumn get signatureImagePath => text().nullable()();
  TextColumn get prescriptionFooter => text().withDefault(const Constant(''))();
  TextColumn get defaultLanguage => text().withDefault(const Constant('en'))();
}
