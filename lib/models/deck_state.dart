import 'package:flutter/foundation.dart';
import '../services/deck_service.dart';
import '../models/game.dart';
import '../models/capture.dart';

class DeckState with ChangeNotifier {
  final DeckService _deckService;
  bool _isConnected = false;
  List<Game> _games = [];
  List<Capture> _captures = [];
  double _batteryPercentage = 0;
  double _cpuTemp = 0;
  double _gpuTemp = 0;
  double _internalStorageUsage = 0;
  double _sdStorageUsage = 0;
  bool _isNetworkConnected = false;
  String _ssid = '';
  int _downloadSpeed = 0;
  int _uploadSpeed = 0;

  DeckState({
    required String host,
    required int port,
    required String username,
    required String password,
  }) : _deckService = DeckService(
          host: host,
          port: port,
          username: username,
          password: password,
        ) {
    _initialize();
  }

  bool get isConnected => _isConnected;
  List<Game> get games => _games;
  List<Capture> get captures => _captures;
  double get batteryPercentage => _batteryPercentage;
  double get cpuTemp => _cpuTemp;
  double get gpuTemp => _gpuTemp;
  double get internalStorageUsage => _internalStorageUsage;
  double get sdStorageUsage => _sdStorageUsage;
  bool get isNetworkConnected => _isNetworkConnected;
  String get ssid => _ssid;
  int get downloadSpeed => _downloadSpeed;
  int get uploadSpeed => _uploadSpeed;

  Future<void> _initialize() async {
    try {
      _isConnected = true;
      await _updateGames();
      await _updateCaptures();
      await _updateSystemInfo();
      await _updateNetworkInfo();
      notifyListeners();
    } catch (e) {
      _isConnected = false;
      notifyListeners();
    }
  }

  Future<void> _updateGames() async {
    try {
      _games = await _deckService.getGames();
      notifyListeners();
    } catch (e) {
      print('Error updating games: $e');
    }
  }

  Future<void> _updateCaptures() async {
    try {
      _captures = await _deckService.getCaptures();
      notifyListeners();
    } catch (e) {
      print('Error updating captures: $e');
    }
  }

  Future<void> _updateSystemInfo() async {
    try {
      // TODO: Implement actual system info updates
      _batteryPercentage = 75;
      _cpuTemp = 65;
      _gpuTemp = 70;
      _internalStorageUsage = 50;
      _sdStorageUsage = 30;
      notifyListeners();
    } catch (e) {
      print('Error updating system info: $e');
    }
  }

  Future<void> _updateNetworkInfo() async {
    try {
      // TODO: Implement actual network info updates
      _isNetworkConnected = true;
      _ssid = 'Steam Deck';
      _downloadSpeed = 100;
      _uploadSpeed = 50;
      notifyListeners();
    } catch (e) {
      print('Error updating network info: $e');
    }
  }

  Future<void> captureScreenshot(String gameId) async {
    try {
      await _deckService.captureScreenshot(gameId);
      await _updateCaptures();
    } catch (e) {
      print('Error capturing screenshot: $e');
    }
  }

  Future<void> recordVideo(String gameId) async {
    try {
      await _deckService.recordVideo(gameId);
      await _updateCaptures();
    } catch (e) {
      print('Error recording video: $e');
    }
  }

  Future<void> shutdown() async {
    try {
      await _deckService.shutdown();
    } catch (e) {
      print('Error shutting down: $e');
    }
  }

  Future<void> reboot() async {
    try {
      await _deckService.reboot();
    } catch (e) {
      print('Error rebooting: $e');
    }
  }

  Future<void> sleep() async {
    try {
      await _deckService.sleep();
    } catch (e) {
      print('Error sleeping: $e');
    }
  }

  @override
  void dispose() {
    _deckService.close();
    super.dispose();
  }
}
