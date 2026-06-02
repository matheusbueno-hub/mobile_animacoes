import 'package:flutter/material.dart';
import 'meditation_screen.dart';
import '../animations/page_transitions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _breatheController;

  @override
  void initState() {
    super.initState();
    // Controlador para fazer o botão pulsar sozinho na tela inicial
    _breatheController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _breatheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8ECEB), Color(0xFFC7D3D0)], // Tons zen degradê
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.spa, size: 80, color: Color(0xff3a504b)),
              const SizedBox(height: 16),
              const Text(
                "Medita em Paz",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w300, color: Color(0xff2c3d39), letterSpacing: 2),
              ),
              const SizedBox(height: 8),
              const Text(
                "Encontre o seu equilíbrio interior",
                style: TextStyle(fontSize: 16, color: Color(0xff5a706b)),
              ),
              const SizedBox(height: 60),
              
              // Botão com animação contínua de pulso/respiração
              AnimatedBuilder(
                animation: _breatheController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.0 + (_breatheController.value * 0.05), // Pulsa 5%
                    child: child,
                  );
                },
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff3a504b),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageTransitions.peaceRoute(const MeditationScreen()),
                    );
                  },
                  child: const Text(
                    "Começar Sessão",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, letterSpacing: 1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
