import 'package:flutter/material.dart';

class GameCardProvider with ChangeNotifier {
  bool _isGameCardVisible = true;

  bool get isGameCardVisible => _isGameCardVisible;

  void toggleGameCard() {
    _isGameCardVisible = !_isGameCardVisible;
    notifyListeners();
  }

  void showGameCard() {
    _isGameCardVisible = true;
    notifyListeners();
  }

  void hideGameCard() {
    _isGameCardVisible = false;
    notifyListeners();
  }
}
