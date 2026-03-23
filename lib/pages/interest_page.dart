import 'package:flutter/material.dart';
import '../logic/math_logic.dart';

class InterestCalculatorPage extends StatefulWidget {
  const InterestCalculatorPage({super.key});

  @override
  State<InterestCalculatorPage> createState() => _InterestCalculatorPageState();
}

class _InterestCalculatorPageState extends State<InterestCalculatorPage> {
  final _pController = TextEditingController();
  final _rController = TextEditingController();
  final _tController = TextEditingController();
  
  bool _isCompound = false;
  int _compoundingFrequency = 12; // Monthly default
  double _interest = 0.0;
  double _total = 0.0;

  final Map<int, String> _frequencies = {
    1: "Annually",
    2: "Semi-Annually",
    4: "Quarterly",
    12: "Monthly",
    365: "Daily",
  };

  void _calculate() {
    double p = double.tryParse(_pController.text) ?? 0.0;
    double r = double.tryParse(_rController.text) ?? 0.0;
    double t = double.tryParse(_tController.text) ?? 0.0;

    if (p <= 0 || r <= 0 || t <= 0) return;

    Map<String, double> result;
    if (_isCompound) {
      result = MathLogic.calculateCompoundInterest(p, r, t, _compoundingFrequency);
    } else {
      result = MathLogic.calculateSimpleInterest(p, r, t);
    }

    setState(() {
      _interest = result['interest']!;
      _total = result['total']!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-interest-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Toggle Switch
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text("Simple"), icon: Icon(Icons.linear_scale)),
                ButtonSegment(value: true, label: Text("Compound"), icon: Icon(Icons.trending_up)),
              ],
              selected: {_isCompound},
              onSelectionChanged: (val) {
                setState(() => _isCompound = val.first);
                _calculate();
              },
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _pController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Principal Amount (P)", prefixText: "₹ ", border: OutlineInputBorder()),
              onChanged: (_) => _calculate(),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _rController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "Rate (%)", suffixText: "%", border: OutlineInputBorder()),
                    onChanged: (_) => _calculate(),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: TextField(
                    controller: _tController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "Time (Years)", suffixText: "Yrs", border: OutlineInputBorder()),
                    onChanged: (_) => _calculate(),
                  ),
                ),
              ],
            ),
            if (_isCompound) ...[
              const SizedBox(height: 15),
              DropdownButtonFormField<int>(
                value: _compoundingFrequency,
                decoration: const InputDecoration(labelText: "Compounding Frequency", border: OutlineInputBorder()),
                items: _frequencies.entries.map((e) => DropdownMenuItem(value: e.key, child: Text(e.value))).toList(),
                onChanged: (val) {
                  setState(() => _compoundingFrequency = val!);
                  _calculate();
                },
              ),
            ],
            const SizedBox(height: 40),
            
            // Results Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.teal.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  _resultRow("Interest Earned", _interest),
                  const Divider(),
                  _resultRow("Total Amount", _total, isBold: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultRow(String title, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text("₹ ${value.toStringAsFixed(2)}", style: TextStyle(fontSize: 18, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: Colors.teal.shade700)),
        ],
      ),
    );
  }
}