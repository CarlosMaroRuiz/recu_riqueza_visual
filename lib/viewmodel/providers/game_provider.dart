import 'dart:async';
import 'package:flutter/material.dart';

class GameProvider with ChangeNotifier {
  int _score = 0;
  int _timeLeft = 30;
  bool _isPlaying = false; 
  Timer? _timer;

  int get score => _score;
  int get timeLeft => _timeLeft;
  bool get isPlaying => _isPlaying; 


  void startGame() {
    _score = 0;
    _timeLeft = 30;
    _isPlaying = true;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        _timeLeft--;
      } else {
        endGame(); 
      }
      notifyListeners();
    });

    notifyListeners();
  }


  void addPoint() {
    if (!_isPlaying) return;
    _score++;
    _timeLeft += 3; 
    notifyListeners();
  }


  void stopGame() {
    _timer?.cancel();
    _isPlaying = false;
    notifyListeners();
  }

  void endGame() {
    _timer?.cancel();
    _isPlaying = false;
    notifyListeners();
  }
}
