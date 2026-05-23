import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;
import '../../core/database/database.dart';
import '../../core/database/database_provider.dart';

class DoctorProfileScreen extends ConsumerStatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  ConsumerState<DoctorProfileScreen> createState() =>
      _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends ConsumerState<DoctorProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _slmcCtrl = TextEditingController();
  final _qualsCtrl = TextEditingController();
  final _clinicNameCtrl = TextEditingController();
  final _clinicAddressCtrl = TextEditingController();
  final _clinicPhoneCtrl = TextEditingController();
  final _footerCtrl = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final doctor =
        await ref.read(databaseProvider)!.doctorDao.getProfile();
    if (doctor != null && mounted) {
      setState(() {
        _nameCtrl.text = doctor.fullName;
        _slmcCtrl.text = doctor.slmcRegistrationNo;
        _qualsCtrl.text = doctor.qualifications;
        _clinicNameCtrl.text = doctor.clinicName;
        _clinicAddressCtrl.text = doctor.clinicAddress;
        _clinicPhoneCtrl.text = doctor.clinicPhone;
        _footerCtrl.text = doctor.prescriptionFooter;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref.read(databaseProvider)!.doctorDao.upsertProfile(
            DoctorProfileTableCompanion(
              id: const Value(1),
              fullName: Value(_nameCtrl.text.trim()),
              slmcRegistrationNo: Value(_slmcCtrl.text.trim()),
              qualifications: Value(_qualsCtrl.text.trim()),
              clinicName: Value(_clinicNameCtrl.text.trim()),
              clinicAddress: Value(_clinicAddressCtrl.text.trim()),
              clinicPhone: Value(_clinicPhoneCtrl.text.trim()),
              prescriptionFooter: Value(_footerCtrl.text.trim()),
            ),
          );
      if (mounted) Navigator.pop(context);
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
      appBar: AppBar(title: const Text('Doctor Profile')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _field(_nameCtrl, 'Full Name', required: true),
            const SizedBox(height: 12),
            _field(_slmcCtrl, 'SLMC Registration Number',
                required: true, hint: 'e.g. SLMC/12345'),
            const SizedBox(height: 12),
            _field(_qualsCtrl, 'Qualifications',
                hint: 'e.g. MBBS, MD (Psych)'),
            const SizedBox(height: 24),
            _header('Clinic Details'),
            _field(_clinicNameCtrl, 'Clinic Name'),
            const SizedBox(height: 12),
            _field(_clinicAddressCtrl, 'Clinic Address', maxLines: 2),
            const SizedBox(height: 12),
            _field(_clinicPhoneCtrl, 'Clinic Phone'),
            const SizedBox(height: 24),
            _header('Prescription Footer'),
            _field(_footerCtrl, 'Footer text (printed on each Rx)',
                maxLines: 3),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Save Profile'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary)),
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

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _slmcCtrl,
      _qualsCtrl,
      _clinicNameCtrl,
      _clinicAddressCtrl,
      _clinicPhoneCtrl,
      _footerCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}
