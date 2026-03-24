import '../logic/geometry_logic.dart';
import '../uicomponents/shape_visuals.dart';
import 'package:flutter/material.dart';

class VolumeCalculatorPage extends StatefulWidget {
  const VolumeCalculatorPage({super.key});

  @override
  State<VolumeCalculatorPage> createState() => _VolumeCalculatorPageState();
}

class _VolumeCalculatorPageState extends State<VolumeCalculatorPage> {
  String _selectedShape = 'Cube';
  final _c1 = TextEditingController(); // s, r, l, R
  final _c2 = TextEditingController(); // h, w, r (inner)
  final _c3 = TextEditingController(); // h (for tank/tube)
  double _volumeResult = 0.0;

  final Map<String, List<String>> _shapeInputs = {
    'Cube': ['Side (s)'],
    'Sphere': ['Radius (r)'],
    'Rectangular Tank': ['Length (l)', 'Width (w)', 'Height (h)'],
    'Cylinder': ['Radius (r)', 'Height (h)'],
    'Cone': ['Radius (r)', 'Height (h)'],
    'Tube': ['Outer Radius (R)', 'Inner Radius (r)', 'Height (h)'],
  };

  void _calculate() {
    double v1 = double.tryParse(_c1.text) ?? 0;
    double v2 = double.tryParse(_c2.text) ?? 0;
    double v3 = double.tryParse(_c3.text) ?? 0;

    setState(() {
      switch (_selectedShape) {
        case 'Cube':
          _volumeResult = VolumeLogic.cubeVolume(v1);
          break;
        case 'Sphere':
          _volumeResult = VolumeLogic.sphereVolume(v1);
          break;
        case 'Rectangular Tank':
          _volumeResult = VolumeLogic.tankVolume(v1, v2, v3);
          break;
        case 'Cylinder':
          _volumeResult = VolumeLogic.cylinderVolume(v1, v2);
          break;
        case 'Cone':
          _volumeResult = VolumeLogic.coneVolume(v1, v2);
          break;
        case 'Tube':
          _volumeResult = VolumeLogic.tubeVolume(v1, v2, v3);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> labels = _shapeInputs[_selectedShape]!;
    return Scaffold(
      appBar: AppBar(title: const Text("Volume Calculator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedShape,
              items: _shapeInputs.keys
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() {
                _selectedShape = val!;
                _calculate();
              }),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Select Shape",
              ),
            ),
            const SizedBox(height: 30),
            // Reusing the ShapeVisual widget with updated 3D painters
            ShapeVisual(shapeType: _selectedShape),
            const SizedBox(height: 30),
            _buildInput(_c1, labels[0]),
            if (labels.length >= 2) ...[
              const SizedBox(height: 15),
              _buildInput(_c2, labels[1]),
            ],
            if (labels.length == 3) ...[
              const SizedBox(height: 15),
              _buildInput(_c3, labels[2]),
            ],
            const SizedBox(height: 40),
            // Result Display
            _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      onChanged: (_) => _calculate(),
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
          const Text("Total Volume", style: TextStyle(color: Colors.black54)),
          Text(
            "${_volumeResult.toStringAsFixed(2)} units³",
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
        ],
      ),
    );
  }
}
