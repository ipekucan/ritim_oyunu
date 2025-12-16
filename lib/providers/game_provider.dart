import 'package:flutter/material.dart';
import 'package:ritim_oyunu/services/sound_player.dart';
import 'dart:math';

class GameProvider extends ChangeNotifier {
  // FINAL olarak tanımlandı
  final List<int> _currentSequence = []; 
  final List<int> _userSequence = []; 
  
  bool _isPlayerTurn = false;
  bool _isGameOver = false;
  int _score = 0;
  // Hatanın kaynağı: Yanıp sönen butonu tutmak için eklendi
  int? _activeButtonId; 

  final SoundPlayer _soundPlayer = SoundPlayer();
  final Random _random = Random();

  // GETTER'lar (Ekranın erişebilmesi için gerekliler)
  List<int> get currentSequence => _currentSequence;
  List<int> get userSequence => _userSequence; // <-- Hata Çözüldü
  int? get activeButtonId => _activeButtonId; // <-- Hata Çözüldü
  bool get isPlayerTurn => _isPlayerTurn;
  bool get isGameOver => _isGameOver;
  int get score => _score;

  GameProvider() {
    _soundPlayer.loadSounds();
  }

  void startGame() {
    _currentSequence.clear();
    _userSequence.clear();
    _score = 0;
    _isGameOver = false;
    _isPlayerTurn = false;
    notifyListeners();
    _addToSequence();
  }

  void _addToSequence() {
    // 0-3 arası rastgele bir sayı (4 buton)
    _currentSequence.add(_random.nextInt(4)); 
    _playSequence();
  }

  Future<void> _playSequence() async {
    _isPlayerTurn = false;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    for (int buttonId in _currentSequence) {
      _activeButtonId = buttonId; // Butonu yak
      notifyListeners();
      _soundPlayer.playSound(buttonId);
      
      await Future.delayed(const Duration(milliseconds: 600)); 
      
      _activeButtonId = null; // Butonu söndür
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 200)); 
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
    if (_userSequence[_userSequence.length - 1] != _currentSequence[_userSequence.length - 1]) {
      _gameOver();
    } else if (_userSequence.length == _currentSequence.length) {
      // Doğru ritim tamamlandıysa
      _checkSequence();
    }
    notifyListeners();
  }

  void _checkSequence() {
    _score++;
    // Bir sonraki tura geçmeden önce kısa bekleme
    Future.delayed(const Duration(milliseconds: 800), () {
      _addToSequence();
    });
  }

  void _gameOver() {
    _isGameOver = true;
    _isPlayerTurn = false;
    notifyListeners();
  }
}