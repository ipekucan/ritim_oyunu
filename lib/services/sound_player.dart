import 'package:audioplayers/audioplayers.dart';

class SoundPlayer {
  // Tek bir oynatıcı yeterli.
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Ses dosyalarının yolları (assets/sounds/ klasöründe olmalı)
  final Map<int, String> _soundPaths = {
    0: 'sounds/sound_0.mp3', 
    1: 'sounds/sound_1.mp3', 
    2: 'sounds/sound_2.mp3', 
    3: 'sounds/sound_3.mp3', 
  };

  void loadSounds() {
    // Sesleri önbelleğe yüklemeye gerek yok, doğrudan çalabiliriz.
  }

  Future<void> playSound(int soundId) async {
    String? assetPath = _soundPaths[soundId];
    if (assetPath != null) {
      // Sesin her zaman en baştan çalmasını sağlamak için durdurulup yeniden başlatılır.
      await _audioPlayer.stop(); 
      await _audioPlayer.play(AssetSource(assetPath));
    }
  }
}