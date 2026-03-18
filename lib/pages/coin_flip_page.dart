import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../logic/utility_logic.dart';

class CoinFlipPage extends StatefulWidget {
  const CoinFlipPage({super.key});

  @override
  State<CoinFlipPage> createState() => _CoinFlipPageState();
}

class _CoinFlipPageState extends State<CoinFlipPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isHeads = true;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack),
    );
  }

  void _tossCoin() {
    if (_isAnimating) return;

    final newResult = UtilityLogic.flipCoin();
    double start = _animation.value;
    double extraSpins = 4 * math.pi;
    double target = start + extraSpins + (newResult == _isHeads ? 0 : math.pi);

    setState(() {
      _isAnimating = true;
      _animation = Tween<double>(begin: start, end: target).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
    });

    _controller.forward(from: 0).then((_) {
      setState(() {
        _isHeads = newResult;
        _isAnimating = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Coin Toss")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                // Determine which side to show based on rotation angle
                final angle = _animation.value % (2 * math.pi);
                final isBackVisible = angle > math.pi / 2 && angle < 3 * math.pi / 2;

                return Transform(
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001) // Perspective effect
                    ..rotateY(_animation.value),
                  alignment: Alignment.center,
                  child: isBackVisible
                     ? Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationY(math.pi), 
                        child: _buildCoinSide("TAILS", Colors.orange.shade800),
                      )
                     : _buildCoinSide("HEADS", Colors.amber),
                );
              },
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: _isAnimating ? null : _tossCoin,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                backgroundColor: Colors.teal,
              ),
              child: const Text("FLIP COIN", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinSide(String text, Color color) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
      ),
      child: Center(
        child: Text(text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}