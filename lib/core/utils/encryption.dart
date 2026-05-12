import 'dart:convert';
import 'dart:math';

class Encryption {
  Encryption._();

  static String base64Encode(String input) {
    return base64.encode(utf8.encode(input));
  }

  static String base64Decode(String input) {
    return utf8.decode(base64.decode(input));
  }

  static String generateToken({int length = 32}) {
    final random = Random.secure();
    final values = List<int>.generate(length, (i) => random.nextInt(256));
    return base64Url.encode(values);
  }

  static String xorEncrypt(String input, String key) {
    final inputBytes = utf8.encode(input);
    final keyBytes = utf8.encode(key);
    final encrypted = List<int>.generate(inputBytes.length, (i) => inputBytes[i] ^ keyBytes[i % keyBytes.length]);
    return base64.encode(encrypted);
  }

  static String urlEncode(Map<String, String> params) {
    return params.entries.map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}').join('&');
  }
}
