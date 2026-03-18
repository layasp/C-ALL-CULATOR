import 'package:flutter/material.dart';
import '../logic/game_logic.dart';

class LoveCalculatorPage extends StatefulWidget {
  const LoveCalculatorPage({super.key});

  @override
  State<LoveCalculatorPage> createState() => _LoveCalculatorPageState();
}

class _LoveCalculatorPageState extends State<LoveCalculatorPage> {
  final _name1 = TextEditingController();
  final _name2 = TextEditingController();
  int _score = 0;
  bool _showResult = false;

  void _checkLove() {
    setState(() {
      _score = GameLogic.calculateLove(_name1.text, _name2.text);
      _showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-upid-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const Icon(Icons.favorite, color: Colors.red, size: 80),
            const SizedBox(height: 20),
            TextField(
              controller: _name1,
              decoration: const InputDecoration(labelText: "Your Name", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            const Text("❤️", style: TextStyle(fontSize: 24)),
            const SizedBox(height: 15),
            TextField(
              controller: _name2,
              decoration: const InputDecoration(labelText: "Their Name", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _checkLove,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white),
              child: const Text("CALCULATE MATCH"),
            ),
            const SizedBox(height: 40),
            if (_showResult) ...[
              Text("Match Score:", style: TextStyle(color: Colors.grey.shade600)),
              Text("$_score%", style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.pink)),
              Text(_getMessage(_score), style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            ]
          ],
        ),
      ),
    );
  }

  String _getMessage(int score) {
    if (score > 80) return "A Match Made in Heaven! 💍";
    if (score > 50) return "There's a Spark! 🔥";
    if (score > 20) return "Friends... for now? ☕";
    return "Maybe try a different name? 😅";
  }
}