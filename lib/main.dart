import 'package:flutter/material.dart';
import 'package:animation/animaciones/explicitas_screen/explicita_animation_example.dart';
import 'package:animation/animaciones/explicitas_screen/implicitas_screen/implicita_animation_example.dart';

void main() {
  runApp(const AnimacionesApp());
}

class AnimacionesApp extends StatelessWidget {
  const AnimacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'demo de animaciones',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key}); // <-- CORREGIDO (mayúscula)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animaciones en Flutter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Animación implícita'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ImplicitaAnimationExample(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Animación explícita'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ExplicitaAnimationExample(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
