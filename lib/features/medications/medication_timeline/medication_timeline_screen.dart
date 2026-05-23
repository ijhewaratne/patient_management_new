import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;
import 'package:uuid/uuid.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../app/theme.dart' show AppTheme;
import '../../../shared/utils/date_utils.dart';

const _uuid = Uuid();

class MedicationTimelineTab extends ConsumerWidget {
  final String patientId;
  const MedicationTimelineTab({super.key, required this.patientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider)!;
    return StreamBuilder<List<MedicationHistory>>(
      stream: db.medicationsDao.watchPatientMedicationHistory(patientId),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final histories = snap.data!;
        if (histories.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.timeline_outlined,
                    size: 48,
                    color: Theme.of(context).colorScheme.outlineVariant),
                const SizedBox(height: 12),
                const Text('No medication history yet'),
                const SizedBox(height: 8),
                Text(
                  'History is created automatically\nwhen prescriptions are saved.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      fontSize: 12),
                ),
              ],
            ),
          );
        }

        return FutureBuilder<Map<String, Medication>>(
          future: _loadMedications(db, histories),
          builder: (context, medSnap) {
            final medMap = medSnap.data ?? {};
            return _TimelineView(
                histories: histories,
                medMap: medMap,
                patientId: patientId,
                db: db);
          },
        );
      },
    );
  }

  Future<Map<String, Medication>> _loadMedications(
      AppDatabase db, List<MedicationHistory> histories) async {
    final ids = histories.map((h) => h.medicationId).toSet();
    final result = <String, Medication>{};
    for (final id in ids) {
      final med = await db.medicationsDao.getMedication(id);
      if (med != null) result[id] = med;
    }
    return result;
  }
}

class _TimelineView extends StatefulWidget {
  final List<MedicationHistory> histories;
  final Map<String, Medication> medMap;
  final String patientId;
  final AppDatabase db;

  const _TimelineView({
    required this.histories,
    required this.medMap,
    required this.patientId,
    required this.db,
  });

  @override
  State<_TimelineView> createState() => _TimelineViewState();
}

class _TimelineViewState extends State<_TimelineView> {
  // Group histories by medicationId, keeping latest per drug at top
  late final Map<String, List<MedicationHistory>> _grouped;
  late final DateTime _rangeStart;
  late final DateTime _rangeEnd;
  // Drug classes that have ≥2 active drugs simultaneously
  late final Set<String> _duplicateActiveClasses;

  @override
  void initState() {
    super.initState();
    _grouped = {};
    for (final h in widget.histories) {
      _grouped.putIfAbsent(h.medicationId, () => []).add(h);
    }
    // Sort each drug's entries by startDate descending
    for (final list in _grouped.values) {
      list.sort((a, b) => b.startDate.compareTo(a.startDate));
    }

    final allStarts = widget.histories.map((h) => h.startDate);
    final allEnds = widget.histories.map((h) => h.endDate ?? DateTime.now());
    _rangeStart = allStarts.reduce((a, b) => a.isBefore(b) ? a : b);
    _rangeEnd = allEnds.reduce((a, b) => a.isAfter(b) ? a : b);

    // Count active drugs per class; flag any class with >1 active drug
    final activeClassCount = <String, int>{};
    for (final entry in _grouped.entries) {
      final med = widget.medMap[entry.key];
      if (med == null) continue;
      final isActive = entry.value.any((h) => h.endDate == null);
      if (isActive) {
        activeClassCount[med.drugClass] =
            (activeClassCount[med.drugClass] ?? 0) + 1;
      }
    }
    _duplicateActiveClasses = activeClassCount.entries
        .where((e) => e.value > 1)
        .map((e) => e.key)
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _legendRow(context),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            children: _grouped.entries.map((entry) {
              final med = widget.medMap[entry.key];
              final drugClass = med?.drugClass ?? 'other';
              final color = AppTheme.drugClassColor(drugClass);
              final warnings = _warnings(entry.value, med, drugClass);
              return _DrugRow(
                genericName: med?.genericName ?? entry.key,
                drugClass: drugClass,
                color: color,
                histories: entry.value,
                rangeStart: _rangeStart,
                rangeEnd: _rangeEnd,
                warnings: warnings,
                onTap: (h) => _showDetail(context, h, med),
                onAdd: () => _addHistory(context, entry.key),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _legendRow(BuildContext context) {
    final classes = [
      ('antipsychotic', 'Antipsychotic'),
      ('mood_stabiliser', 'Mood stabiliser'),
      ('antidepressant', 'Antidepressant'),
      ('benzodiazepine', 'Benzodiazepine'),
      ('other', 'Other'),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: classes
            .map((c) => Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Row(
                    children: [
                      Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                              color: AppTheme.drugClassColor(c.$1),
                              borderRadius: BorderRadius.circular(2))),
                      const SizedBox(width: 4),
                      Text(c.$2,
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }

  List<String> _warnings(
      List<MedicationHistory> entries, Medication? med, String drugClass) {
    final warnings = <String>[];
    final active = entries.where((h) => h.endDate == null).toList();
    if (active.isEmpty) return warnings;

    // Drug on the list > 24 months without a review note
    for (final h in active) {
      final months =
          DateTime.now().difference(h.startDate).inDays ~/ 30;
      if (months > 24 && h.notes.isEmpty) {
        warnings.add('On this drug for $months months — consider review');
      }
    }

    // Dual prescribing within the same class
    if (_duplicateActiveClasses.contains(drugClass)) {
      warnings.add('Another $drugClass is also active — dual prescribing');
    }

    // Controlled drug indicator
    if (med?.isControlled == true) {
      warnings.add('Controlled drug');
    }

    return warnings;
  }

  void _showDetail(
      BuildContext context, MedicationHistory h, Medication? med) {
    showModalBottomSheet(
      context: context,
      builder: (_) => _HistoryDetailSheet(history: h, medication: med),
      isScrollControlled: true,
    );
  }

  Future<void> _addHistory(BuildContext context, String medicationId) async {
    final med = widget.medMap[medicationId];
    if (med == null) return;
    await showDialog(
      context: context,
      builder: (_) => _AddHistoryDialog(
          medicationId: medicationId,
          genericName: med.genericName,
          patientId: widget.patientId,
          db: widget.db),
    );
  }
}

class _DrugRow extends StatelessWidget {
  final String genericName;
  final String drugClass;
  final Color color;
  final List<MedicationHistory> histories;
  final DateTime rangeStart;
  final DateTime rangeEnd;
  final List<String> warnings;
  final void Function(MedicationHistory) onTap;
  final VoidCallback onAdd;

  const _DrugRow({
    required this.genericName,
    required this.drugClass,
    required this.color,
    required this.histories,
    required this.rangeStart,
    required this.rangeEnd,
    required this.warnings,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final totalDays =
        rangeEnd.difference(rangeStart).inDays.clamp(1, 9999).toDouble();
    final hasActive = histories.any((h) => h.endDate == null);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 16,
                  decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(genericName,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ),
                if (hasActive)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('Active',
                        style: TextStyle(
                            color: color,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: onAdd,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.add_circle_outline,
                        size: 18,
                        color: Theme.of(context).colorScheme.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Timeline bars
            SizedBox(
              height: 20,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  return Stack(
                    children: [
                      // Background track
                      Container(
                        height: 8,
                        margin: const EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      // Bars for each history entry
                      ...histories.map((h) {
                        final start = h.startDate
                            .difference(rangeStart)
                            .inDays
                            .clamp(0, totalDays.toInt())
                            .toDouble();
                        final end = (h.endDate ?? DateTime.now())
                            .difference(rangeStart)
                            .inDays
                            .clamp(0, totalDays.toInt())
                            .toDouble();
                        final left = (start / totalDays) * width;
                        final barWidth =
                            ((end - start) / totalDays * width).clamp(4.0, width);
                        return Positioned(
                          left: left,
                          top: 6,
                          child: GestureDetector(
                            onTap: () => onTap(h),
                            child: Container(
                              width: barWidth,
                              height: 8,
                              decoration: BoxDecoration(
                                color: h.endDate == null
                                    ? color
                                    : color.withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  );
                },
              ),
            ),
            // Date range labels
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(formatMonthYear(rangeStart),
                    style: Theme.of(context).textTheme.labelSmall),
                Text(formatMonthYear(rangeEnd),
                    style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
            // Warnings
            if (warnings.isNotEmpty) ...[
              const SizedBox(height: 6),
              ...warnings.map((w) => Row(
                    children: [
                      Icon(
                          w.contains('Controlled')
                              ? Icons.lock_outline
                              : Icons.info_outline,
                          size: 14,
                          color: w.contains('Controlled')
                              ? Theme.of(context).colorScheme.error
                              : Colors.orange),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(w,
                            style: TextStyle(
                                fontSize: 11,
                                color: w.contains('Controlled')
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.orange[800])),
                      ),
                    ],
                  )),
            ],
          ],
        ),
      ),
    );
  }
}

class _HistoryDetailSheet extends StatelessWidget {
  final MedicationHistory history;
  final Medication? medication;
  const _HistoryDetailSheet({required this.history, required this.medication});

  @override
  Widget build(BuildContext context) {
    final h = history;
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.8,
      expand: false,
      builder: (_, ctrl) => ListView(
        controller: ctrl,
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(medication?.genericName ?? h.medicationId,
              style: Theme.of(context).textTheme.titleLarge),
          if (medication != null)
            Text(medication!.drugClass,
                style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 12)),
          const Divider(height: 24),
          _row('Started', formatDate(h.startDate)),
          _row('Ended',
              h.endDate != null ? formatDate(h.endDate!) : 'Still active'),
          if (h.maxDoseReached.isNotEmpty)
            _row('Max dose reached', h.maxDoseReached),
          if (h.reasonForStopping.isNotEmpty)
            _row('Reason for stopping', h.reasonForStopping),
          if (h.sideEffectsNoted.isNotEmpty)
            _row('Side effects', h.sideEffectsNoted),
          if (h.responseRating != null)
            _row('Response rating', '${h.responseRating}/5'),
          if (h.notes.isNotEmpty) _row('Notes', h.notes),
        ],
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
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

class _AddHistoryDialog extends StatefulWidget {
  final String medicationId;
  final String genericName;
  final String patientId;
  final AppDatabase db;

  const _AddHistoryDialog({
    required this.medicationId,
    required this.genericName,
    required this.patientId,
    required this.db,
  });

  @override
  State<_AddHistoryDialog> createState() => _AddHistoryDialogState();
}

class _AddHistoryDialogState extends State<_AddHistoryDialog> {
  DateTime _startDate = DateTime.now();
  final _doseCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add history — ${widget.genericName}'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Start date: ${formatDate(_startDate)}'),
              trailing: const Icon(Icons.calendar_today_outlined),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _startDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (picked != null) setState(() => _startDate = picked);
              },
            ),
            TextField(
              controller: _doseCtrl,
              decoration:
                  const InputDecoration(labelText: 'Starting dose'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              decoration: const InputDecoration(labelText: 'Notes'),
              maxLines: 2,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text('Add'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await widget.db.medicationsDao.insertMedicationHistory(
        MedicationHistoryTableCompanion(
          id: Value(_uuid.v4()),
          patientId: Value(widget.patientId),
          medicationId: Value(widget.medicationId),
          startDate: Value(_startDate),
          maxDoseReached: Value(_doseCtrl.text.trim()),
          notes: Value(_notesCtrl.text.trim()),
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _doseCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }
}
