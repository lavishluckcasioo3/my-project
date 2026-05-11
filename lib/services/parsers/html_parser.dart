import 'package:html/parser.dart' as parser;
import 'package:html/dom.dart';

class HtmlParserService {
  /// Parse HTML string and return Document
  static Document parseHtml(String html) {
    return parser.parse(html);
  }

  /// Extract all form fields from HTML login page
  static Map<String, String> extractFormFields(String html) {
    final doc = parseHtml(html);
    final fields = <String, String>{};

    final inputs = doc.querySelectorAll('input');
    for (final input in inputs) {
      final name = input.attributes['name'] ?? input.attributes['id'];
      final value = input.attributes['value'] ?? '';
      if (name != null) {
        fields[name] = value;
      }
    }

    return fields;
  }

  /// Extract CSRF token from HTML
  static String? extractCSRFToken(String html) {
    final doc = parseHtml(html);

    // Check meta tags
    final metaToken = doc.querySelector('meta[name="csrf-token"]');
    if (metaToken != null) {
      return metaToken.attributes['content'];
    }

    // Check hidden input fields
    final tokenInput = doc.querySelector(
      'input[name="csrf_token"], input[name="_token"], input[name="csrfmiddlewaretoken"]',
    );
    if (tokenInput != null) {
      return tokenInput.attributes['value'];
    }

    // Check Huawei style tokens
    final regexToken = RegExp(r'token\s*[:=]\s*["\']([^"\']+)["\']');
    final match = regexToken.firstMatch(html);
    return match?.group(1);
  }

  /// Extract table data from HTML (for device lists)
  static List<Map<String, String>> extractTable(String html, {String? tableId, String? tableClass}) {
    final doc = parseHtml(html);
    final rows = <Map<String, String>>[];

    Element? table;
    if (tableId != null) {
      table = doc.querySelector('#$tableId');
    } else if (tableClass != null) {
      table = doc.querySelector('.$tableClass');
    } else {
      table = doc.querySelector('table');
    }

    if (table == null) return rows;

    final headers = <String>[];
    final headerCells = table.querySelectorAll('th');
    for (final th in headerCells) {
      headers.add(th.text.trim().toLowerCase());
    }

    final bodyRows = table.querySelectorAll('tbody tr, tr');
    for (final row in bodyRows) {
      final cells = row.querySelectorAll('td');
      if (cells.isEmpty) continue;

      final rowData = <String, String>{};
      for (int i = 0; i < cells.length; i++) {
        final key = i < headers.length ? headers[i] : 'col_$i';
        rowData[key] = cells[i].text.trim();
      }
      rows.add(rowData);
    }

    return rows;
  }

  /// Extract value from specific element
  static String? extractValue(String html, String selector) {
    final doc = parseHtml(html);
    final element = doc.querySelector(selector);
    return element?.text.trim();
  }

  /// Extract page title
  static String? extractTitle(String html) {
    final doc = parseHtml(html);
    return doc.querySelector('title')?.text.trim();
  }

  /// Detect router brand from login page HTML
  static String? detectBrandFromHTML(String html) {
    final lowerHtml = html.toLowerCase();
    if (lowerHtml.contains('huawei') || lowerHtml.contains('hilink')) {
      return 'huawei';
    }
    if (lowerHtml.contains('tp-link') || lowerHtml.contains('tplink')) {
      return 'tplink';
    }
    if (lowerHtml.contains('fiberhome')) return 'fiberhome';
    if (lowerHtml.contains('tenda')) return 'tenda';
    if (lowerHtml.contains('zte') || lowerHtml.contains('zxhn')) return 'zte';
    return null;
  }
}
