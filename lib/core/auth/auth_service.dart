import 'dart:convert';
import 'dart:typed_data' show Uint8List;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import '../crypto/crypto_service.dart';

const _saltKey = 'mr_pin_salt';
const _hashKey = 'mr_pin_hash';
const _biometricKey = 'mr_biometric_enabled';
const _failedAttemptsKey = 'mr_failed_attempts';

class AuthService {
  static const int maxFailedAttempts = 10;
  static const _storage = FlutterSecureStorage();
  static final _localAuth = LocalAuthentication();

  // In-memory lock state
  static bool _isLocked = true;
  static bool get isLocked => _isLocked;

  // Derived key cached in memory for biometric re-unlock within same session.
  // Zeroed on explicit sign-out; survives in-session locks so biometric works.
  static Uint8List? _cachedKey;
  static Uint8List? get cachedKey => _cachedKey;

  static Future<bool> hasPinSet() async {
    final hash = await _storage.read(key: _hashKey);
    return hash != null && hash.isNotEmpty;
  }

  static Future<void> setPin(String pin) async {
    final salt = CryptoService.randomBytes(32);
    final derived = await CryptoService.deriveKey(pin, salt);
    await _storage.write(key: _saltKey, value: base64Encode(salt));
    await _storage.write(key: _hashKey, value: base64Encode(derived));
    await _storage.write(key: _failedAttemptsKey, value: '0');
    _cachedKey = derived;
    _isLocked = false;
  }

  // Returns the derived key on success so the caller can open the database.
  static Future<Uint8List?> deriveKeyIfCorrect(String pin) async {
    final saltB64 = await _storage.read(key: _saltKey);
    final storedHash = await _storage.read(key: _hashKey);
    if (saltB64 == null || storedHash == null) return null;
    final salt = base64Decode(saltB64);
    final derived = await CryptoService.deriveKey(pin, salt);
    if (base64Encode(derived) == storedHash) {
      _cachedKey = derived;
      await _storage.write(key: _failedAttemptsKey, value: '0');
      _isLocked = false;
      return derived;
    }
    await _incrementFailedAttempts();
    return null;
  }

  static Future<bool> checkPin(String pin) async {
    final key = await deriveKeyIfCorrect(pin);
    return key != null;
  }

  static Future<int> getFailedAttempts() async {
    final val = await _storage.read(key: _failedAttemptsKey);
    return int.tryParse(val ?? '0') ?? 0;
  }

  static Future<void> _incrementFailedAttempts() async {
    final current = await getFailedAttempts();
    final next = current + 1;
    await _storage.write(
        key: _failedAttemptsKey, value: next.toString());
    if (next >= maxFailedAttempts) {
      await _eraseCredentials();
    }
  }

  static Future<void> _eraseCredentials() async {
    await _storage.deleteAll();
  }

  static Future<bool> isBiometricEnabled() async {
    final val = await _storage.read(key: _biometricKey);
    return val == 'true';
  }

  static Future<void> setBiometricEnabled(bool enabled) =>
      _storage.write(key: _biometricKey, value: enabled.toString());

  static Future<bool> isBiometricAvailable() async {
    final canCheck = await _localAuth.canCheckBiometrics;
    final isDeviceSupported = await _localAuth.isDeviceSupported();
    return canCheck && isDeviceSupported;
  }

  static Future<bool> authenticateWithBiometric() async {
    try {
      final result = await _localAuth.authenticate(
        localizedReason: 'Unlock MindRecord',
        options: const AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
        ),
      );
      if (result) _isLocked = false;
      return result;
    } catch (_) {
      return false;
    }
  }

  static void lock() => _isLocked = true;
  static void unlock() => _isLocked = false;

  // Clears the cached key from memory (call on wipe / full sign-out).
  static void clearKey() {
    if (_cachedKey != null) {
      _cachedKey!.fillRange(0, _cachedKey!.length, 0);
      _cachedKey = null;
    }
  }
}
