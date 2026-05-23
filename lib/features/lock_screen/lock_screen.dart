import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/auth/auth_service.dart';
import '../../core/database/database.dart';
import '../../core/database/database_provider.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  String _enteredPin = '';
  String? _errorMessage;
  bool _loading = false;

  static const _pinLength = 6;

  @override
  void initState() {
    super.initState();
    _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final hasPIN = await AuthService.hasPinSet();
    if (!mounted) return;
    if (!hasPIN) {
      context.go('/setup');
    } else {
      _tryBiometric();
    }
  }

  Future<void> _tryBiometric() async {
    final biometricEnabled = await AuthService.isBiometricEnabled();
    if (!biometricEnabled) return;
    if (!await AuthService.isBiometricAvailable()) return;

    // Biometric re-unlock only works if the key is already cached
    // (i.e., the DB is open from a previous PIN entry this session).
    final cachedKey = AuthService.cachedKey;
    if (cachedKey == null) return;

    final success = await AuthService.authenticateWithBiometric();
    if (success && mounted) {
      // DB is already open; just navigate.
      context.go('/patients');
    }
  }

  void _onDigitPressed(String digit) {
    if (_enteredPin.length >= _pinLength) return;
    setState(() {
      _enteredPin += digit;
      _errorMessage = null;
    });
    if (_enteredPin.length == _pinLength) {
      _submitPin();
    }
  }

  void _onDelete() {
    if (_enteredPin.isEmpty) return;
    setState(() {
      _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
    });
  }

  Future<void> _submitPin() async {
    setState(() => _loading = true);
    final key = await AuthService.deriveKeyIfCorrect(_enteredPin);
    if (!mounted) return;

    if (key != null) {
      final db = await AppDatabase.openWithKey(key);
      ref.read(databaseProvider.notifier).state = db;
      if (mounted) context.go('/patients');
    } else {
      final attempts = await AuthService.getFailedAttempts();
      setState(() {
        _enteredPin = '';
        _loading = false;
        _errorMessage = attempts >= AuthService.maxFailedAttempts
            ? 'Too many failed attempts. Data erased.'
            : 'Incorrect PIN. ${AuthService.maxFailedAttempts - attempts} attempts remaining.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline_rounded, size: 56, color: cs.primary),
                const SizedBox(height: 16),
                Text('MindRecord',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text('Enter your PIN to continue',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: 40),
                _PinDots(length: _pinLength, filled: _enteredPin.length),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(_errorMessage!,
                      style: TextStyle(color: cs.error),
                      textAlign: TextAlign.center),
                ],
                const SizedBox(height: 32),
                _loading
                    ? const CircularProgressIndicator()
                    : _NumPad(
                        onDigit: _onDigitPressed,
                        onDelete: _onDelete,
                        onBiometric: _tryBiometric,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PinDots extends StatelessWidget {
  final int length;
  final int filled;
  const _PinDots({required this.length, required this.filled});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        length,
        (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: i < filled ? cs.primary : cs.outlineVariant,
          ),
        ),
      ),
    );
  }
}

class _NumPad extends StatelessWidget {
  final void Function(String) onDigit;
  final VoidCallback onDelete;
  final VoidCallback onBiometric;

  const _NumPad({
    required this.onDigit,
    required this.onDelete,
    required this.onBiometric,
  });

  @override
  Widget build(BuildContext context) {
    const digits = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
    ];
    return Column(
      children: [
        ...digits.map(
          (row) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row
                .map((d) => _DigitButton(digit: d, onTap: () => onDigit(d)))
                .toList(),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _IconButton(icon: Icons.fingerprint, onTap: onBiometric),
            _DigitButton(digit: '0', onTap: () => onDigit('0')),
            _IconButton(icon: Icons.backspace_outlined, onTap: onDelete),
          ],
        ),
      ],
    );
  }
}

class _DigitButton extends StatelessWidget {
  final String digit;
  final VoidCallback onTap;
  const _DigitButton({required this.digit, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: Container(
          width: 72,
          height: 72,
          alignment: Alignment.center,
          child: Text(digit,
              style: Theme.of(context).textTheme.headlineSmall),
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: Container(
          width: 72,
          height: 72,
          alignment: Alignment.center,
          child: Icon(icon, size: 28),
        ),
      ),
    );
  }
}
