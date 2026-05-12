import 'package:flutter/material.dart';
import '../services/storage/local_storage.dart';

class SettingsProvider extends ChangeNotifier {
  final LocalStorage _localStorage = LocalStorage();

  bool _isDarkMode = true;
  bool _notificationsEnabled = true;

  bool get isDarkMode => _isDarkMode;
  bool get notificationsEnabled => _notificationsEnabled;

  SettingsProvider() { _loadSettings(); }

  void _loadSettings() {
    _isDarkMode = _localStorage.getDarkMode();
    _notificationsEnabled = _localStorage.get('notifications', defaultValue: true) ?? true;
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _localStorage.setDarkMode(_isDarkMode);
    notifyListeners();
  }

  Future<void> toggleNotifications() async {
    _notificationsEnabled = !_notificationsEnabled;
    await _localStorage.save('notifications', _notificationsEnabled);
    notifyListeners();
  }

  Future<void> resetSettings() async {
    _isDarkMode = true; _notificationsEnabled = true;
    await _localStorage.setDarkMode(true);
    await _localStorage.save('notifications', true);
    notifyListeners();
  }
}
