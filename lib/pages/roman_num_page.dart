import 'package:flutter/material.dart';
import '../logic/math_logic.dart';

class RomanPage extends StatefulWidget {
  const RomanPage({super.key});

  @override
  State<RomanPage> createState() => _RomanPageState();
}

class _RomanPageState extends State<RomanPage> {
  final TextEditingController _controller = TextEditingController();
  String _result = "";
  bool _isToRoman = true; // Toggle state

  void _convert() {
    setState(() {
      if (_controller.text.isEmpty) {
        _result = "";
        return;
      }

      if (_isToRoman) {
        int? input = int.tryParse(_controller.text);
        _result = input != null ? MathLogic.intToRoman(input) : "Enter a valid number";
      } else {
        int val = MathLogic.romanToInt(_controller.text);
        _result = val > 0 ? val.toString() : "Enter valid Roman numerals";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Roman Numeral Converter")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Mode Switcher
            SwitchListTile(
              title: Text(_isToRoman ? "Number to Roman" : "Roman to Number"),
              subtitle: const Text("Tap to switch direction"),
              value: _isToRoman,
              onChanged: (val) => setState(() {
                _isToRoman = val;
                _controller.clear();
                _result = "";
              }),
            ),
            const SizedBox(height: 20),
            
            TextField(
              controller: _controller,
              keyboardType: _isToRoman ? TextInputType.number : TextInputType.text,
              decoration: InputDecoration(
                labelText: _isToRoman ? "Enter Number (1-3999)" : "Enter Roman Numerals",
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(icon: const Icon(Icons.clear), onPressed: () => _controller.clear()),
              ),
              onChanged: (_) => _convert(), // Real-time calculation
            ),
            
            const SizedBox(height: 40),
            
            const Text("Result:", style: TextStyle(color: Colors.grey)),
            Text(
              _result.isEmpty ? "---" : _result,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}