import 'package:flutter/material.dart';
import '../services/storage/local_storage.dart';

class SettingsProvider extends ChangeNotifier {
  final LocalStorage _localStorage = LocalStorage();

  bool _isDarkMode = true;
  bool _notificationsEnabled = true;
  String _language = 'en';

  // Getters
  bool get isDarkMode => _isDarkMode;
  bool get notificationsEnabled => _notificationsEnabled;
  String get language => _language;

  SettingsProvider() {
    _loadSettings();
  }

  /// Load settings from storage
  void _loadSettings() {
    _isDarkMode = _localStorage.getDarkMode();
    _notificationsEnabled = _localStorage.get('notifications', defaultValue: true) ?? true;
    _language = _localStorage.get('language', defaultValue: 'en') ?? 'en';
  }

  /// Toggle dark mode
  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _localStorage.setDarkMode(_isDarkMode);
    notifyListeners();
  }

  /// Set dark mode explicitly
  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    await _localStorage.setDarkMode(value);
    notifyListeners();
  }

  /// Toggle notifications
  Future<void> toggleNotifications() async {
    _notificationsEnabled = !_notificationsEnabled;
    await _localStorage.save('notifications', _notificationsEnabled);
    notifyListeners();
  }

  /// Set language
  Future<void> setLanguage(String lang) async {
    _language = lang;
    await _localStorage.save('language', lang);
    notifyListeners();
  }

  /// Reset all settings
  Future<void> resetSettings() async {
    _isDarkMode = true;
    _notificationsEnabled = true;
    _language = 'en';
    await _localStorage.setDarkMode(true);
    await _localStorage.save('notifications', true);
    await _localStorage.save('language', 'en');
    notifyListeners();
  }
}
