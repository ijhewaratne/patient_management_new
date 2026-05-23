import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;
import 'package:uuid/uuid.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/database/icd10_data.dart';
import '../../../shared/utils/date_utils.dart';

const _uuid = Uuid();

// MSE domain keys and labels
const _mseDomains = [
  ('appearance', 'Appearance & Behaviour'),
  ('speech', 'Speech'),
  ('mood', 'Mood & Affect'),
  ('thought_form', 'Thought Form'),
  ('thought_content', 'Thought Content'),
  ('perceptions', 'Perceptions'),
  ('cognition', 'Cognition'),
  ('insight', 'Insight & Judgement'),
];

class SessionFormScreen extends ConsumerStatefulWidget {
  final String patientId;
  final String? sessionId;
  const SessionFormScreen(
      {super.key, required this.patientId, this.sessionId});

  @override
  ConsumerState<SessionFormScreen> createState() => _SessionFormScreenState();
}

class _SessionFormScreenState extends ConsumerState<SessionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _chiefComplaintCtrl = TextEditingController();
  final _hpiCtrl = TextEditingController();
  final _pastPsychHistCtrl = TextEditingController();
  final _mseFreeCtrl = TextEditingController();
  final _planCtrl = TextEditingController();
  final _riskCtrl = TextEditingController();
  final _privateNotesCtrl = TextEditingController();

  // Structured MSE
  bool _mseStructured = false;
  final Map<String, TextEditingController> _mseFields = {
    for (final d in _mseDomains) d.$1: TextEditingController(),
  };

  // ICD-10 diagnoses
  List<Icd10Entry> _diagnoses = [];

  String _sessionType = 'follow_up';
  DateTime _sessionDate = DateTime.now();
  bool _loading = false;
  Session? _existing;

  @override
  void initState() {
    super.initState();
    if (widget.sessionId != null) _loadSession();
  }

  Future<void> _loadSession() async {
    final s = await ref
        .read(databaseProvider)!
        .sessionsDao
        .getSession(widget.sessionId!);
    if (s != null && mounted) {
      setState(() {
        _existing = s;
        _sessionType = s.sessionType;
        _sessionDate = s.sessionDate;
        _chiefComplaintCtrl.text = s.chiefComplaint;
        _hpiCtrl.text = s.historyOfPresentingIllness;
        _pastPsychHistCtrl.text = s.pastPsychiatricHistory;
        _planCtrl.text = s.plan;
        _riskCtrl.text = s.riskAssessment;
        _privateNotesCtrl.text = s.privateNotes;

        // Restore MSE
        try {
          final decoded = jsonDecode(s.mentalStateExam) as Map<String, dynamic>;
          if (decoded['_mode'] == 'structured') {
            _mseStructured = true;
            for (final d in _mseDomains) {
              _mseFields[d.$1]!.text = decoded[d.$1] ?? '';
            }
          } else {
            _mseFreeCtrl.text = s.mentalStateExam;
          }
        } catch (_) {
          _mseFreeCtrl.text = s.mentalStateExam;
        }

        // Restore diagnoses
        try {
          final decoded = jsonDecode(s.diagnoses) as List<dynamic>;
          _diagnoses = decoded
              .map((d) =>
                  Icd10Entry(d['code'] as String, d['description'] as String))
              .toList();
        } catch (_) {
          _diagnoses = [];
        }
      });
    }
  }

  String _buildMseJson() {
    if (!_mseStructured) return _mseFreeCtrl.text.trim();
    final map = <String, dynamic>{'_mode': 'structured'};
    for (final d in _mseDomains) {
      map[d.$1] = _mseFields[d.$1]!.text.trim();
    }
    return jsonEncode(map);
  }

  String _buildDiagnosesJson() {
    return jsonEncode(_diagnoses
        .map((e) => {'code': e.code, 'description': e.description})
        .toList());
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final db = ref.read(databaseProvider)!;
    try {
      final id = _existing?.id ?? _uuid.v4();
      final companion = SessionsTableCompanion(
        id: Value(id),
        patientId: Value(widget.patientId),
        sessionDate: Value(_sessionDate),
        sessionType: Value(_sessionType),
        chiefComplaint: Value(_chiefComplaintCtrl.text.trim()),
        historyOfPresentingIllness: Value(_hpiCtrl.text.trim()),
        pastPsychiatricHistory: Value(_pastPsychHistCtrl.text.trim()),
        mentalStateExam: Value(_buildMseJson()),
        plan: Value(_planCtrl.text.trim()),
        riskAssessment: Value(_riskCtrl.text.trim()),
        privateNotes: Value(_privateNotesCtrl.text.trim()),
        diagnoses: Value(_buildDiagnosesJson()),
        createdAt: Value(_existing?.createdAt ?? DateTime.now()),
        updatedAt: Value(DateTime.now()),
      );

      if (_existing == null) {
        await db.sessionsDao.insertSession(companion);
      } else {
        await db.sessionsDao.updateSession(companion);
      }

      if (mounted) {
        context.go('/patients/${widget.patientId}/sessions/$id');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'New Session' : 'Edit Session'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _row('Session Date', _dateButton()),
            const SizedBox(height: 12),
            _row(
              'Session Type',
              DropdownButtonFormField<String>(
                initialValue: _sessionType,
                decoration:
                    const InputDecoration(border: OutlineInputBorder()),
                items: const [
                  DropdownMenuItem(value: 'initial', child: Text('Initial')),
                  DropdownMenuItem(
                      value: 'follow_up', child: Text('Follow-up')),
                  DropdownMenuItem(
                      value: 'emergency', child: Text('Emergency')),
                ],
                onChanged: (v) => setState(() => _sessionType = v!),
              ),
            ),
            const SizedBox(height: 24),
            _section('Chief Complaint'),
            _multiField(_chiefComplaintCtrl, maxLines: 2),
            const SizedBox(height: 16),
            _section('History of Presenting Illness'),
            _multiField(_hpiCtrl, maxLines: 5),
            const SizedBox(height: 16),
            _section('Past Psychiatric History'),
            _multiField(_pastPsychHistCtrl, maxLines: 4),
            const SizedBox(height: 16),
            _mseSection(),
            const SizedBox(height: 16),
            _diagnosisSection(),
            const SizedBox(height: 16),
            _section('Plan'),
            _multiField(_planCtrl, maxLines: 4),
            const SizedBox(height: 16),
            _section('Risk Assessment'),
            _multiField(_riskCtrl, maxLines: 3),
            const SizedBox(height: 16),
            _section('Private Notes (never printed)'),
            _multiField(_privateNotesCtrl, maxLines: 3),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Save Session'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mseSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Mental State Examination',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary)),
            ),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Free text')),
                ButtonSegment(value: true, label: Text('Structured')),
              ],
              selected: {_mseStructured},
              onSelectionChanged: (s) =>
                  setState(() => _mseStructured = s.first),
              style: const ButtonStyle(
                  visualDensity: VisualDensity.compact),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (!_mseStructured)
          _multiField(_mseFreeCtrl,
              maxLines: 8,
              hint:
                  'Appearance, speech, mood, thought, perception, cognition, insight…')
        else
          ..._mseDomains.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextFormField(
                  controller: _mseFields[d.$1],
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: d.$2,
                    isDense: true,
                  ),
                ),
              )),
      ],
    );
  }

  Widget _diagnosisSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Diagnoses (ICD-10)',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary)),
            ),
            TextButton.icon(
              onPressed: _addDiagnosis,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add'),
            ),
          ],
        ),
        if (_diagnoses.isEmpty)
          Text('No diagnoses added',
              style: TextStyle(
                  color: Theme.of(context).colorScheme.outlineVariant))
        else
          ..._diagnoses.asMap().entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Card(
                    child: ListTile(
                      dense: true,
                      title: Text(e.value.code,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                      subtitle: Text(e.value.description),
                      trailing: IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () => setState(
                            () => _diagnoses.removeAt(e.key)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                ),
              ),
      ],
    );
  }

  Future<void> _addDiagnosis() async {
    final entry = await showDialog<Icd10Entry>(
      context: context,
      builder: (_) => const _Icd10SearchDialog(),
    );
    if (entry != null && !_diagnoses.any((d) => d.code == entry.code)) {
      setState(() => _diagnoses.add(entry));
    }
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary)),
      );

  Widget _row(String label, Widget child) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 4),
          child,
        ],
      );

  Widget _multiField(TextEditingController ctrl,
      {int maxLines = 3, String? hint}) {
    return TextFormField(
      controller: ctrl,
      maxLines: maxLines,
      decoration: InputDecoration(hintText: hint),
    );
  }

  Widget _dateButton() => InkWell(
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: _sessionDate,
            firstDate: DateTime(2000),
            lastDate: DateTime.now(),
          );
          if (picked != null) {
            setState(() => _sessionDate = DateTime(picked.year, picked.month,
                picked.day, _sessionDate.hour, _sessionDate.minute));
          }
        },
        child: InputDecorator(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.calendar_today_outlined),
          ),
          child: Text(formatDateTime(_sessionDate)),
        ),
      );

  @override
  void dispose() {
    for (final c in [
      _chiefComplaintCtrl,
      _hpiCtrl,
      _pastPsychHistCtrl,
      _mseFreeCtrl,
      _planCtrl,
      _riskCtrl,
      _privateNotesCtrl,
      ..._mseFields.values,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}

class _Icd10SearchDialog extends StatefulWidget {
  const _Icd10SearchDialog();

  @override
  State<_Icd10SearchDialog> createState() => _Icd10SearchDialogState();
}

class _Icd10SearchDialogState extends State<_Icd10SearchDialog> {
  final _ctrl = TextEditingController();
  List<Icd10Entry> _results = [];

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_search);
  }

  void _search() {
    setState(() => _results = searchIcd10(_ctrl.text));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 480),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _ctrl,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search by code or description…',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            Expanded(
              child: _results.isEmpty
                  ? Center(
                      child: Text(
                          _ctrl.text.isEmpty
                              ? 'Type to search (e.g. F32 or depression)'
                              : 'No results',
                          style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .outlineVariant)),
                    )
                  : ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (_, i) {
                        final e = _results[i];
                        return ListTile(
                          dense: true,
                          title: Text(e.code,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          subtitle: Text(e.description),
                          onTap: () => Navigator.pop(context, e),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}
