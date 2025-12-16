import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class GameButton extends StatelessWidget {
  final Color color;
  final int buttonId;
  final Function(int) onTap;

  const GameButton({
    super.key,
    required this.color,
    required this.buttonId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Provider'dan oyun durumunu dinliyoruz
    final gameProvider = Provider.of<GameProvider>(context);
    
    // Eğer şu an aktif olan (yanıp sönen) buton bu ise, isActive true olur.
    final bool isActive = gameProvider.activeButtonId == buttonId;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          // Oyuncu sırasındaysa tıklamayı işle
          if (gameProvider.isPlayerTurn) {
            onTap(buttonId);
          }
        },
        // Küçülme sorununu çözmek için Container'ı genişlet
        child: SizedBox.expand( 
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              // Rengi aktifliğe göre ayarlama (Aktifse tam renk, değilse soluk):
              color: isActive ? color.withOpacity(1.0) : color.withOpacity(0.6),
              borderRadius: BorderRadius.circular(15.0),
              border: isActive ? Border.all(color: Colors.white, width: 4.0) : null,
              boxShadow: isActive ? [
                BoxShadow(
                  color: color.withOpacity(0.8),
                  blurRadius: 10,
                  spreadRadius: 2,
                )
              ] : null,
            ),
          ),
        ),
      ),
    );
  }
}