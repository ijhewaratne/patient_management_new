import 'package:drift/drift.dart';
import 'patients_table.dart';

@DataClassName('Session')
class SessionsTable extends Table {
  @override
  String get tableName => 'sessions';

  TextColumn get id => text()();
  TextColumn get patientId =>
      text().references(PatientsTable, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get sessionDate => dateTime()();
  TextColumn get sessionType =>
      text().withDefault(const Constant('follow_up'))(); // 'initial'/'follow_up'/'emergency'
  TextColumn get chiefComplaint => text().withDefault(const Constant(''))();
  TextColumn get historyOfPresentingIllness =>
      text().withDefault(const Constant(''))();
  TextColumn get pastPsychiatricHistory =>
      text().withDefault(const Constant(''))();
  TextColumn get mentalStateExam =>
      text().withDefault(const Constant(''))(); // JSON or free text
  TextColumn get diagnoses =>
      text().withDefault(const Constant('[]'))(); // JSON array of ICD-10
  TextColumn get plan => text().withDefault(const Constant(''))();
  TextColumn get riskAssessment => text().withDefault(const Constant(''))();
  TextColumn get privateNotes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
