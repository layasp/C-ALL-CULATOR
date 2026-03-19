import 'package:flutter/material.dart';
import '../logic/game_logic.dart';

class FlamesPage extends StatefulWidget {
  const FlamesPage({super.key});

  @override
  State<FlamesPage> createState() => _FlamesPageState();
}

class _FlamesPageState extends State<FlamesPage> {
  final _name1Controller = TextEditingController();
  final _name2Controller = TextEditingController();
  Map<String, dynamic>? _data;

  void _calculate() {
    if (_name1Controller.text.isNotEmpty && _name2Controller.text.isNotEmpty) {
      setState(() {
        _data = GameLogic.calculateFlames(_name1Controller.text, _name2Controller.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-onnection (FLAMES)")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(controller: _name1Controller, decoration: const InputDecoration(labelText: "Your Name")),
            const SizedBox(height: 10),
            TextField(controller: _name2Controller, decoration: const InputDecoration(labelText: "Crush's Name")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _calculate, child: const Text("Reveal Destiny")),
            
            if (_data != null) ...[
              const SizedBox(height: 40),
              const Text("Crossing out common letters:", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 10),
              
              // Display Names with crossed letters
              _buildNameDisplay(_name1Controller.text, _name2Controller.text),
              
              const SizedBox(height: 30),
              Text("Remaining Count: ${_data!['count']}", style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              
              // FLAMES Display
              _buildFlamesDisplay(),
              
              const SizedBox(height: 40),
              Text(GameLogic.getFlamesMeaning(_data!['resultLetter']), 
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildNameDisplay(String n1, String n2) {
    // Logic to see which letters are common for visual strikethrough
    List<String> temp1 = n1.toLowerCase().split('');
    List<String> temp2 = n2.toLowerCase().split('');
    List<bool> cross1 = List.filled(temp1.length, false);
    List<bool> cross2 = List.filled(temp2.length, false);

    for (int i = 0; i < temp1.length; i++) {
      for (int j = 0; j < temp2.length; j++) {
        if (temp1[i] == temp2[j] && !cross1[i] && !cross2[j] && temp1[i] != ' ') {
          cross1[i] = true;
          cross2[j] = true;
          break;
        }
      }
    }

    return Column(
      children: [
        _renderLetters(n1.split(''), cross1),
        const Text("vs", style: TextStyle(fontStyle: FontStyle.italic)),
        _renderLetters(n2.split(''), cross2),
      ],
    );
  }

  Widget _renderLetters(List<String> chars, List<bool> crosses) {
    return Wrap(
      children: List.generate(chars.length, (i) => Text(
        chars[i],
        style: TextStyle(
          fontSize: 22,
          decoration: crosses[i] ? TextDecoration.lineThrough : null,
          color: crosses[i] ? Colors.grey : Colors.black,
        ),
      )),
    );
  }

  Widget _buildFlamesDisplay() {
    const all = ["F", "L", "A", "M", "E", "S"];
    List<dynamic> eliminated = _data!['eliminated'];
    String result = _data!['resultLetter'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: all.map((letter) {
        bool isEliminated = eliminated.contains(letter);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            letter,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              decoration: isEliminated ? TextDecoration.lineThrough : null,
              color: letter == result ? Colors.teal : (isEliminated ? Colors.red.withOpacity(0.4) : Colors.black),
            ),
          ),
        );
      }).toList(),
    );
  }
}