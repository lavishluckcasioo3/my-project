import 'package:flutter/material.dart';
import '../models/router_model.dart';
import '../services/router_detection/auto_ip_detector.dart';
import '../services/router_detection/router_scanner.dart';
import '../services/storage/local_storage.dart';

enum DetectionStatus { idle, detecting, detected, failed }

class RouterProvider extends ChangeNotifier {
  final LocalStorage _localStorage = LocalStorage();

  RouterModel? _currentRouter;
  RouterBrand? _selectedBrand;
  String? _detectedIP;
  DetectionStatus _detectionStatus = DetectionStatus.idle;
  String? _errorMessage;

  RouterModel? get currentRouter => _currentRouter;
  RouterBrand? get selectedBrand => _selectedBrand;
  String? get detectedIP => _detectedIP;
  DetectionStatus get detectionStatus => _detectionStatus;
  String? get errorMessage => _errorMessage;
  bool get isDetecting => _detectionStatus == DetectionStatus.detecting;

  void selectBrand(RouterBrand brand) {
    _selectedBrand = brand;
    _localStorage.setLastBrand(brand.name);
    notifyListeners();
  }

  Future<void> autoDetect() async {
    _detectionStatus = DetectionStatus.detecting;
    _errorMessage = null;
    notifyListeners();
    try {
      final result = await RouterScanner.fullScan();
      if (result != null && result.isReachable) {
        _detectedIP = result.ip;
        _selectedBrand = result.brand;
        _detectionStatus = DetectionStatus.detected;
        _currentRouter = RouterModel(id: result.ip, name: result.brand.name.toUpperCase(), brand: result.brand, ipAddress: result.ip, status: RouterStatus.online);
        _localStorage.setLastIP(result.ip);
        if (result.brand != RouterBrand.unknown) _localStorage.setLastBrand(result.brand.name);
      } else {
        _detectionStatus = DetectionStatus.failed;
        _errorMessage = 'Could not detect router. Check WiFi.';
      }
    } catch (e) {
      _detectionStatus = DetectionStatus.failed;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> detectIPForBrand(RouterBrand brand) async {
    _detectionStatus = DetectionStatus.detecting;
    _errorMessage = null;
    _selectedBrand = brand;
    notifyListeners();
    try {
      final ip = await AutoIPDetector.detectRouterIP(brand: brand);
      if (ip != null) {
        _detectedIP = ip;
        _detectionStatus = DetectionStatus.detected;
        _currentRouter = RouterModel(id: ip, name: brand.name.toUpperCase(), brand: brand, ipAddress: ip, status: RouterStatus.online);
        _localStorage.setLastIP(ip);
        _localStorage.setLastBrand(brand.name);
      } else {
        _detectionStatus = DetectionStatus.failed;
        _errorMessage = 'Could not find ${brand.name} router.';
      }
    } catch (e) {
      _detectionStatus = DetectionStatus.failed;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  void setManualIP(String ip) {
    _detectedIP = ip;
    _detectionStatus = DetectionStatus.detected;
    _currentRouter = RouterModel(id: ip, name: _selectedBrand?.name.toUpperCase() ?? 'Router', brand: _selectedBrand ?? RouterBrand.unknown, ipAddress: ip, status: RouterStatus.online);
    _localStorage.setLastIP(ip);
    notifyListeners();
  }

  void loadLastRouter() {
    final lastIP = _localStorage.getLastIP();
    final lastBrand = _localStorage.getLastBrand();
    if (lastIP != null) {
      _detectedIP = lastIP;
      _selectedBrand = _parseBrand(lastBrand);
      _currentRouter = RouterModel(id: lastIP, name: lastBrand?.toUpperCase() ?? 'Router', brand: _selectedBrand ?? RouterBrand.unknown, ipAddress: lastIP, status: RouterStatus.offline);
    }
  }

  void resetDetection() {
    _detectionStatus = DetectionStatus.idle;
    _errorMessage = null;
    _detectedIP = null;
    notifyListeners();
  }

  RouterBrand? _parseBrand(String? brand) {
    if (brand == null) return null;
    try { return RouterBrand.values.firstWhere((b) => b.name == brand); } catch (e) { return null; }
  }
}
