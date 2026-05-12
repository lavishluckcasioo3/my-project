import 'package:html/parser.dart' as parser;
import 'package:html/dom.dart';

class HtmlParserService {
  static Document parseHtml(String html) => parser.parse(html);

  static Map<String, String> extractFormFields(String html) {
    final doc = parseHtml(html);
    final fields = <String, String>{};
    for (final input in doc.querySelectorAll('input')) {
      final name = input.attributes['name'] ?? input.attributes['id'];
      final value = input.attributes['value'] ?? '';
      if (name != null) fields[name] = value;
    }
    return fields;
  }

  static String? extractCSRFToken(String html) {
    final doc = parseHtml(html);
    final metaToken = doc.querySelector('meta[name="csrf-token"]');
    if (metaToken != null) return metaToken.attributes['content'];
    final tokenInput = doc.querySelector('input[name="csrf_token"], input[name="_token"]');
    if (tokenInput != null) return tokenInput.attributes['value'];
    final regexToken = RegExp(r'token\s*[:=]\s*["\x27]([^"\x27]+)["\x27]');
    return regexToken.firstMatch(html)?.group(1);
  }

  static String? detectBrandFromHTML(String html) {
    final lower = html.toLowerCase();
    if (lower.contains('huawei') || lower.contains('hilink')) return 'huawei';
    if (lower.contains('tp-link') || lower.contains('tplink')) return 'tplink';
    if (lower.contains('fiberhome')) return 'fiberhome';
    if (lower.contains('tenda')) return 'tenda';
    if (lower.contains('zte')) return 'zte';
    return null;
  }
}
