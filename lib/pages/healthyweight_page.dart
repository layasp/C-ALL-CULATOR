import 'package:flutter/material.dart';
import '../logic/health_logic.dart';

class HealthyWeightPage extends StatefulWidget {
  const HealthyWeightPage({super.key});

  @override
  State<HealthyWeightPage> createState() => _HealthyWeightPageState();
}

class _HealthyWeightPageState extends State<HealthyWeightPage> {
  final _heightController = TextEditingController();
  double _minWeight = 0.0;
  double _maxWeight = 0.0;
  double _idealWeight = 0.0;

  void _calculate() {
    double h = double.tryParse(_heightController.text) ?? 0;
    if (h > 50) { // Basic validation
      var range = HealthLogic.calculateHealthyWeightRange(h);
      setState(() {
        _minWeight = range['min']!;
        _maxWeight = range['max']!;
        _idealWeight = range['ideal']!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Healthy Weight Calculator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "Find your medically recommended weight range based on your height.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Your Height (cm)",
                prefixIcon: Icon(Icons.height),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => _calculate(),
            ),
            const SizedBox(height: 40),
            if (_minWeight > 0) _buildResultDisplay(),
            const SizedBox(height: 50),
            const Text("Made with ❤️ by Srilaya", style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildResultDisplay() {
    return Column(
      children: [
        const Text("Healthy Weight Range", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        const SizedBox(height: 10),
        Text(
          "${_minWeight.toStringAsFixed(1)} kg - ${_maxWeight.toStringAsFixed(1)} kg",
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.teal.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.orangeAccent),
              const SizedBox(width: 10),
              Text(
                "Ideal Weight: ${_idealWeight.toStringAsFixed(1)} kg",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }
}