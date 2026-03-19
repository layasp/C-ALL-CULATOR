import 'package:flutter/material.dart';
import '../logic/conversion_logic.dart';

class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  String _category = 'Length';
  late String _fromUnit;
  late String _toUnit;
  final _controller = TextEditingController();
  double _result = 0.0;

  final Map<String, List<String>> _unitOptions = {
    'Length': ['Meters', 'Kilometers', 'Centimeters', 'Feet', 'Inches', 'Miles'],
    'Weight': ['Kilograms', 'Grams', 'Pounds', 'Ounces'],
    'Temperature': ['Celsius', 'Fahrenheit', 'Kelvin'],
  };

  @override
  void initState() {
    super.initState();
    _fromUnit = _unitOptions[_category]![0];
    _toUnit = _unitOptions[_category]![1];
  }

  void _updateResult() {
    double input = double.tryParse(_controller.text) ?? 0.0;
    setState(() {
      _result = ConversionLogic.convert(input, _fromUnit, _toUnit, _category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-onvert-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Category Dropdown
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(labelText: "Category", border: OutlineInputBorder()),
              items: _unitOptions.keys.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (val) => setState(() {
                _category = val!;
                _fromUnit = _unitOptions[_category]![0];
                _toUnit = _unitOptions[_category]![1];
                _updateResult();
              }),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Enter Value", border: OutlineInputBorder()),
              onChanged: (_) => _updateResult(),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildUnitPicker(true)),
                const Icon(Icons.swap_horiz, color: Colors.teal),
                Expanded(child: _buildUnitPicker(false)),
              ],
            ),
            const SizedBox(height: 40),
            const Text("Result:", style: TextStyle(color: Colors.grey)),
            Text("${_result.toStringAsFixed(4)} $_toUnit", 
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
          ],
        ),
      ),
    );
  }

  Widget _buildUnitPicker(bool isFrom) {
    return DropdownButton<String>(
      value: isFrom ? _fromUnit : _toUnit,
      isExpanded: true,
      items: _unitOptions[_category]!.map((u) => DropdownMenuItem(value: u, child: Text(u))).toList(),
      onChanged: (val) {
        setState(() => isFrom ? _fromUnit = val! : _toUnit = val!);
        _updateResult();
      },
    );
  }
}