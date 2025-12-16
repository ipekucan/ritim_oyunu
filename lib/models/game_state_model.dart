// lib/models/game_state_model.dart

// Oyunun olası durumlarını tanımlar.
enum GameState { 
  ready,        // Başlama düğmesine basılmayı bekliyor
  playingRhythm, // Bilgisayarın sırayı oynattığı an
  waitingForInput, // Kullanıcının tuşlara basmasını bekliyor
  gameOver,     // Oyun bitti
}