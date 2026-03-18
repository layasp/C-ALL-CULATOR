import 'package:flutter/material.dart';
import '../logic/utility_logic.dart';

class BraSizePage extends StatefulWidget {
  const BraSizePage({super.key});

  @override
  State<BraSizePage> createState() => _BraSizePageState();
}

class _BraSizePageState extends State<BraSizePage> {
  final _underbustController = TextEditingController();
  final _bustController = TextEditingController();
  String _result = "--";

  void _calculate() {
    double under = double.tryParse(_underbustController.text) ?? 0;
    double bust = double.tryParse(_bustController.text) ?? 0;

    if (under > 0 && bust > under) {
      final size = UtilityLogic.calculateBraSize(under, bust);
      setState(() {
        _result = size['fullSize']!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bra Size Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _underbustController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Underbust (Inches)",
                helperText: "Measure snugly around your ribcage",
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => _calculate(),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _bustController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Bust (Inches)",
                helperText: "Measure around the fullest part of your bust",
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => _calculate(),
            ),
            const SizedBox(height: 50),
            const Text("Your Estimated Size:", style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.pink.shade200, width: 2),
              ),
              child: Text(
                _result,
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.pink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}