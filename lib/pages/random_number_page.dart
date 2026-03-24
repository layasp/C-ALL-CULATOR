import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../logic/utility_logic.dart';

class RandomGeneratorPage extends StatefulWidget {
  const RandomGeneratorPage({super.key});

  @override
  State<RandomGeneratorPage> createState() => _RandomGeneratorPageState();
}

class _RandomGeneratorPageState extends State<RandomGeneratorPage> {
  final _minController = TextEditingController(text: "1");
  final _maxController = TextEditingController(text: "100");
  final _countController = TextEditingController(text: "1");
  
  List<int> _results = [];
  final List<String> _history = [];

  void _generate() {
    int min = int.tryParse(_minController.text) ?? 1;
    int max = int.tryParse(_maxController.text) ?? 100;
    int count = int.tryParse(_countController.text) ?? 1;

    // Safety check for count to prevent UI lag
    if (count > 100) count = 100;

    setState(() {
      _results = UtilityLogic.generateMultiple(min, max, count);
      _history.insert(0, _results.join(", "));
      if (_history.length > 10) _history.removeLast();
    });
    
    HapticFeedback.vibrate(); // Give the user a physical "click" feel
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Random Number Generator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildRangeInputs(),
            const SizedBox(height: 30),
            _buildResultDisplay(),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _generate,
              icon: const Icon(Icons.casino),
              label: const Text("GENERATE", style: TextStyle(letterSpacing: 2)),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Colors.deepPurple.shade50,
                foregroundColor: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 40),
            _buildHistorySection(),
          ],
        ),
      ),
    );
  }

  Widget _buildRangeInputs() {
    return Row(
      children: [
        Expanded(child: _textField(_minController, "Min")),
        const SizedBox(width: 15),
        Expanded(child: _textField(_maxController, "Max")),
        const SizedBox(width: 15),
        Expanded(child: _textField(_countController, "Qty")),
      ],
    );
  }

  Widget _textField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
    );
  }

  Widget _buildResultDisplay() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.deepPurple.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepPurple.withOpacity(0.2)),
      ),
      child: Center(
        child: Text(
          _results.isEmpty ? "?" : _results.join(", "),
          style: TextStyle(
            fontSize: _results.length > 5 ? 24 : 48,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildHistorySection() {
    if (_history.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("History (Latest 10)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        const Divider(),
        ..._history.map((h) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(h, style: const TextStyle(color: Colors.black54)),
        )),
      ],
    );
  }
}