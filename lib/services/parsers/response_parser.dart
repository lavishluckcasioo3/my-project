import 'dart:convert';

class ResponseParser {
  /// Parse XML response and extract values
  static Map<String, String> parseXmlResponse(String xml) {
    final values = <String, String>{};
    final regex = RegExp(r'<(\w+)>(.*?)</\1>');

    for (final match in regex.allMatches(xml)) {
      final key = match.group(1);
      final value = match.group(2);
      if (key != null && value != null) {
        values[key] = value;
      }
    }

    return values;
  }

  /// Check if response indicates success
  static bool isSuccessResponse(String response) {
    final lower = response.toLowerCase();
    return lower.contains('ok') ||
        lower.contains('success') ||
        lower.contains('<response>') ||
        lower.contains('"error_code":0') ||
        lower.contains('"result":0');
  }

  /// Check if response indicates login failure
  static bool isLoginFailed(String response) {
    final lower = response.toLowerCase();
    return lower.contains('error') ||
        lower.contains('fail') ||
        lower.contains('invalid') ||
        lower.contains('unauthorized') ||
        lower.contains('password incorrect') ||
        lower.contains('"error_code":');
  }

  /// Extract error message from response
  static String? extractError(String response) {
    // Try JSON error
    try {
      final json = jsonDecode(response);
      if (json is Map) {
        return json['error_msg'] ??
            json['message'] ??
            json['error'] ??
            json['msg'];
      }
    } catch (e) {
      // Not JSON
    }

    // Try XML error
    final xmlError = RegExp(r'<message>(.*?)</message>').firstMatch(response);
    if (xmlError != null) return xmlError.group(1);

    // Try plain text patterns
    final errorMatch = RegExp(r'error[:\s]+"?([^"<]+)"?', caseSensitive: false)
        .firstMatch(response);
    return errorMatch?.group(1);
  }

  /// Parse router status from various formats
  static Map<String, dynamic> parseRouterStatus(String response) {
    // Try JSON first
    try {
      final json = jsonDecode(response);
      if (json is Map) return Map<String, dynamic>.from(json);
    } catch (e) {
      // Not JSON
    }

    // Try XML
    final xmlValues = parseXmlResponse(response);
    return Map<String, dynamic>.from(xmlValues);
  }

  /// Detect response format
  static String detectFormat(String response) {
    final trimmed = response.trim();
    if (trimmed.startsWith('{') || trimmed.startsWith('[')) return 'json';
    if (trimmed.startsWith('<?xml') || trimmed.startsWith('<')) return 'xml';
    return 'text';
  }
}
