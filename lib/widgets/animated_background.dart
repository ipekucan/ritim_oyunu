import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late List<FloatingElement> _elements;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _elements = List.generate(15, (index) => FloatingElement.random());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Gradient arka plan
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF667EEA), // Mor-mavi
                Color(0xFF764BA2), // Mor
                Color(0xFFF093FB), // Pembe
                Color(0xFFF5576C), // Mercan
              ],
              stops: [0.0, 0.3, 0.7, 1.0],
            ),
          ),
        ),
        // Yüzen elementler
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: FloatingElementsPainter(
                elements: _elements,
                progress: _controller.value,
              ),
              size: Size.infinite,
            );
          },
        ),
        // Ana içerik
        widget.child,
      ],
    );
  }
}

class FloatingElement {
  final double x;
  final double y;
  final double size;
  final double speed;
  final String emoji;
  final double rotationSpeed;

  FloatingElement({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.emoji,
    required this.rotationSpeed,
  });

  factory FloatingElement.random() {
    final random = Random();
    final emojis = ['⭐', '🌟', '✨', '💫', '🎵', '🎶', '🌈', '☁️', '🦋', '🎈'];
    return FloatingElement(
      x: random.nextDouble(),
      y: random.nextDouble(),
      size: 20 + random.nextDouble() * 30,
      speed: 0.3 + random.nextDouble() * 0.7,
      emoji: emojis[random.nextInt(emojis.length)],
      rotationSpeed: random.nextDouble() * 2 - 1,
    );
  }
}

class FloatingElementsPainter extends CustomPainter {
  final List<FloatingElement> elements;
  final double progress;

  FloatingElementsPainter({required this.elements, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (var element in elements) {
      final y = (element.y + progress * element.speed) % 1.2 - 0.1;
      final x = element.x + sin(progress * 2 * pi * element.rotationSpeed) * 0.05;

      final textPainter = TextPainter(
        text: TextSpan(
          text: element.emoji,
          style: TextStyle(fontSize: element.size),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      final opacity = (1 - (y - 0.5).abs() * 2).clamp(0.3, 0.8);
      canvas.saveLayer(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = Colors.white.withOpacity(opacity),
      );

      textPainter.paint(
        canvas,
        Offset(x * size.width, y * size.height),
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant FloatingElementsPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

