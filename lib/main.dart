import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'screens/game_screen.dart';
import 'providers/game_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Tam ekran modu - çocuklar için daha immersive
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  // Sadece dikey mod
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(
    ChangeNotifierProvider(
      create: (context) => GameProvider(),
      child: const RhythmMentorApp(),
    ),
  );
}

class RhythmMentorApp extends StatelessWidget {
  const RhythmMentorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ritim Oyunu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.balooBhai2TextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      home: const GameScreen(),
    );
  }
}
