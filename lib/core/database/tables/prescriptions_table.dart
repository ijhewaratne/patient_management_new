import 'package:drift/drift.dart';
import 'patients_table.dart';
import 'sessions_table.dart';

@DataClassName('Prescription')
class PrescriptionsTable extends Table {
  @override
  String get tableName => 'prescriptions';

  TextColumn get id => text()();
  TextColumn get patientId =>
      text().references(PatientsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get sessionId =>
      text().nullable().references(SessionsTable, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get issuedDate => dateTime()();
  TextColumn get language => text().withDefault(const Constant('en'))();
  IntColumn get printCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastPrintedAt => dateTime().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isVoid => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PrescriptionItem')
class PrescriptionItemsTable extends Table {
  @override
  String get tableName => 'prescription_items';

  TextColumn get id => text()();
  TextColumn get prescriptionId =>
      text().references(PrescriptionsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get medicationId => text()();
  TextColumn get brandPreference => text().withDefault(const Constant(''))();
  TextColumn get dose => text().withDefault(const Constant(''))();
  TextColumn get frequency => text().withDefault(const Constant(''))();
  IntColumn get durationDays => integer().withDefault(const Constant(30))();
  TextColumn get quantity => text().withDefault(const Constant(''))();
  TextColumn get instructions => text().withDefault(const Constant(''))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
