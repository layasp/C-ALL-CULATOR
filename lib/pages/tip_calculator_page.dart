import 'package:flutter/material.dart';
import '../logic/utility_logic.dart';

class TipCalculatorPage extends StatefulWidget {
  const TipCalculatorPage({super.key});

  @override
  State<TipCalculatorPage> createState() => _TipCalculatorPageState();
}

class _TipCalculatorPageState extends State<TipCalculatorPage> {
  final _billController = TextEditingController();
  double _tipPercentage = 15.0;
  int _splitBy = 1;

  double _totalTip = 0.0;
  double _totalPerPerson = 0.0;

  void _calculate() {
    double bill = double.tryParse(_billController.text) ?? 0.0;
    var results = UtilityLogic.calculateTip(
      billAmount: bill,
      tipPercentage: _tipPercentage,
      splitBy: _splitBy,
    );

    setState(() {
      _totalTip = results['totalTip']!;
      _totalPerPerson = results['totalPerPerson']!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tip Calculator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _billController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Total Bill",
                prefixIcon: Icon(Icons.receipt_long),
                prefixText: "₹ ",
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => _calculate(),
            ),
            const SizedBox(height: 25),
            
            // Tip Percentage Selection
            const Align(alignment: Alignment.centerLeft, child: Text("Tip Percentage", style: TextStyle(fontWeight: FontWeight.bold))),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [10, 15, 18, 20].map((p) => ChoiceChip(
                label: Text("$p%"),
                selected: _tipPercentage == p.toDouble(),
                onSelected: (selected) {
                  setState(() => _tipPercentage = p.toDouble());
                  _calculate();
                },
              )).toList(),
            ),
            Slider(
              value: _tipPercentage,
              min: 0, max: 30, divisions: 30,
              label: "${_tipPercentage.round()}%",
              onChanged: (val) {
                setState(() => _tipPercentage = val);
                _calculate();
              },
            ),
            
            const SizedBox(height: 20),
            
            // Split Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Split among people", style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(onPressed: () => setState(() { if(_splitBy > 1) _splitBy--; _calculate(); }), icon: const Icon(Icons.remove_circle_outline)),
                    Text("$_splitBy", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(onPressed: () => setState(() { _splitBy++; _calculate(); }), icon: const Icon(Icons.add_circle_outline)),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: 40),
            _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _resultRow("Total Tip", "₹ ${_totalTip.toStringAsFixed(2)}"),
          const Divider(height: 30),
          _resultRow("Per Person", "₹ ${_totalPerPerson.toStringAsFixed(2)}", isLarge: true),
        ],
      ),
    );
  }

  Widget _resultRow(String label, String value, {bool isLarge = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: isLarge ? 18 : 14, fontWeight: isLarge ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(fontSize: isLarge ? 28 : 18, fontWeight: FontWeight.bold, color: Colors.teal)),
      ],
    );
  }
}