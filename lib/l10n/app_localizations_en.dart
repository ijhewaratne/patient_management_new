// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MindRecord';

  @override
  String get lockScreenTitle => 'Enter your PIN to continue';

  @override
  String get patientListTitle => 'Patients';

  @override
  String get newPatient => 'New Patient';

  @override
  String get sessionListTitle => 'Sessions';

  @override
  String get newSession => 'New Session';

  @override
  String get prescriptionTitle => 'Prescription';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get rxLabel => 'Rp';

  @override
  String get signatureLabel => 'Signature';

  @override
  String get dateLabel => 'Date';

  @override
  String get patientLabel => 'Patient';

  @override
  String get refNoLabel => 'Ref. No.';

  @override
  String get dobLabel => 'DOB';

  @override
  String get ageLabel => 'Age';

  @override
  String get slmcLabel => 'SLMC Reg. No.';
}
