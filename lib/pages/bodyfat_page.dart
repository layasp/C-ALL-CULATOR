import 'package:flutter/material.dart';
import '../logic/health_logic.dart';

class BodyFatPage extends StatefulWidget {
  const BodyFatPage({super.key});

  @override
  State<BodyFatPage> createState() => _BodyFatPageState();
}

class _BodyFatPageState extends State<BodyFatPage> {
  bool _isMale = true;
  final _heightController = TextEditingController();
  final _neckController = TextEditingController();
  final _waistController = TextEditingController();
  final _hipController = TextEditingController();

  double _bodyFat = 0.0;
  String _category = "---";

  void _calculate() {
    double h = double.tryParse(_heightController.text) ?? 0;
    double n = double.tryParse(_neckController.text) ?? 0;
    double w = double.tryParse(_waistController.text) ?? 0;
    double hip = double.tryParse(_hipController.text) ?? 0;

    if (h > 0 && n > 0 && w > 0 && (!_isMale ? hip > 0 : true)) {
      double result = HealthLogic.calculateBodyFat(
        isMale: _isMale, height: h, neck: n, waist: w, hip: hip
      );
      setState(() {
        _bodyFat = result;
        _category = HealthLogic.getCategory(result, _isMale);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Body Fat Calculator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text("Male"), icon: Icon(Icons.male)),
                ButtonSegment(value: false, label: Text("Female"), icon: Icon(Icons.female)),
              ],
              selected: {_isMale},
              onSelectionChanged: (val) => setState(() {
                _isMale = val.first;
                _calculate();
              }),
            ),
            const SizedBox(height: 30),
            _buildInput(_heightController, "Height (cm)"),
            const SizedBox(height: 15),
            _buildInput(_neckController, "Neck (cm)"),
            const SizedBox(height: 15),
            _buildInput(_waistController, "Waist (cm)"),
            if (!_isMale) ...[
              const SizedBox(height: 15),
              _buildInput(_hipController, "Hips (cm)"),
            ],
            const SizedBox(height: 40),
            _buildResultCard(),
            const SizedBox(height: 20),
            const Text(
              "*Disclaimer: This is an estimation based on the Navy Method. For medical accuracy, consult a professional.",
              style: TextStyle(fontSize: 10, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      onChanged: (_) => _calculate(),
    );
  }

  Widget _buildResultCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.teal.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text("${_bodyFat.toStringAsFixed(1)}%", 
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.teal)),
          Text("Category: $_category", 
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}