import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/animated_background.dart';
import '../widgets/celebration_overlay.dart';
import '../widgets/game_button.dart';
import '../widgets/game_status_board.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final screenSize = MediaQuery.of(context).size;
    final buttonSize = screenSize.width * 0.42;

    void handleTap(int id) {
      gameProvider.handleUserTap(id);
    }

    // Durum mesajı ve emoji
    (String, String) getStatus() {
      if (gameProvider.isGameOver) {
        if (gameProvider.score == gameProvider.highScore &&
            gameProvider.score > 0) {
          return ('Yeni Rekor! 🎉', '🏆');
        }
        return ('Oyun Bitti!', '😢');
      } else if (gameProvider.currentSequence.isEmpty) {
        return ('Oynamaya Hazır mısın?', '🎮');
      } else if (!gameProvider.isPlayerTurn) {
        return ('Dikkatli İzle...', '👀');
      } else {
        return ('Şimdi Sıra Sende!', '🎯');
      }
    }

    final status = getStatus();

    return Scaffold(
      body: AnimatedBackground(
        child: CelebrationOverlay(
          celebrate: gameProvider.shouldCelebrate,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  // Başlık
                  const _GameTitle(),

                  const SizedBox(height: 12),

                  // Durum panosu
                  GameStatusBoard(
                    statusText: status.$1,
                    statusEmoji: status.$2,
                    score: gameProvider.score,
                    highScore: gameProvider.highScore,
                  ),

                  const Spacer(),

                  // Oyun butonları (2x2 grid)
                  SizedBox(
                    width: buttonSize * 2 + 16,
                    height: buttonSize * 2 + 16,
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: GameButton(
                                  buttonId: 0,
                                  onTap: handleTap,
                                ),
                              ),
                              Expanded(
                                child: GameButton(
                                  buttonId: 1,
                                  onTap: handleTap,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: GameButton(
                                  buttonId: 2,
                                  onTap: handleTap,
                                ),
                              ),
                              Expanded(
                                child: GameButton(
                                  buttonId: 3,
                                  onTap: handleTap,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Başlat / Yeniden Başlat butonu
                  if (gameProvider.currentSequence.isEmpty ||
                      gameProvider.isGameOver)
                    _PlayButton(
                      isRestart: gameProvider.isGameOver,
                      onPressed: gameProvider.startGame,
                    ),

                  // Oyun devam ederken boşluk
                  if (gameProvider.currentSequence.isNotEmpty &&
                      !gameProvider.isGameOver)
                    const SizedBox(height: 80),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GameTitle extends StatelessWidget {
  const _GameTitle();

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color(0xFFFFFFFF),
          Color(0xFFFFF176),
          Color(0xFFFFFFFF),
        ],
      ).createShader(bounds),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🎵', style: TextStyle(fontSize: 32)),
          const SizedBox(width: 8),
          Text(
            'Ritim Ustası',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: const Offset(2, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Text('🎵', style: TextStyle(fontSize: 32)),
        ],
      ),
    );
  }
}

class _PlayButton extends StatefulWidget {
  final bool isRestart;
  final VoidCallback onPressed;

  const _PlayButton({
    required this.isRestart,
    required this.onPressed,
  });

  @override
  State<_PlayButton> createState() => _PlayButtonState();
}

class _PlayButtonState extends State<_PlayButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: (widget.isRestart
                      ? const Color(0xFFFF6B6B)
                      : const Color(0xFF4ECDC4))
                  .withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: widget.onPressed,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
            backgroundColor:
                widget.isRestart
                    ? const Color(0xFFFF6B6B)
                    : const Color(0xFF4ECDC4),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.isRestart ? '🔄' : '▶️',
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(width: 10),
              Text(
                widget.isRestart ? 'Tekrar Oyna!' : 'Başla!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
