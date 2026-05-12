import 'package:dio/dio.dart';
import '../../models/router_model.dart';

class BrandDetector {
  static Future<RouterBrand> detectBrand(String routerIP) async {
    try {
      final dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 5), receiveTimeout: const Duration(seconds: 5), followRedirects: true));
      final response = await dio.get('http://$routerIP');
      final html = response.data.toString().toLowerCase();
      if (html.contains('huawei') || html.contains('hilink')) return RouterBrand.huawei;
      if (html.contains('tp-link') || html.contains('tplink')) return RouterBrand.tplink;
      if (html.contains('fiberhome')) return RouterBrand.fiberhome;
      if (html.contains('tenda')) return RouterBrand.tenda;
      if (html.contains('zte') || html.contains('zxhn')) return RouterBrand.zte;
      if (html.contains('ptcl')) return RouterBrand.ptcl;
      return RouterBrand.unknown;
    } catch (e) { return RouterBrand.unknown; }
  }
}
