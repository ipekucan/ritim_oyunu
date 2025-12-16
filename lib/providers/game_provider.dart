import 'package:flutter/material.dart';
import 'package:ritim_oyunu/services/sound_player.dart';
import 'package:ritim_oyunu/models/high_score_manager.dart';
import 'dart:math';

class GameProvider extends ChangeNotifier {
  final List<int> _currentSequence = [];
  final List<int> _userSequence = [];

  bool _isPlayerTurn = false;
  bool _isGameOver = false;
  int _score = 0;
  int _highScore = 0;
  int? _activeButtonId;
  bool _shouldCelebrate = false;

  final SoundPlayer _soundPlayer = SoundPlayer();
  final HighScoreManager _highScoreManager = HighScoreManager();
  final Random _random = Random();

  // Getters
  List<int> get currentSequence => _currentSequence;
  List<int> get userSequence => _userSequence;
  int? get activeButtonId => _activeButtonId;
  bool get isPlayerTurn => _isPlayerTurn;
  bool get isGameOver => _isGameOver;
  int get score => _score;
  int get highScore => _highScore;
  bool get shouldCelebrate => _shouldCelebrate;

  GameProvider() {
    _soundPlayer.loadSounds();
    _loadHighScore();
  }

  Future<void> _loadHighScore() async {
    _highScore = await _highScoreManager.getHighScore();
    notifyListeners();
  }

  void startGame() {
    _currentSequence.clear();
    _userSequence.clear();
    _score = 0;
    _isGameOver = false;
    _isPlayerTurn = false;
    _shouldCelebrate = false;
    notifyListeners();
    _addToSequence();
  }

  void _addToSequence() {
    _currentSequence.add(_random.nextInt(4));
    _playSequence();
  }

  Future<void> _playSequence() async {
    _isPlayerTurn = false;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 700));

    for (int buttonId in _currentSequence) {
      _activeButtonId = buttonId;
      notifyListeners();
      _soundPlayer.playSound(buttonId);

      await Future.delayed(const Duration(milliseconds: 600));

      _activeButtonId = null;
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 300));
    }

    _userSequence.clear();
    _isPlayerTurn = true;
    notifyListeners();
  }

  void handleUserTap(int buttonId) {
    if (!_isPlayerTurn || _isGameOver) return;

    _soundPlayer.playSound(buttonId);
    _userSequence.add(buttonId);

    // Yanlış butona basıldıysa
    if (_userSequence[_userSequence.length - 1] !=
        _currentSequence[_userSequence.length - 1]) {
      _gameOver();
    } else if (_userSequence.length == _currentSequence.length) {
      // Doğru ritim tamamlandıysa
      _checkSequence();
    }
    notifyListeners();
  }

  void _checkSequence() {
    _score++;

    // Kutlama efekti tetikle
    _shouldCelebrate = true;
    notifyListeners();

    // Kutlamayı kapat
    Future.delayed(const Duration(milliseconds: 500), () {
      _shouldCelebrate = false;
      notifyListeners();
    });

    // Bir sonraki tura geçmeden önce kısa bekleme
    Future.delayed(const Duration(milliseconds: 1000), () {
      _addToSequence();
    });
  }

  Future<void> _gameOver() async {
    _isGameOver = true;
    _isPlayerTurn = false;

    // Yeni yüksek skor kontrolü
    if (_score > _highScore) {
      _highScore = _score;
      await _highScoreManager.saveHighScore(_score);
    }

    notifyListeners();
  }

  void resetCelebration() {
    _shouldCelebrate = false;
  }
}
