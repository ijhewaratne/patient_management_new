import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables/doctor_profile_table.dart';
import 'tables/patients_table.dart';
import 'tables/sessions_table.dart';
import 'tables/medications_table.dart';
import 'tables/prescriptions_table.dart';
import 'daos/doctor_dao.dart';
import 'daos/patients_dao.dart';
import 'daos/sessions_dao.dart';
import 'daos/medications_dao.dart';
import 'daos/prescriptions_dao.dart';
import 'drug_seeder.dart';

export 'tables/doctor_profile_table.dart';
export 'tables/patients_table.dart';
export 'tables/sessions_table.dart';
export 'tables/medications_table.dart';
export 'tables/prescriptions_table.dart';
export 'daos/doctor_dao.dart';
export 'daos/patients_dao.dart';
export 'daos/sessions_dao.dart';
export 'daos/medications_dao.dart';
export 'daos/prescriptions_dao.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    DoctorProfileTable,
    PatientsTable,
    SessionsTable,
    MedicationsTable,
    PrescriptionsTable,
    PrescriptionItemsTable,
    MedicationHistoryTable,
  ],
  daos: [
    DoctorDao,
    PatientsDao,
    SessionsDao,
    MedicationsDao,
    PrescriptionsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _enablePragmas();
          await DrugSeeder.seedIfEmpty(this);
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // Fix the medication_history table (wrong FK in v1) and seed drugs.
            await customStatement('DROP TABLE IF EXISTS medication_history');
            await m.createTable(medicationHistoryTable);
            await DrugSeeder.seedIfEmpty(this);
          }
        },
      );

  Future<void> _enablePragmas() async {
    await customStatement('PRAGMA journal_mode=WAL;');
    await customStatement('PRAGMA foreign_keys=ON;');
  }

  // Opens an encrypted database with a 32-byte Argon2id-derived key.
  // sqlcipher_flutter_libs links SQLCipher automatically on macOS/iOS/Windows
  // via CocoaPods / NuGet; on Android call applyWorkaroundToOpenSqlCipherOnOldAndroidVersions
  // before first use.
  static Future<AppDatabase> openWithKey(Uint8List key) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'mindrecord.db'));
    final hexKey =
        key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return AppDatabase(
      NativeDatabase.createInBackground(
        file,
        setup: (db) {
          db.execute("PRAGMA key = \"x'$hexKey'\";");
          db.execute('PRAGMA journal_mode=WAL;');
          db.execute('PRAGMA foreign_keys=ON;');
        },
      ),
    );
  }
}
