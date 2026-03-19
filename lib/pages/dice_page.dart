import 'package:c_all_culator/logic/utility_logic.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class DiceRollPage extends StatefulWidget {
  const DiceRollPage({super.key});

  @override
  State<DiceRollPage> createState() => _DiceRollPageState();
}

class _DiceRollPageState extends State<DiceRollPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _currentValue = 1;
  bool _isRolling = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  void _roll() async {
    if (_isRolling) return;

    setState(() => _isRolling = true);
    
    // Animate multiple quick rolls for a "rolling" effect
    for (int i = 0; i < 10; i++) {
      await Future.delayed(const Duration(milliseconds: 50));
      setState(() {
        _currentValue = UtilityLogic.rollDie();
      });
    }

    _controller.forward(from: 0);
    setState(() => _isRolling = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dice roller")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Shaking Animation Wrapper
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final sineValue = math.sin(_controller.value * 2 * math.pi * 3);
                return Transform.translate(
                  offset: Offset(sineValue * 10, 0),
                  child: Transform.rotate(
                    angle: sineValue * 0.1,
                    child: child,
                  ),
                );
              },
              child: _buildDieFace(_currentValue),
            ),
            const SizedBox(height: 80),
            ElevatedButton.icon(
              onPressed: _isRolling ? null : _roll,
              icon: const Icon(Icons.refresh),
              label: const Text("ROLL DICE"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Visual representation of the die face
  Widget _buildDieFace(int value) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black, width: 2),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(4, 4)),
        ],
      ),
      child: _getDotsForValue(value),
    );
  }

  Widget _getDotsForValue(int value) {
    // Positioning dots using a Grid or Stack
    return Center(
      child: Text(
        "$value", // You can replace this with a Grid of dots for a more visual look
        style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}