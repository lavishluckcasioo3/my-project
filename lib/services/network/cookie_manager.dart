import 'package:cookie_jar/cookie_jar.dart';
import 'dart:io';

class AppCookieManager {
  AppCookieManager._internal();
  static final AppCookieManager _instance = AppCookieManager._internal();
  factory AppCookieManager() => _instance;

  final CookieJar _cookieJar = CookieJar();

  CookieJar get cookieJar => _cookieJar;

  /// Save cookies for a specific URL
  Future<void> saveCookies(String url, List<Cookie> cookies) async {
    await _cookieJar.saveFromResponse(Uri.parse(url), cookies);
  }

  /// Load cookies for a specific URL
  Future<List<Cookie>> loadCookies(String url) async {
    return await _cookieJar.loadForRequest(Uri.parse(url));
  }

  /// Clear all cookies
  Future<void> clearAll() async {
    _cookieJar.deleteAll();
  }

  /// Get session cookie value
  Future<String?> getSessionCookie(String url) async {
    final cookies = await loadCookies(url);
    for (final cookie in cookies) {
      if (cookie.name.toLowerCase().contains('session') ||
          cookie.name.toLowerCase().contains('sid') ||
          cookie.name.toLowerCase().contains('token')) {
        return cookie.value;
      }
    }
    return null;
  }

  /// Check if session is still valid
  Future<bool> hasValidSession(String url) async {
    final cookies = await loadCookies(url);
    return cookies.isNotEmpty;
  }
}
