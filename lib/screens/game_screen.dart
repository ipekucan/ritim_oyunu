import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/game_button.dart';
import '../widgets/game_status_board.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);

    void handleTap(int id) {
      gameProvider.handleUserTap(id);
    }

    // Oyun durumuna göre üstte gösterilecek mesajı döndürür
    String getStatusText() {
      if (gameProvider.isGameOver) {
        return 'Oyun Bitti! Skor: ${gameProvider.score}';
      } else if (gameProvider.currentSequence.isEmpty) {
        return 'Başlamak İçin Tıkla!';
      } else if (!gameProvider.isPlayerTurn) {
        return 'Ritmi İzle...';
      } else {
        return 'Sıra Sende! Ritmi tekrarla.';
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ritim Tekrarlama (Simon Says)'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              
              // Oyun Durumu Panosu
              GameStatusBoard(
                statusText: getStatusText(), 
                score: gameProvider.score,
              ),

              // Ritim Düğmeleri (4'lü Izgara)
              SizedBox(
                width: 300, 
                height: 300,
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          // Yeşil (Id 0)
                          Expanded(
                            child: GameButton(
                              color: Colors.green.shade600,
                              buttonId: 0,
                              onTap: handleTap,
                            ),
                          ),
                          // Kırmızı (Id 1)
                          Expanded(
                            child: GameButton(
                              color: Colors.red.shade600,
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
                          // Sarı (Id 2)
                          Expanded(
                            child: GameButton(
                              color: Colors.amber.shade600,
                              buttonId: 2,
                              onTap: handleTap,
                            ),
                          ),
                          // Mavi (Id 3)
                          Expanded(
                            child: GameButton(
                              color: Colors.blue.shade600,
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

              // Başlat/Yeniden Başlat Butonu
              if (gameProvider.currentSequence.isEmpty || gameProvider.isGameOver)
                ElevatedButton(
                  onPressed: gameProvider.startGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                    textStyle: const TextStyle(fontSize: 20),
                  ),
                  child: Text(gameProvider.isGameOver ? 'YENİDEN BAŞLA' : 'OYUNA BAŞLA'),
                ),
              
              // Boşluk doldurucu
              if (gameProvider.currentSequence.isNotEmpty && !gameProvider.isGameOver)
                const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}