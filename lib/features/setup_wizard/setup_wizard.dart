import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;
import '../../core/auth/auth_service.dart';
import '../../core/database/database.dart';
import '../../core/database/database_provider.dart';
import '../../core/database/drug_seeder.dart';

class SetupWizardScreen extends ConsumerStatefulWidget {
  const SetupWizardScreen({super.key});

  @override
  ConsumerState<SetupWizardScreen> createState() => _SetupWizardState();
}

class _SetupWizardState extends ConsumerState<SetupWizardScreen> {
  int _step = 0;

  // Doctor profile fields
  final _nameCtrl = TextEditingController();
  final _slmcCtrl = TextEditingController();
  final _qualsCtrl = TextEditingController();
  final _clinicNameCtrl = TextEditingController();
  final _clinicAddressCtrl = TextEditingController();
  final _clinicPhoneCtrl = TextEditingController();

  // PIN fields
  final _pin1Ctrl = TextEditingController();
  final _pin2Ctrl = TextEditingController();
  String? _pinError;

  bool _saving = false;

  final _profileFormKey = GlobalKey<FormState>();
  final _pinFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final steps = [
      _buildWelcomeStep(),
      _buildProfileStep(),
      _buildPinStep(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Setup MindRecord')),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(value: (_step + 1) / steps.length),
            Expanded(child: steps[_step]),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome to MindRecord',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const Text(
            'MindRecord is an offline-first patient management system '
            'designed for your privacy and your patients\' security.\n\n'
            '• All data is stored locally on your device\n'
            '• End-to-end encrypted backups to Google Drive\n'
            '• No internet required to use the app',
          ),
          const Spacer(),
          _NextButton(onPressed: () => setState(() => _step++)),
        ],
      ),
    );
  }

  Widget _buildProfileStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _profileFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Doctor Profile',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            _field(_nameCtrl, 'Full Name', required: true),
            const SizedBox(height: 12),
            _field(_slmcCtrl, 'SLMC Registration Number', required: true,
                hint: 'e.g. SLMC/12345'),
            const SizedBox(height: 12),
            _field(_qualsCtrl, 'Qualifications', hint: 'e.g. MBBS, MD (Psych)'),
            const SizedBox(height: 12),
            _field(_clinicNameCtrl, 'Clinic Name'),
            const SizedBox(height: 12),
            _field(_clinicAddressCtrl, 'Clinic Address', maxLines: 2),
            const SizedBox(height: 12),
            _field(_clinicPhoneCtrl, 'Clinic Phone'),
            const SizedBox(height: 24),
            Row(
              children: [
                OutlinedButton(
                    onPressed: () => setState(() => _step--),
                    child: const Text('Back')),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      if (_profileFormKey.currentState!.validate()) {
                        setState(() => _step++);
                      }
                    },
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _pinFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Set Your PIN',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Minimum 6 digits. This PIN protects all your patient data.'),
            const SizedBox(height: 24),
            TextFormField(
              controller: _pin1Ctrl,
              decoration: const InputDecoration(labelText: 'PIN'),
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 10,
              validator: (v) {
                if (v == null || v.length < 6) return 'Minimum 6 digits';
                if (!RegExp(r'^\d+$').hasMatch(v)) return 'Digits only';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _pin2Ctrl,
              decoration: const InputDecoration(labelText: 'Confirm PIN'),
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 10,
              validator: (v) {
                if (v != _pin1Ctrl.text) return 'PINs do not match';
                return null;
              },
            ),
            if (_pinError != null) ...[
              const SizedBox(height: 8),
              Text(_pinError!,
                  style:
                      TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                OutlinedButton(
                    onPressed: () => setState(() => _step--),
                    child: const Text('Back')),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _saving ? null : _finishSetup,
                    child: _saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Finish Setup'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _finishSetup() async {
    if (!_pinFormKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _pinError = null;
    });

    try {
      // setPin caches the derived key in AuthService.cachedKey.
      await AuthService.setPin(_pin1Ctrl.text);

      final key = AuthService.cachedKey!;
      final db = await AppDatabase.openWithKey(key);
      await DrugSeeder.seedIfEmpty(db);
      ref.read(databaseProvider.notifier).state = db;

      await db.doctorDao.upsertProfile(DoctorProfileTableCompanion(
        id: const Value(1),
        fullName: Value(_nameCtrl.text.trim()),
        slmcRegistrationNo: Value(_slmcCtrl.text.trim()),
        qualifications: Value(_qualsCtrl.text.trim()),
        clinicName: Value(_clinicNameCtrl.text.trim()),
        clinicAddress: Value(_clinicAddressCtrl.text.trim()),
        clinicPhone: Value(_clinicPhoneCtrl.text.trim()),
      ));

      if (mounted) context.go('/patients');
    } catch (e) {
      setState(() {
        _pinError = 'Setup failed: $e';
        _saving = false;
      });
    }
  }

  Widget _field(TextEditingController ctrl, String label,
      {bool required = false, String? hint, int maxLines = 1}) {
    return TextFormField(
      controller: ctrl,
      decoration: InputDecoration(labelText: label, hintText: hint),
      maxLines: maxLines,
      validator: required
          ? (v) => (v == null || v.trim().isEmpty) ? '$label is required' : null
          : null,
    );
  }

  @override
  void dispose() {
    for (final c in [
      _nameCtrl, _slmcCtrl, _qualsCtrl, _clinicNameCtrl,
      _clinicAddressCtrl, _clinicPhoneCtrl, _pin1Ctrl, _pin2Ctrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}

class _NextButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _NextButton({required this.onPressed});

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: onPressed,
        child: const Text('Get Started'),
      );
}
