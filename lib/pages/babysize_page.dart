import 'package:flutter/material.dart';
import '../logic/health_logic.dart';

class BabySizePage extends StatefulWidget {
  const BabySizePage({super.key});

  @override
  State<BabySizePage> createState() => _BabySizePageState();
}

class _BabySizePageState extends State<BabySizePage> {
  DateTime? _dueDate;
  int _currentWeek = 0;
  BabySize? _currentSize;

  void _updateSize(DateTime picked) {
    setState(() {
      _dueDate = picked;
      _currentWeek = PregnancyLogic.getCurrentWeek(picked);
      _currentSize = PregnancyLogic.getBabySize(_currentWeek);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Baby Size Calculator")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_dueDate == null) ...[
                const Icon(Icons.child_care, size: 80, color: Colors.pinkAccent),
                const SizedBox(height: 20),
                const Text("When is the big day?", style: TextStyle(fontSize: 20)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().add(const Duration(days: 200)),
                      firstDate: DateTime.now().subtract(const Duration(days: 30)),
                      lastDate: DateTime.now().add(const Duration(days: 300)),
                    );
                    if (picked != null) _updateSize(picked);
                  },
                  child: const Text("Select Due Date"),
                ),
              ] else ...[
                Text("Week $_currentWeek", style: const TextStyle(fontSize: 24, color: Colors.grey)),
                const SizedBox(height: 10),
                const Text("Your baby is the size of a...", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 30),
                
                // The Big Fruit Card
                Container(
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: Colors.pink.withOpacity(0.05),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.pink.shade100, width: 2),
                  ),
                  child: Text(_currentSize!.icon, style: const TextStyle(fontSize: 100)),
                ),
                
                const SizedBox(height: 30),
                Text(_currentSize!.fruit, 
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.pink)),
                const SizedBox(height: 20),
                
                // Specs Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStat(Icons.straighten, "Length", _currentSize!.length),
                    _buildStat(Icons.monitor_weight, "Weight", _currentSize!.weight),
                  ],
                ),
                
                const SizedBox(height: 50),
                TextButton(
                  onPressed: () => setState(() => _dueDate = null), 
                  child: const Text("Reset Date")
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.pink.shade300),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}