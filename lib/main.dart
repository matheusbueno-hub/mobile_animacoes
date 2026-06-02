import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MeditaEmPazApp());
}

class MeditaEmPazApp extends StatelessWidget {
  const MeditaEmPazApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medita em Paz',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'sans-serif', // Fornece uma leitura limpa
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff3a504b),
          background: const Color(0xFFF4F7F6),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
