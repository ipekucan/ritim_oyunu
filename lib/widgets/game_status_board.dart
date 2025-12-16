// lib/widgets/game_status_board.dart

import 'package:flutter/material.dart';

class GameStatusBoard extends StatelessWidget {
  final String statusText;
  final int score;

  const GameStatusBoard({
    super.key,
    required this.statusText,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          statusText,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Seviye: $score', // Skor seviye olarak kullanılıyor
          style: const TextStyle(fontSize: 18, color: Colors.black54),
        ),
      ],
    );
  }
}