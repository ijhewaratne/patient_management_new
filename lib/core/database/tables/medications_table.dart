import 'package:drift/drift.dart';
import 'patients_table.dart';
import 'prescriptions_table.dart';

@DataClassName('Medication')
class MedicationsTable extends Table {
  @override
  String get tableName => 'medications';

  TextColumn get id => text()();
  TextColumn get genericName => text()();
  TextColumn get localBrandNames =>
      text().withDefault(const Constant('[]'))(); // JSON array
  TextColumn get drugClass =>
      text().withDefault(const Constant('other'))(); // antipsychotic/mood_stabiliser/etc.
  TextColumn get typicalDoseRange => text().withDefault(const Constant(''))();
  TextColumn get commonFrequencies =>
      text().withDefault(const Constant('[]'))(); // JSON array
  BoolColumn get isControlled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MedicationHistory')
class MedicationHistoryTable extends Table {
  @override
  String get tableName => 'medication_history';

  TextColumn get id => text()();
  TextColumn get patientId =>
      text().references(PatientsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get medicationId =>
      text().references(MedicationsTable, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get maxDoseReached => text().withDefault(const Constant(''))();
  TextColumn get reasonForStopping => text().withDefault(const Constant(''))();
  TextColumn get sideEffectsNoted => text().withDefault(const Constant(''))();
  IntColumn get responseRating => integer().nullable()(); // 1–5
  TextColumn get linkedPrescriptionId =>
      text().nullable().references(PrescriptionsTable, #id, onDelete: KeyAction.setNull)();
  TextColumn get notes => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}
