import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../shared/utils/date_utils.dart';

const _mseDomainLabels = {
  'appearance': 'Appearance & Behaviour',
  'speech': 'Speech',
  'mood': 'Mood & Affect',
  'thought_form': 'Thought Form',
  'thought_content': 'Thought Content',
  'perceptions': 'Perceptions',
  'cognition': 'Cognition',
  'insight': 'Insight & Judgement',
};

class SessionDetailScreen extends ConsumerWidget {
  final String patientId;
  final String sessionId;
  const SessionDetailScreen(
      {super.key, required this.patientId, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider)!;
    return FutureBuilder<Session?>(
      future: db.sessionsDao.getSession(sessionId),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        final s = snap.data;
        if (s == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Session not found')),
          );
        }
        return _SessionDetailContent(session: s, patientId: patientId);
      },
    );
  }
}

class _SessionDetailContent extends StatelessWidget {
  final Session session;
  final String patientId;
  const _SessionDetailContent(
      {required this.session, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final s = session;
    return Scaffold(
      appBar: AppBar(
        title: Text(formatDate(s.sessionDate)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push(
                '/patients/$patientId/sessions/${s.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.medication_outlined),
            tooltip: 'New Prescription',
            onPressed: () => context.push(
                '/patients/$patientId/prescriptions/new?sessionId=${s.id}'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _chip(_sessionTypeLabel(s.sessionType)),
          const SizedBox(height: 16),
          if (s.chiefComplaint.isNotEmpty) ...[
            _section(context, 'Chief Complaint'),
            Text(s.chiefComplaint),
            const SizedBox(height: 16),
          ],
          if (s.historyOfPresentingIllness.isNotEmpty) ...[
            _section(context, 'History of Presenting Illness'),
            Text(s.historyOfPresentingIllness),
            const SizedBox(height: 16),
          ],
          if (s.pastPsychiatricHistory.isNotEmpty) ...[
            _section(context, 'Past Psychiatric History'),
            Text(s.pastPsychiatricHistory),
            const SizedBox(height: 16),
          ],
          if (s.mentalStateExam.isNotEmpty)
            _mseWidget(context, s.mentalStateExam),
          _diagnosesWidget(context, s.diagnoses),
          if (s.plan.isNotEmpty) ...[
            _section(context, 'Plan'),
            Text(s.plan),
            const SizedBox(height: 16),
          ],
          if (s.riskAssessment.isNotEmpty) ...[
            _section(context, 'Risk Assessment'),
            Text(s.riskAssessment),
            const SizedBox(height: 16),
          ],
          if (s.privateNotes.isNotEmpty) ...[
            _section(context, 'Private Notes'),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .errorContainer
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lock_outline,
                      size: 16,
                      color: Theme.of(context).colorScheme.error),
                  const SizedBox(width: 8),
                  Expanded(child: Text(s.privateNotes)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _mseWidget(BuildContext context, String mseRaw) {
    try {
      final decoded = jsonDecode(mseRaw) as Map<String, dynamic>;
      if (decoded['_mode'] == 'structured') {
        final rows = _mseDomainLabels.entries
            .where((e) =>
                (decoded[e.key] as String? ?? '').isNotEmpty)
            .toList();
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _section(context, 'Mental State Examination'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: rows
                      .map((e) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e.value,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12)),
                                const SizedBox(height: 2),
                                Text(decoded[e.key] as String),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      }
    } catch (_) {}
    // Free-text fallback
    if (mseRaw.trim().isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _section(context, 'Mental State Examination'),
        Text(mseRaw),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _diagnosesWidget(BuildContext context, String diagnosesJson) {
    try {
      final decoded = jsonDecode(diagnosesJson) as List<dynamic>;
      if (decoded.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _section(context, 'Diagnoses'),
          ...decoded.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(d['code'] as String,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                              fontSize: 12)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(d['description'] as String)),
                  ],
                ),
              )),
          const SizedBox(height: 16),
        ],
      );
    } catch (_) {
      return const SizedBox.shrink();
    }
  }

  Widget _section(BuildContext context, String title) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary)),
      );

  Widget _chip(String label) => Chip(label: Text(label));

  String _sessionTypeLabel(String type) => switch (type) {
        'initial' => 'Initial Assessment',
        'emergency' => 'Emergency',
        _ => 'Follow-up',
      };
}
