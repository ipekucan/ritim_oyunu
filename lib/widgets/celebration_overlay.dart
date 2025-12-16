import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class CelebrationOverlay extends StatefulWidget {
  final bool celebrate;
  final Widget child;

  const CelebrationOverlay({
    super.key,
    required this.celebrate,
    required this.child,
  });

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void didUpdateWidget(CelebrationOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.celebrate && !oldWidget.celebrate) {
      _confettiController.play();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        // Sol üst köşeden konfeti
        Align(
          alignment: Alignment.topLeft,
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirection: -pi / 4,
            maxBlastForce: 30,
            minBlastForce: 10,
            emissionFrequency: 0.05,
            numberOfParticles: 20,
            gravity: 0.2,
            shouldLoop: false,
            colors: const [
              Color(0xFFFF6B6B),
              Color(0xFF4ECDC4),
              Color(0xFFFFE66D),
              Color(0xFF95E1D3),
              Color(0xFFF38181),
              Color(0xFFAA96DA),
              Color(0xFFFCBAD3),
            ],
            createParticlePath: (size) {
              // Yıldız şeklinde parçacıklar
              final path = Path();
              final random = Random();
              if (random.nextBool()) {
                // Yıldız
                final halfWidth = size.width / 2;
                final halfHeight = size.height / 2;
                path.moveTo(halfWidth, 0);
                for (int i = 0; i < 5; i++) {
                  final angle = (i * 4 * pi / 5) - pi / 2;
                  final nextAngle = ((i + 1) * 4 * pi / 5) - pi / 2;
                  path.lineTo(
                    halfWidth + halfWidth * cos(angle),
                    halfHeight + halfHeight * sin(angle),
                  );
                  path.lineTo(
                    halfWidth + halfWidth * 0.4 * cos((angle + nextAngle) / 2),
                    halfHeight + halfHeight * 0.4 * sin((angle + nextAngle) / 2),
                  );
                }
                path.close();
              } else {
                // Daire
                path.addOval(Rect.fromCircle(
                  center: Offset(size.width / 2, size.height / 2),
                  radius: size.width / 2,
                ));
              }
              return path;
            },
          ),
        ),
        // Sağ üst köşeden konfeti
        Align(
          alignment: Alignment.topRight,
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirection: -3 * pi / 4,
            maxBlastForce: 30,
            minBlastForce: 10,
            emissionFrequency: 0.05,
            numberOfParticles: 20,
            gravity: 0.2,
            shouldLoop: false,
            colors: const [
              Color(0xFFFF6B6B),
              Color(0xFF4ECDC4),
              Color(0xFFFFE66D),
              Color(0xFF95E1D3),
              Color(0xFFF38181),
              Color(0xFFAA96DA),
              Color(0xFFFCBAD3),
            ],
          ),
        ),
      ],
    );
  }
}

