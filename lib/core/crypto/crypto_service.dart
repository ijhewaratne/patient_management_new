import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';

class CryptoService {
  static final _aesGcm = AesGcm.with256bits();
  static final _random = Random.secure();

  static Uint8List randomBytes(int length) {
    final bytes = Uint8List(length);
    for (var i = 0; i < length; i++) {
      bytes[i] = _random.nextInt(256);
    }
    return bytes;
  }

  static Future<Uint8List> deriveKey(String passphrase, Uint8List salt) async {
    // Argon2id via cryptography package
    final argon2 = Argon2id(
      memory: 65536, // 64 MB
      parallelism: 4,
      iterations: 3,
      hashLength: 32,
    );
    final secretKey = await argon2.deriveKey(
      secretKey: SecretKey(utf8.encode(passphrase)),
      nonce: salt,
    );
    return Uint8List.fromList(await secretKey.extractBytes());
  }

  /// Returns [nonce (12 bytes) + ciphertext + tag].
  static Future<Uint8List> encrypt(
      Uint8List plaintext, Uint8List keyBytes) async {
    final secretKey = SecretKey(keyBytes);
    final nonce = randomBytes(12);
    final box = await _aesGcm.encrypt(
      plaintext,
      secretKey: secretKey,
      nonce: nonce,
    );
    final result = Uint8List(12 + box.cipherText.length + box.mac.bytes.length);
    result.setRange(0, 12, nonce);
    result.setRange(12, 12 + box.cipherText.length, box.cipherText);
    result.setRange(
        12 + box.cipherText.length, result.length, box.mac.bytes);
    return result;
  }

  /// Expects [nonce (12 bytes) + ciphertext + tag].
  static Future<Uint8List> decrypt(
      Uint8List cipherBlob, Uint8List keyBytes) async {
    final secretKey = SecretKey(keyBytes);
    final nonce = cipherBlob.sublist(0, 12);
    final tagLen = 16;
    final cipherText =
        cipherBlob.sublist(12, cipherBlob.length - tagLen);
    final tag = cipherBlob.sublist(cipherBlob.length - tagLen);

    final box = SecretBox(cipherText, nonce: nonce, mac: Mac(tag));
    final plaintext = await _aesGcm.decrypt(box, secretKey: secretKey);
    return Uint8List.fromList(plaintext);
  }
}
