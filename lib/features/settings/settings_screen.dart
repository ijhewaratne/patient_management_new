import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/auth/auth_service.dart';
import '../../core/database/database_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _biometricEnabled = false;
  bool _biometricAvailable = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final biometricEnabled = await AuthService.isBiometricEnabled();
    final biometricAvailable = await AuthService.isBiometricAvailable();
    if (mounted) {
      setState(() {
        _biometricEnabled = biometricEnabled;
        _biometricAvailable = biometricAvailable;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider)!;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: FutureBuilder(
        future: db.doctorDao.getProfile(),
        builder: (context, snap) {
          final doctor = snap.data;
          return ListView(
            children: [
              if (doctor != null) ...[
                _sectionHeader('Doctor Profile'),
                ListTile(
                  title: Text(doctor.fullName.isEmpty ? 'Not set' : doctor.fullName),
                  subtitle: Text(doctor.slmcRegistrationNo.isEmpty
                      ? 'SLMC not set'
                      : doctor.slmcRegistrationNo),
                  leading: const Icon(Icons.person_outline),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/settings/doctor-profile'),
                ),
              ],
              _sectionHeader('Security'),
              ListTile(
                title: const Text('Change PIN'),
                leading: const Icon(Icons.lock_outline),
                onTap: () => _showChangePinDialog(context),
              ),
              if (_biometricAvailable)
                SwitchListTile(
                  title: const Text('Biometric Unlock'),
                  secondary: const Icon(Icons.fingerprint),
                  value: _biometricEnabled,
                  onChanged: (v) async {
                    await AuthService.setBiometricEnabled(v);
                    setState(() => _biometricEnabled = v);
                  },
                ),
              _sectionHeader('About'),
              const ListTile(
                title: Text('MindRecord'),
                subtitle: Text('Version 1.0.0 · Local-first · Zero-knowledge'),
                leading: Icon(Icons.info_outline),
              ),
              const Divider(),
              ListTile(
                title: const Text('Lock App'),
                leading: const Icon(Icons.exit_to_app),
                onTap: () {
                  AuthService.lock();
                  context.go('/lock');
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionHeader(String title) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary)),
      );

  Future<void> _showChangePinDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final newPinCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
          title: const Text('Change PIN'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: newPinCtrl,
                  decoration: const InputDecoration(labelText: 'New PIN'),
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      (v == null || v.length < 6) ? 'Min 6 digits' : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: confirmCtrl,
                  decoration: const InputDecoration(labelText: 'Confirm PIN'),
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v != newPinCtrl.text ? 'PINs do not match' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  await AuthService.setPin(newPinCtrl.text);
                  if (ctx.mounted) Navigator.pop(ctx);
                }
              },
              child: const Text('Change'),
            ),
          ],
        ),
    );
  }
}
