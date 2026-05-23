import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;
import 'package:uuid/uuid.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/print/prescription_pdf.dart';
import '../../../shared/utils/date_utils.dart';

const _uuid = Uuid();

class _RxItem {
  final String medicationId;
  final String genericName;
  String brand = '';
  String dose = '';
  String frequency = '';
  int durationDays = 30;
  String quantity = '';
  String instructions = '';

  _RxItem({required this.medicationId, required this.genericName});
}

class PrescriptionBuilderScreen extends ConsumerStatefulWidget {
  final String patientId;
  final String? sessionId;

  const PrescriptionBuilderScreen({
    super.key,
    required this.patientId,
    this.sessionId,
  });

  @override
  ConsumerState<PrescriptionBuilderScreen> createState() =>
      _PrescriptionBuilderScreenState();
}

class _PrescriptionBuilderScreenState
    extends ConsumerState<PrescriptionBuilderScreen> {
  final List<_RxItem> _items = [];
  String _language = 'en';
  final _notesCtrl = TextEditingController();
  DateTime _issuedDate = DateTime.now();
  bool _saving = false;

  Patient? _patient;
  DoctorProfile? _doctor;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final db = ref.read(databaseProvider)!;
    final patient = await db.patientsDao.getPatient(widget.patientId);
    final doctor = await db.doctorDao.getProfile();
    setState(() {
      _patient = patient;
      _doctor = doctor;
    });
  }

  Future<void> _addMedication() async {
    final db = ref.read(databaseProvider)!;
    final med = await _showDrugSearch(context, db);
    if (med != null) {
      setState(() => _items.add(_RxItem(
            medicationId: med.id,
            genericName: med.genericName,
          )));
    }
  }

  Future<void> _save({bool printAfter = false}) async {
    if (_items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Add at least one medication')));
      return;
    }
    setState(() => _saving = true);
    final db = ref.read(databaseProvider)!;
    final rxId = _uuid.v4();

    try {
      final rxCompanion = PrescriptionsTableCompanion(
        id: Value(rxId),
        patientId: Value(widget.patientId),
        sessionId: Value(widget.sessionId),
        issuedDate: Value(_issuedDate),
        language: Value(_language),
        notes: Value(_notesCtrl.text.trim()),
        createdAt: Value(DateTime.now()),
      );

      final itemCompanions = _items.asMap().entries.map((e) {
        final i = e.key;
        final item = e.value;
        return PrescriptionItemsTableCompanion(
          id: Value(_uuid.v4()),
          prescriptionId: Value(rxId),
          medicationId: Value(item.medicationId),
          brandPreference: Value(item.brand),
          dose: Value(item.dose),
          frequency: Value(item.frequency),
          durationDays: Value(item.durationDays),
          quantity: Value(item.quantity),
          instructions: Value(item.instructions),
          sortOrder: Value(i),
        );
      }).toList();

      await db.prescriptionsDao.savePrescriptionWithItems(
        prescription: rxCompanion,
        items: itemCompanions,
      );

      // Auto-create medication history entries for newly prescribed drugs.
      final activeHistory =
          await db.medicationsDao.getActiveMedications(widget.patientId);
      final trackedIds = activeHistory.map((h) => h.medicationId).toSet();
      for (final item in _items) {
        if (!trackedIds.contains(item.medicationId)) {
          await db.medicationsDao.insertMedicationHistory(
            MedicationHistoryTableCompanion(
              id: Value(_uuid.v4()),
              patientId: Value(widget.patientId),
              medicationId: Value(item.medicationId),
              startDate: Value(_issuedDate),
              linkedPrescriptionId: Value(rxId),
            ),
          );
        }
      }

      if (printAfter && _patient != null && _doctor != null && mounted) {
        await PrescriptionPdf.printPrescription(
          doctor: _doctor!,
          patient: _patient!,
          prescriptionId: rxId,
          issuedDate: _issuedDate,
          items: _items
              .map((item) => PrescriptionPdfItem(
                    genericName: item.genericName,
                    brand: item.brand,
                    dose: item.dose,
                    frequency: item.frequency,
                    durationDays: item.durationDays,
                    quantity: item.quantity,
                    instructions: item.instructions,
                  ))
              .toList(),
          notes: _notesCtrl.text.trim(),
          language: _language,
        );
        await db.prescriptionsDao.markPrinted(rxId);
      }

      if (mounted) context.go('/patients/${widget.patientId}');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Prescription'),
        actions: [
          TextButton.icon(
            onPressed: _saving ? null : () => _save(printAfter: true),
            icon: const Icon(Icons.print_outlined),
            label: const Text('Save & Print'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _dateRow(),
                const SizedBox(height: 16),
                _languageRow(),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Text('Medications',
                        style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    FilledButton.tonal(
                      onPressed: _addMedication,
                      child: const Text('+ Add'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ..._items.asMap().entries.map((e) =>
                    _RxItemCard(
                      item: e.value,
                      index: e.key,
                      onRemove: () =>
                          setState(() => _items.removeAt(e.key)),
                      onChanged: () => setState(() {}),
                    )),
                if (_items.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text('No medications added yet',
                          style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .outlineVariant)),
                    ),
                  ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                      labelText: 'Instructions / Notes (printed on Rx)'),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _saving ? null : () => _save(),
                      child: const Text('Save Only'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed:
                          _saving ? null : () => _save(printAfter: true),
                      icon: const Icon(Icons.print_outlined),
                      label: const Text('Save & Print'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateRow() => Row(
        children: [
          const Text('Date:',
              style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(width: 12),
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _issuedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime.now().add(const Duration(days: 1)),
              );
              if (picked != null) setState(() => _issuedDate = picked);
            },
            child: Text(formatDate(_issuedDate),
                style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    decoration: TextDecoration.underline)),
          ),
        ],
      );

  Widget _languageRow() => Row(
        children: [
          const Text('Language:',
              style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(width: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'en', label: Text('English')),
              ButtonSegment(value: 'si', label: Text('සිංහල')),
              ButtonSegment(value: 'ta', label: Text('தமிழ்')),
            ],
            selected: {_language},
            onSelectionChanged: (s) =>
                setState(() => _language = s.first),
          ),
        ],
      );

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }
}

class _RxItemCard extends StatefulWidget {
  final _RxItem item;
  final int index;
  final VoidCallback onRemove;
  final VoidCallback onChanged;

  const _RxItemCard({
    required this.item,
    required this.index,
    required this.onRemove,
    required this.onChanged,
  });

  @override
  State<_RxItemCard> createState() => _RxItemCardState();
}

class _RxItemCardState extends State<_RxItemCard> {
  late final TextEditingController _brandCtrl;
  late final TextEditingController _doseCtrl;
  late final TextEditingController _freqCtrl;
  late final TextEditingController _durationCtrl;
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _instrCtrl;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _brandCtrl = TextEditingController(text: item.brand);
    _doseCtrl = TextEditingController(text: item.dose);
    _freqCtrl = TextEditingController(text: item.frequency);
    _durationCtrl =
        TextEditingController(text: item.durationDays.toString());
    _qtyCtrl = TextEditingController(text: item.quantity);
    _instrCtrl = TextEditingController(text: item.instructions);

    for (final ctrl in [
      _brandCtrl, _doseCtrl, _freqCtrl, _durationCtrl, _qtyCtrl, _instrCtrl
    ]) {
      ctrl.addListener(_sync);
    }
  }

  void _sync() {
    final item = widget.item;
    item.brand = _brandCtrl.text;
    item.dose = _doseCtrl.text;
    item.frequency = _freqCtrl.text;
    item.durationDays =
        int.tryParse(_durationCtrl.text) ?? item.durationDays;
    item.quantity = _qtyCtrl.text;
    item.instructions = _instrCtrl.text;
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('${widget.index + 1}. ${widget.item.genericName}',
                    style:
                        const TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: widget.onRemove,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 8),
            _field(_brandCtrl, 'Brand (optional)'),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(child: _field(_doseCtrl, 'Dose')),
                const SizedBox(width: 8),
                Expanded(
                    child: _field(_durationCtrl, 'Duration (days)',
                        keyboardType: TextInputType.number)),
              ],
            ),
            const SizedBox(height: 6),
            _field(_freqCtrl, 'Frequency'),
            const SizedBox(height: 6),
            _field(_qtyCtrl, 'Quantity (e.g. 30 tablets)'),
            const SizedBox(height: 6),
            _field(_instrCtrl, 'Additional Instructions'),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label,
      {TextInputType? keyboardType}) {
    return TextField(
      controller: ctrl,
      decoration:
          InputDecoration(labelText: label, isDense: true),
      keyboardType: keyboardType,
    );
  }

  @override
  void dispose() {
    for (final c in [
      _brandCtrl, _doseCtrl, _freqCtrl, _durationCtrl, _qtyCtrl, _instrCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}

Future<Medication?> _showDrugSearch(
    BuildContext context, AppDatabase db) async {
  return showDialog<Medication>(
    context: context,
    builder: (ctx) => _DrugSearchDialog(db: db),
  );
}

class _DrugSearchDialog extends StatefulWidget {
  final AppDatabase db;
  const _DrugSearchDialog({required this.db});

  @override
  State<_DrugSearchDialog> createState() => _DrugSearchDialogState();
}

class _DrugSearchDialogState extends State<_DrugSearchDialog> {
  final _ctrl = TextEditingController();
  List<Medication> _results = [];

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_search);
  }

  Future<void> _search() async {
    final q = _ctrl.text.trim();
    if (q.isEmpty) {
      setState(() => _results = []);
      return;
    }
    final results = await widget.db.medicationsDao.searchMedications(q);
    if (mounted) setState(() => _results = results);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480, maxHeight: 520),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _ctrl,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search drug name or brand…',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            Expanded(
              child: _results.isEmpty
                  ? Center(
                      child: Text(
                          _ctrl.text.isEmpty
                              ? 'Type to search'
                              : 'No results',
                          style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .outlineVariant)),
                    )
                  : ListView.builder(
                      itemCount: _results.length,
                      itemBuilder: (_, i) {
                        final m = _results[i];
                        return ListTile(
                          title: Text(m.genericName),
                          subtitle: Text(m.drugClass),
                          trailing: m.isControlled
                              ? const Icon(Icons.lock_outline, size: 16)
                              : null,
                          onTap: () => Navigator.pop(context, m),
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
