import 'package:flutter/material.dart';
import 'dart:math' as math;

class LoadingTortoise extends StatefulWidget {
  const LoadingTortoise({super.key});

  @override
  State<LoadingTortoise> createState() => _LoadingTortoiseState();
}

class _LoadingTortoiseState extends State<LoadingTortoise> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Setting up the rotation animation
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(); // This makes it spin forever
  }

  @override
  void dispose() {
    _controller.dispose(); // Clean up the controller when the widget is destroyed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The Spinning Part
            AnimatedBuilder(
              animation: _controller,
              builder: (_, child) {
                return Transform.rotate(
                  angle: _controller.value * 2 * math.pi,
                  child: child,
                );
              },
              child: const Text(
                '🐢', 
                style: TextStyle(fontSize: 80),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Slow and steady...",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w300,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}