import 'package:dio/dio.dart';
import '../../models/router_model.dart';

class BrandDetector {
  /// Detect router brand by analyzing the login page HTML
  static Future<RouterBrand> detectBrand(String routerIP) async {
    try {
      final dio = Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        followRedirects: true,
      ));

      final response = await dio.get('http://$routerIP');
      final html = response.data.toString().toLowerCase();
      final headers = response.headers.map;

      // Check HTML content for brand indicators
      if (_isHuawei(html, headers)) return RouterBrand.huawei;
      if (_isTPLink(html, headers)) return RouterBrand.tplink;
      if (_isFiberHome(html, headers)) return RouterBrand.fiberhome;
      if (_isTenda(html, headers)) return RouterBrand.tenda;
      if (_isZTE(html, headers)) return RouterBrand.zte;
      if (_isPTCL(html, headers)) return RouterBrand.ptcl;

      return RouterBrand.unknown;
    } catch (e) {
      return RouterBrand.unknown;
    }
  }

  static bool _isHuawei(String html, Map<String, List<String>> headers) {
    return html.contains('huawei') ||
        html.contains('hilink') ||
        html.contains('hw_') ||
        html.contains('echolife');
  }

  static bool _isTPLink(String html, Map<String, List<String>> headers) {
    return html.contains('tp-link') ||
        html.contains('tplink') ||
        html.contains('tplogin') ||
        html.contains('tplinkwifi');
  }

  static bool _isFiberHome(String html, Map<String, List<String>> headers) {
    return html.contains('fiberhome') ||
        html.contains('fiber_home') ||
        html.contains('fh_');
  }

  static bool _isTenda(String html, Map<String, List<String>> headers) {
    return html.contains('tenda') ||
        html.contains('tendawifi') ||
        html.contains('tenda_');
  }

  static bool _isZTE(String html, Map<String, List<String>> headers) {
    return html.contains('zte') ||
        html.contains('zxhn') ||
        html.contains('zxv10');
  }

  static bool _isPTCL(String html, Map<String, List<String>> headers) {
    return html.contains('ptcl') ||
        html.contains('pakistan telecom') ||
        html.contains('ptcl_router');
  }

  /// Get brand icon path
  static String getBrandIcon(RouterBrand brand) {
    switch (brand) {
      case RouterBrand.huawei:
        return 'assets/images/brands/huawei.png';
      case RouterBrand.tplink:
        return 'assets/images/brands/tplink.png';
      case RouterBrand.fiberhome:
        return 'assets/images/brands/fiberhome.png';
      case RouterBrand.tenda:
        return 'assets/images/brands/tenda.png';
      case RouterBrand.zte:
        return 'assets/images/brands/zte.png';
      case RouterBrand.ptcl:
        return 'assets/images/brands/ptcl.png';
      default:
        return 'assets/images/icons/router_default.png';
    }
  }
}
