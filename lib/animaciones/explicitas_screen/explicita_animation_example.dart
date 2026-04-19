import 'package:flutter/material.dart';

class ExplicitaAnimationExample extends StatefulWidget {
  const ExplicitaAnimationExample({super.key});

  @override
  State<ExplicitaAnimationExample> createState() =>
      _ExplicitaAnimationExampleState();
}

class _ExplicitaAnimationExampleState extends State<ExplicitaAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;

  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _sizeAnimation = Tween<double>(
      begin: 100,
      end: 200,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.addListener(() {
      setState(() {});
    });
  }

  void toggleAnimation() {
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    _isExpanded = !_isExpanded;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animación explícita')),
      body: Center(
        child: GestureDetector(
          onTap: toggleAnimation,
          child: Container(
            width: _sizeAnimation.value,
            height: _sizeAnimation.value,
            color: Colors.red,
            child: const Center(
              child: Text('Toca aquí', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
