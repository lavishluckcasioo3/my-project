import 'package:cookie_jar/cookie_jar.dart';
import 'dart:io';

class AppCookieManager {
  AppCookieManager._internal();
  static final AppCookieManager _instance = AppCookieManager._internal();
  factory AppCookieManager() => _instance;

  final CookieJar _cookieJar = CookieJar();
  CookieJar get cookieJar => _cookieJar;

  Future<void> saveCookies(String url, List<Cookie> cookies) async {
    await _cookieJar.saveFromResponse(Uri.parse(url), cookies);
  }

  Future<List<Cookie>> loadCookies(String url) async {
    return await _cookieJar.loadForRequest(Uri.parse(url));
  }

  Future<void> clearAll() async => _cookieJar.deleteAll();

  Future<String?> getSessionCookie(String url) async {
    final cookies = await loadCookies(url);
    for (final cookie in cookies) {
      if (cookie.name.toLowerCase().contains('session') || cookie.name.toLowerCase().contains('sid')) {
        return cookie.value;
      }
    }
    return null;
  }
}
