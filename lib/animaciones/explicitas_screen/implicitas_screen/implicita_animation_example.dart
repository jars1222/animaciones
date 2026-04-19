import 'package:flutter/material.dart';

class ImplicitaAnimationExample extends StatefulWidget {
  const ImplicitaAnimationExample({super.key});

  @override
  State<ImplicitaAnimationExample> createState() =>
      ImplicitaAnimationExampleState();
}

class ImplicitaAnimationExampleState extends State<ImplicitaAnimationExample> {
  bool big = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animación implícita')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              big = !big;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            width: big ? 200 : 100,
            height: big ? 200 : 100,
            color: big ? Colors.blue : Colors.orange,
            child: const Center(
              child: Text('Toca aquí', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
