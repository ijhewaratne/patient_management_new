import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../shared/utils/date_utils.dart';
import '../../medications/medication_timeline/medication_timeline_screen.dart';

class PatientDetailScreen extends ConsumerWidget {
  final String patientId;
  const PatientDetailScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider)!;

    return FutureBuilder<Patient?>(
      future: db.patientsDao.getPatient(patientId),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        final patient = snap.data;
        if (patient == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Patient')),
            body: const Center(child: Text('Patient not found')),
          );
        }
        return _PatientDetailContent(patient: patient);
      },
    );
  }
}

class _PatientDetailContent extends ConsumerStatefulWidget {
  final Patient patient;
  const _PatientDetailContent({required this.patient});

  @override
  ConsumerState<_PatientDetailContent> createState() =>
      _PatientDetailContentState();
}

class _PatientDetailContentState
    extends ConsumerState<_PatientDetailContent>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.patient;

    return Scaffold(
      appBar: AppBar(
        title: Text(p.fullName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/patients/${p.id}/edit'),
          ),
          PopupMenuButton(
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'archive',
                child: Text('Archive Patient'),
              ),
            ],
            onSelected: (v) async {
              if (v == 'archive') {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Archive Patient?'),
                    content: const Text(
                        'The patient will be hidden but not deleted.'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel')),
                      FilledButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Archive')),
                    ],
                  ),
                );
                if (confirm == true && context.mounted) {
                  await ref
                      .read(databaseProvider)!
                      .patientsDao
                      .archivePatient(p.id);
                  if (context.mounted) context.go('/patients');
                }
              }
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Sessions'),
            Tab(text: 'Prescriptions'),
            Tab(text: 'Medications'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _OverviewTab(patient: p),
          _SessionsTab(patient: p),
          _PrescriptionsTab(patient: p),
          MedicationTimelineTab(patientId: p.id),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            context.push('/patients/${p.id}/sessions/new'),
        icon: const Icon(Icons.add),
        label: const Text('New Session'),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

class _OverviewTab extends StatelessWidget {
  final Patient patient;
  const _OverviewTab({required this.patient});

  @override
  Widget build(BuildContext context) {
    final p = patient;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoCard(title: 'Identity', children: [
          _row('ID', p.displayId),
          _row('Gender', _genderLabel(p.gender)),
          _row('Date of Birth',
              p.dateOfBirth != null ? formatDate(p.dateOfBirth) : '—'),
          if (p.dateOfBirth != null)
            _row('Age', '${ageFromDob(p.dateOfBirth!)} years'),
          _row('NIC / Passport', p.nicOrPassport ?? '—'),
        ]),
        const SizedBox(height: 12),
        _InfoCard(title: 'Contact', children: [
          _row('Phone', p.phone.isEmpty ? '—' : p.phone),
          _row('Address', p.address.isEmpty ? '—' : p.address),
        ]),
        const SizedBox(height: 12),
        _InfoCard(title: 'Emergency Contact', children: [
          _row('Name',
              p.emergencyContactName.isEmpty ? '—' : p.emergencyContactName),
          _row('Phone',
              p.emergencyContactPhone.isEmpty
                  ? '—'
                  : p.emergencyContactPhone),
        ]),
        if (p.notes.isNotEmpty) ...[
          const SizedBox(height: 12),
          _InfoCard(title: 'Notes', children: [
            Text(p.notes),
          ]),
        ],
      ],
    );
  }

  String _genderLabel(String? g) => switch (g) {
        'M' => 'Male',
        'F' => 'Female',
        'O' => 'Other',
        _ => '—',
      };

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 140,
              child: Text(label,
                  style: const TextStyle(fontWeight: FontWeight.w500)),
            ),
            Expanded(child: Text(value)),
          ],
        ),
      );
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _InfoCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary)),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _SessionsTab extends ConsumerWidget {
  final Patient patient;
  const _SessionsTab({required this.patient});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider)!;
    final stream =
        db.sessionsDao.watchPatientSessions(patient.id);

    return StreamBuilder<List<Session>>(
      stream: stream,
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final sessions = snap.data!;
        if (sessions.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.event_note_outlined,
                    size: 48,
                    color: Theme.of(context).colorScheme.outlineVariant),
                const SizedBox(height: 12),
                const Text('No sessions yet'),
              ],
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(8),
          itemCount: sessions.length,
          separatorBuilder: (ctx, _) => const SizedBox(height: 4),
          itemBuilder: (_, i) {
            final s = sessions[i];
            return Card(
              child: ListTile(
                leading: Icon(_sessionTypeIcon(s.sessionType)),
                title: Text(formatDateTime(s.sessionDate)),
                subtitle: Text([
                  _sessionTypeLabel(s.sessionType),
                  if (s.chiefComplaint.isNotEmpty) s.chiefComplaint,
                ].join(' · ')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(
                    '/patients/${patient.id}/sessions/${s.id}'),
              ),
            );
          },
        );
      },
    );
  }

  IconData _sessionTypeIcon(String type) => switch (type) {
        'initial' => Icons.person_add_outlined,
        'emergency' => Icons.emergency_outlined,
        _ => Icons.event_note_outlined,
      };

  String _sessionTypeLabel(String type) => switch (type) {
        'initial' => 'Initial',
        'emergency' => 'Emergency',
        _ => 'Follow-up',
      };
}

class _PrescriptionsTab extends ConsumerWidget {
  final Patient patient;
  const _PrescriptionsTab({required this.patient});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider)!;
    final stream =
        db.prescriptionsDao.watchPatientPrescriptions(patient.id);

    return StreamBuilder<List<Prescription>>(
      stream: stream,
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final prescriptions = snap.data!;
        if (prescriptions.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.medication_outlined,
                    size: 48,
                    color: Theme.of(context).colorScheme.outlineVariant),
                const SizedBox(height: 12),
                const Text('No prescriptions yet'),
                const SizedBox(height: 16),
                FilledButton.tonal(
                  onPressed: () => context
                      .push('/patients/${patient.id}/prescriptions/new'),
                  child: const Text('New Prescription'),
                ),
              ],
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(8),
          itemCount: prescriptions.length + 1,
          separatorBuilder: (ctx, _) => const SizedBox(height: 4),
          itemBuilder: (_, i) {
            if (i == 0) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: FilledButton.tonal(
                  onPressed: () => context
                      .push('/patients/${patient.id}/prescriptions/new'),
                  child: const Text('New Prescription'),
                ),
              );
            }
            final rx = prescriptions[i - 1];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.medication_outlined),
                title: Text(formatDate(rx.issuedDate)),
                subtitle: Text(rx.printCount > 0
                    ? 'Printed ${rx.printCount}x'
                    : 'Not yet printed'),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          },
        );
      },
    );
  }
}
