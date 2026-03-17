import 'package:flutter/material.dart';
import '../logic/date_logic.dart';

class AgePage extends StatefulWidget {
  const AgePage({super.key});

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  DateTime? _selectedDate;
  Map<String, int>? _ageResult;

  void _presentDatePicker() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(1900),
      lastDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _ageResult = DateLogic.calculateAge(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Age Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Select your Date of Birth",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            
            // Date Picker Button
            ElevatedButton.icon(
              onPressed: _presentDatePicker,
              icon: const Icon(Icons.calendar_month),
              label: Text(_selectedDate == null 
                ? "Choose Date" 
                : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}"),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
            ),

            const SizedBox(height: 40),

            // Result Display
            if (_ageResult != null)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    const Text("Your Current Age", style: TextStyle(color: Colors.blueGrey)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildResultUnit(_ageResult!['years']!, "Years"),
                        _buildResultUnit(_ageResult!['months']!, "Months"),
                        _buildResultUnit(_ageResult!['days']!, "Days"),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultUnit(int value, String unit) {
    return Column(
      children: [
        Text("$value", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue)),
        Text(unit, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}