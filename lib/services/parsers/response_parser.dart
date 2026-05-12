import 'dart:convert';

class ResponseParser {
  static Map<String, String> parseXmlResponse(String xml) {
    final values = <String, String>{};
    final regex = RegExp(r'<(\w+)>(.*?)</\1>');
    for (final match in regex.allMatches(xml)) {
      final key = match.group(1);
      final value = match.group(2);
      if (key != null && value != null) values[key] = value;
    }
    return values;
  }

  static bool isSuccessResponse(String response) {
    final lower = response.toLowerCase();
    return lower.contains('ok') || lower.contains('success') || lower.contains('<response>') || lower.contains('"error_code":0');
  }

  static bool isLoginFailed(String response) {
    final lower = response.toLowerCase();
    return lower.contains('error') || lower.contains('fail') || lower.contains('invalid') || lower.contains('unauthorized');
  }

  static String detectFormat(String response) {
    final trimmed = response.trim();
    if (trimmed.startsWith('{') || trimmed.startsWith('[')) return 'json';
    if (trimmed.startsWith('<?xml') || trimmed.startsWith('<')) return 'xml';
    return 'text';
  }
}
