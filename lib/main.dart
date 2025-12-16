// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Provider paketini içeri aktar
import 'screens/game_screen.dart';
import 'providers/game_provider.dart';

void main() {
  // ChangeNotifierProvider ile GameProvider'ı uygulamanın ağacına ekliyoruz.
  runApp(
    ChangeNotifierProvider(
      create: (context) => GameProvider(), // GameProvider'ı oluştur ve yönet
      child: const RhythmMentorApp(),
    ),
  );
}

class RhythmMentorApp extends StatelessWidget {
  const RhythmMentorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ritim Tekrarlama',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const GameScreen(), 
    );
  }
}