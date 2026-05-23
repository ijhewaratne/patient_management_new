import 'package:drift/drift.dart';
import '../database.dart';

part 'sessions_dao.g.dart';

@DriftAccessor(tables: [SessionsTable])
class SessionsDao extends DatabaseAccessor<AppDatabase>
    with _$SessionsDaoMixin {
  SessionsDao(super.db);

  Stream<List<Session>> watchPatientSessions(String patientId) =>
      (select(sessionsTable)
            ..where((t) => t.patientId.equals(patientId))
            ..orderBy([(t) => OrderingTerm.desc(t.sessionDate)]))
          .watch();

  Future<Session?> getSession(String id) =>
      (select(sessionsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<String> insertSession(SessionsTableCompanion data) =>
      into(sessionsTable).insert(data).then((_) => data.id.value);

  Future<bool> updateSession(SessionsTableCompanion data) =>
      update(sessionsTable).replace(data);

  Future<Session?> getLatestSession(String patientId) =>
      (select(sessionsTable)
            ..where((t) => t.patientId.equals(patientId))
            ..orderBy([(t) => OrderingTerm.desc(t.sessionDate)])
            ..limit(1))
          .getSingleOrNull();
}
