import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HighScoreManager {
  static const String _highScoreKey = 'rhythm_game_high_score';

  Future<int> getHighScore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getInt(_highScoreKey) ?? 0;
    } catch (e) {
      debugPrint('High score yüklenemedi: $e');
      return 0;
    }
  }

  Future<void> saveHighScore(int score) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_highScoreKey, score);
    } catch (e) {
      debugPrint('High score kaydedilemedi: $e');
    }
  }
}

