import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class GameButton extends StatefulWidget {
  final int buttonId;
  final Function(int) onTap;

  const GameButton({
    super.key,
    required this.buttonId,
    required this.onTap,
  });

  @override
  State<GameButton> createState() => _GameButtonState();
}

class _GameButtonState extends State<GameButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  // Her buton için renk ve emoji
  static const List<ButtonStyle> _buttonStyles = [
    ButtonStyle(
      emoji: '🐸',
      name: 'Kurbağa',
      gradient: [Color(0xFF00D26A), Color(0xFF00B359)],
      shadowColor: Color(0xFF00994D),
      glowColor: Color(0xFF7DFFB3),
    ),
    ButtonStyle(
      emoji: '🦊',
      name: 'Tilki',
      gradient: [Color(0xFFFF6B6B), Color(0xFFEE5A5A)],
      shadowColor: Color(0xFFCC4444),
      glowColor: Color(0xFFFFAAAA),
    ),
    ButtonStyle(
      emoji: '🐥',
      name: 'Civciv',
      gradient: [Color(0xFFFFD93D), Color(0xFFFFC107)],
      shadowColor: Color(0xFFE6A800),
      glowColor: Color(0xFFFFF176),
    ),
    ButtonStyle(
      emoji: '🐳',
      name: 'Balina',
      gradient: [Color(0xFF6C63FF), Color(0xFF5A52E0)],
      shadowColor: Color(0xFF4840B3),
      glowColor: Color(0xFFB3AEFF),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  ButtonStyle get _style => _buttonStyles[widget.buttonId];

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final bool isActive = gameProvider.activeButtonId == widget.buttonId;
    final bool canTap = gameProvider.isPlayerTurn && !gameProvider.isGameOver;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value * (isActive ? 1.1 : 1.0),
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTapDown: canTap ? (_) => _onTapDown() : null,
          onTapUp: canTap ? (_) => _onTapUp() : null,
          onTapCancel: canTap ? _onTapCancel : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isActive || _isPressed
                    ? [_style.glowColor, ..._style.gradient]
                    : _style.gradient,
              ),
              borderRadius: BorderRadius.circular(25.0),
              border: Border.all(
                color: isActive ? Colors.white : Colors.white.withOpacity(0.5),
                width: isActive ? 5.0 : 3.0,
              ),
              boxShadow: [
                // Alt gölge (3D efekt)
                BoxShadow(
                  color: _style.shadowColor,
                  offset: const Offset(0, 8),
                  blurRadius: 0,
                ),
                // Dış glow
                if (isActive)
                  BoxShadow(
                    color: _style.glowColor.withOpacity(0.8),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Emoji
                  AnimatedScale(
                    scale: isActive ? 1.3 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      _style.emoji,
                      style: TextStyle(
                        fontSize: isActive ? 55 : 45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // İsim
                  Text(
                    _style.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: _style.shadowColor,
                          offset: const Offset(1, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapDown() {
    setState(() => _isPressed = true);
    _bounceController.forward();
  }

  void _onTapUp() {
    setState(() => _isPressed = false);
    _bounceController.reverse();
    widget.onTap(widget.buttonId);
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _bounceController.reverse();
  }
}

class ButtonStyle {
  final String emoji;
  final String name;
  final List<Color> gradient;
  final Color shadowColor;
  final Color glowColor;

  const ButtonStyle({
    required this.emoji,
    required this.name,
    required this.gradient,
    required this.shadowColor,
    required this.glowColor,
  });
}
