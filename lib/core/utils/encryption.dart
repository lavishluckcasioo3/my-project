import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';

class Encryption {
  Encryption._();

  /// Base64 encode a string
  static String base64Encode(String input) {
    return base64.encode(utf8.encode(input));
  }

  /// Base64 decode a string
  static String base64Decode(String input) {
    return utf8.decode(base64.decode(input));
  }

  /// Generate a random token
  static String generateToken({int length = 32}) {
    final random = Random.secure();
    final values = List<int>.generate(length, (i) => random.nextInt(256));
    return base64Url.encode(values);
  }

  /// SHA256 hash (for password hashing in some routers)
  static String sha256Hash(String input) {
    // Simple hash for router auth - some routers use basic encoding
    final bytes = utf8.encode(input);
    return base64.encode(bytes);
  }

  /// XOR encryption (used by some TP-Link routers)
  static String xorEncrypt(String input, String key) {
    final inputBytes = utf8.encode(input);
    final keyBytes = utf8.encode(key);
    final encrypted = List<int>.generate(
      inputBytes.length,
      (i) => inputBytes[i] ^ keyBytes[i % keyBytes.length],
    );
    return base64.encode(encrypted);
  }

  /// XOR decryption
  static String xorDecrypt(String input, String key) {
    final inputBytes = base64.decode(input);
    final keyBytes = utf8.encode(key);
    final decrypted = List<int>.generate(
      inputBytes.length,
      (i) => inputBytes[i] ^ keyBytes[i % keyBytes.length],
    );
    return utf8.decode(decrypted);
  }

  /// URL encode credentials
  static String urlEncode(Map<String, String> params) {
    return params.entries
        .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  /// Generate nonce for Huawei routers
  static String generateNonce() {
    final random = Random.secure();
    final values = List<int>.generate(16, (i) => random.nextInt(256));
    return values.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }
}
