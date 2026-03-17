import 'package:flutter/material.dart';
import '../logic/utility_logic.dart';

class GPAPage extends StatefulWidget {
  const GPAPage({super.key});

  @override
  State<GPAPage> createState() => _GPAPageState();
}

class _GPAPageState extends State<GPAPage> {
  // Lists to hold the controllers for each subject row
  final List<TextEditingController> _gradeControllers = [TextEditingController()];
  final List<TextEditingController> _creditControllers = [TextEditingController()];
  double _gpaResult = 0.0;

  void _addSubject() {
    setState(() {
      _gradeControllers.add(TextEditingController());
      _creditControllers.add(TextEditingController());
    });
  }

  void _removeSubject(int index) {
    if (_gradeControllers.length > 1) {
      setState(() {
        _gradeControllers.removeAt(index);
        _creditControllers.removeAt(index);
        _calculate();
      });
    }
  }

  void _calculate() {
    List<double> grades = [];
    List<double> credits = [];

    for (int i = 0; i < _gradeControllers.length; i++) {
      double? g = double.tryParse(_gradeControllers[i].text);
      double? c = double.tryParse(_creditControllers[i].text);
      if (g != null && c != null) {
        grades.add(g);
        credits.add(c);
      }
    }

    setState(() {
      _gpaResult = UtilityLogic.calculateGPA(grades, credits);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("GPA Calculator")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _gradeControllers.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _gradeControllers[index],
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: "Grade (e.g. 4.0)"),
                            onChanged: (_) => _calculate(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _creditControllers[index],
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: "Credits"),
                            onChanged: (_) => _calculate(),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _removeSubject(index),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Result Section
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.blue.shade900,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("YOUR GPA", style: TextStyle(color: Colors.white70, fontSize: 14)),
                    Text(_gpaResult.toStringAsFixed(2), style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: _addSubject,
                  icon: const Icon(Icons.add),
                  label: const Text("ADD SUBJECT"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}