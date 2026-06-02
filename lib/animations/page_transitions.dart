import 'package:flutter/material.dart';

class PageTransitions {
  static Route peaceRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 1000), // Mais lento para notar a paz
      reverseTransitionDuration: const Duration(milliseconds: 700),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curve = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOutCubic, // Efeito suave de aceleração/desaceleração
        );

        return FadeTransition(
          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curve),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1.0).animate(curve), // Expansão nítida
            child: child,
          ),
        );
      },
    );
  }
}