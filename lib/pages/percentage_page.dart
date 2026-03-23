import 'package:flutter/material.dart';
import '../logic/math_logic.dart';

class PercentagePage extends StatefulWidget {
  const PercentagePage({super.key});

  @override
  State<PercentagePage> createState() => _PercentagePageState();
}

class _PercentagePageState extends State<PercentagePage> {
  // Controller sets for the 3 modes
  final _p1 = TextEditingController(); // Percent
  final _t1 = TextEditingController(); // Total
  String _res1 = "0";

  final _v2 = TextEditingController(); // Value
  final _t2 = TextEditingController(); // Total
  String _res2 = "0";

  final _o3 = TextEditingController(); // Old
  final _n3 = TextEditingController(); // New
  String _res3 = "0";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-ent-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildCalcCard(
              title: "What is X% of Y?",
              child: Column(
                children: [
                  _rowInput("What is", _p1, "% of", _t1, (val) {
                    setState(() => _res1 = MathLogic.calculatePercentage(
                      double.tryParse(_p1.text) ?? 0, 
                      double.tryParse(_t1.text) ?? 0
                    ).toStringAsFixed(2));
                  }),
                  const Divider(),
                  _resultText("Result: $_res1"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildCalcCard(
              title: "X is what % of Y?",
              child: Column(
                children: [
                  _rowInput("", _v2, "is what % of", _t2, (val) {
                    setState(() => _res2 = MathLogic.calculatePercentageRatio(
                      double.tryParse(_v2.text) ?? 0, 
                      double.tryParse(_t2.text) ?? 0
                    ).toStringAsFixed(2));
                  }),
                  const Divider(),
                  _resultText("Result: $_res2 %"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildCalcCard(
              title: "Percentage Increase/Decrease",
              child: Column(
                children: [
                  _rowInput("From", _o3, "to", _n3, (val) {
                    setState(() => _res3 = MathLogic.calculatePercentageChange(
                      double.tryParse(_o3.text) ?? 0, 
                      double.tryParse(_n3.text) ?? 0
                    ).toStringAsFixed(2));
                  }),
                  const Divider(),
                  _resultText("Change: $_res3 %"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalcCard({required String title, required Widget child}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(padding: const EdgeInsets.all(16), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
          const SizedBox(height: 15),
          child,
        ],
      )),
    );
  }

  Widget _rowInput(String pre, TextEditingController c1, String mid, TextEditingController c2, Function(String) onCh) {
    return Row(
      children: [
        if (pre.isNotEmpty) Text("$pre "),
        Expanded(child: TextField(controller: c1, keyboardType: TextInputType.number, onChanged: onCh, decoration: const InputDecoration(isDense: true))),
        Text(" $mid "),
        Expanded(child: TextField(controller: c2, keyboardType: TextInputType.number, onChanged: onCh, decoration: const InputDecoration(isDense: true))),
      ],
    );
  }

  Widget _resultText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
    );
  }
}