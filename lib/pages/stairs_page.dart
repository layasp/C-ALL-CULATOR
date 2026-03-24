import 'package:flutter/material.dart';
import '../logic/utility_logic.dart';
import '../uicomponents/construction_visuals.dart';

class StairCalculatorPage extends StatefulWidget {
  const StairCalculatorPage({super.key});

  @override
  State<StairCalculatorPage> createState() => _StairCalculatorPageState();
}

class _StairCalculatorPageState extends State<StairCalculatorPage> {
  final _riseController = TextEditingController(text: "250"); // Total Rise
  final _targetRiserController = TextEditingController(text: "18"); // Desired Riser
  final _treadController = TextEditingController(text: "25"); // Tread Depth

  Map<String, double> _results = {};

  @override
  void initState() {
    super.initState();
    _calculate();
  }

  void _calculate() {
    double totalRise = double.tryParse(_riseController.text) ?? 0;
    double targetRiser = double.tryParse(_targetRiserController.text) ?? 0;
    double tread = double.tryParse(_treadController.text) ?? 0;

    if (totalRise > 0 && targetRiser > 0 && tread > 0) {
      setState(() {
        _results = UtilityLogic.calculateStairs(
          totalRise: totalRise,
          targetRiserHeight: targetRiser,
          treadDepth: tread,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-tep-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            SizedBox(height: 120, child: CustomPaint(painter: StairPainter(), size: const Size(200, 100))),
            const SizedBox(height: 30),
            _buildInput(_riseController, "Total Rise (Vertical Height)"),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: _buildInput(_targetRiserController, "Target Riser Ht")),
                const SizedBox(width: 15),
                Expanded(child: _buildInput(_treadController, "Tread Depth")),
              ],
            ),
            const SizedBox(height: 30),
            if (_results.isNotEmpty) _buildResultGrid(),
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

  Widget _buildResultGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 2.5,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _resTile("Risers", _results['risers']!.toInt().toString()),
        _resTile("Riser Height", "${_results['riserHeight']!.toStringAsFixed(2)} cm"),
        _resTile("Treads", _results['treads']!.toInt().toString()),
        _resTile("Total Run", "${_results['totalRun']!.toStringAsFixed(2)} cm"),
        _resTile("Stringer", "${_results['stringerLength']!.toStringAsFixed(1)} cm"),
        _resTile("Angle", "${_results['angle']!.toStringAsFixed(1)}°"),
      ],
    );
  }

  Widget _resTile(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.teal.withOpacity(0.05), borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
        ],
      ),
    );
  }
}