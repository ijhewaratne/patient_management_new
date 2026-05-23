import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;
import 'package:uuid/uuid.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../shared/utils/date_utils.dart';

const _uuid = Uuid();

class PatientFormScreen extends ConsumerStatefulWidget {
  final String? patientId;
  const PatientFormScreen({super.key, this.patientId});

  @override
  ConsumerState<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends ConsumerState<PatientFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _nicCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _ecNameCtrl = TextEditingController();
  final _ecPhoneCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  DateTime? _dob;
  String? _gender;
  bool _loading = false;
  Patient? _existing;

  @override
  void initState() {
    super.initState();
    if (widget.patientId != null) _loadPatient();
  }

  Future<void> _loadPatient() async {
    final db = ref.read(databaseProvider)!;
    final p = await db.patientsDao.getPatient(widget.patientId!);
    if (p != null && mounted) {
      setState(() {
        _existing = p;
        _nameCtrl.text = p.fullName;
        _nicCtrl.text = p.nicOrPassport ?? '';
        _phoneCtrl.text = p.phone;
        _addressCtrl.text = p.address;
        _ecNameCtrl.text = p.emergencyContactName;
        _ecPhoneCtrl.text = p.emergencyContactPhone;
        _notesCtrl.text = p.notes;
        _dob = p.dateOfBirth;
        _gender = p.gender;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final db = ref.read(databaseProvider)!;
    try {
      if (_existing == null) {
        final displayId = await db.patientsDao.nextDisplayId();
        final id = _uuid.v4();
        await db.patientsDao.insertPatient(PatientsTableCompanion(
          id: Value(id),
          displayId: Value(displayId),
          fullName: Value(_nameCtrl.text.trim()),
          dateOfBirth: Value(_dob),
          gender: Value(_gender),
          nicOrPassport: Value(_nicCtrl.text.trim().isEmpty
              ? null
              : _nicCtrl.text.trim()),
          phone: Value(_phoneCtrl.text.trim()),
          address: Value(_addressCtrl.text.trim()),
          emergencyContactName: Value(_ecNameCtrl.text.trim()),
          emergencyContactPhone: Value(_ecPhoneCtrl.text.trim()),
          notes: Value(_notesCtrl.text.trim()),
          createdAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ));
        if (mounted) context.go('/patients/$id');
      } else {
        await db.patientsDao.updatePatient(PatientsTableCompanion(
          id: Value(_existing!.id),
          displayId: Value(_existing!.displayId),
          fullName: Value(_nameCtrl.text.trim()),
          dateOfBirth: Value(_dob),
          gender: Value(_gender),
          nicOrPassport: Value(_nicCtrl.text.trim().isEmpty
              ? null
              : _nicCtrl.text.trim()),
          phone: Value(_phoneCtrl.text.trim()),
          address: Value(_addressCtrl.text.trim()),
          emergencyContactName: Value(_ecNameCtrl.text.trim()),
          emergencyContactPhone: Value(_ecPhoneCtrl.text.trim()),
          notes: Value(_notesCtrl.text.trim()),
          updatedAt: Value(DateTime.now()),
          createdAt: Value(_existing!.createdAt),
        ));
        if (mounted) context.pop();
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
        title: Text(_existing == null ? 'New Patient' : 'Edit Patient'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section('Personal Details'),
            _field(_nameCtrl, 'Full Name', required: true),
            const SizedBox(height: 12),
            _dobField(),
            const SizedBox(height: 12),
            _genderField(),
            const SizedBox(height: 12),
            _field(_nicCtrl, 'NIC / Passport', hint: 'Optional'),
            const SizedBox(height: 24),
            _section('Contact Details'),
            _field(_phoneCtrl, 'Phone Number'),
            const SizedBox(height: 12),
            _field(_addressCtrl, 'Address', maxLines: 2),
            const SizedBox(height: 24),
            _section('Emergency Contact'),
            _field(_ecNameCtrl, 'Name'),
            const SizedBox(height: 12),
            _field(_ecPhoneCtrl, 'Phone'),
            const SizedBox(height: 24),
            _section('Notes'),
            _field(_notesCtrl, 'Confidential Notes', maxLines: 3),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(_existing == null ? 'Create Patient' : 'Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(title,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: Theme.of(context).colorScheme.primary)),
      );

  Widget _field(TextEditingController ctrl, String label,
      {bool required = false, String? hint, int maxLines = 1}) {
    return TextFormField(
      controller: ctrl,
      decoration: InputDecoration(labelText: label, hintText: hint),
      maxLines: maxLines,
      validator: required
          ? (v) =>
              (v == null || v.trim().isEmpty) ? '$label is required' : null
          : null,
    );
  }

  Widget _dobField() {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _dob ?? DateTime(1970),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );
        if (picked != null) setState(() => _dob = picked);
      },
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Date of Birth',
          suffixIcon: Icon(Icons.calendar_today_outlined),
        ),
        child: Text(_dob != null ? formatDate(_dob) : 'Select date'),
      ),
    );
  }

  Widget _genderField() {
    return DropdownButtonFormField<String>(
      initialValue: _gender,
      decoration: const InputDecoration(labelText: 'Gender'),
      items: const [
        DropdownMenuItem(value: 'M', child: Text('Male')),
        DropdownMenuItem(value: 'F', child: Text('Female')),
        DropdownMenuItem(value: 'O', child: Text('Other')),
      ],
      onChanged: (v) => setState(() => _gender = v),
    );
  }

  @override
  void dispose() {
    for (final c in [
      _nameCtrl, _nicCtrl, _phoneCtrl, _addressCtrl,
      _ecNameCtrl, _ecPhoneCtrl, _notesCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}
