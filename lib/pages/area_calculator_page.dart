import 'package:flutter/material.dart';
import '../logic/geometry_logic.dart';
import '../uicomponents/shape_visuals.dart';

class AreaCalculatorPage extends StatefulWidget {
  const AreaCalculatorPage({super.key});

  @override
  State<AreaCalculatorPage> createState() => _AreaCalculatorPageState();
}

class _AreaCalculatorPageState extends State<AreaCalculatorPage> {
  String _selectedShape = 'Rectangle';
  
  // All possible input controllers
  final _c1 = TextEditingController(); // l, b, r, a
  final _c2 = TextEditingController(); // w, h, b, theta
  final _c3 = TextEditingController(); // h (for trapezoid)
  
  double _areaResult = 0.0;

  final Map<String, List<String>> _shapeInputs = {
    'Rectangle': ['Length (l)', 'Width (w)'],
    'Triangle': ['Base (b)', 'Height (h)'],
    'Circle': ['Radius (r)'],
    'Trapezoid': ['Base A (a)', 'Base B (b)', 'Height (h)'],
    'Sector': ['Radius (r)', 'Angle (θ in Degrees)'],
    'Ellipse': ['Semi-major Axis (a)', 'Semi-minor Axis (b)'],
    'Parallelogram': ['Base (b)', 'Height (h)'],
  };

  void _calculate() {
    double v1 = double.tryParse(_c1.text) ?? 0;
    double v2 = double.tryParse(_c2.text) ?? 0;
    double v3 = double.tryParse(_c3.text) ?? 0;
    
    double area = 0.0;
    switch (_selectedShape) {
      case 'Rectangle': area = GeometryLogic.calculateRectangleArea(v1, v2); break;
      case 'Triangle': area = GeometryLogic.calculateTriangleArea(v1, v2); break;
      case 'Circle': area = GeometryLogic.calculateCircleArea(v1); break;
      case 'Trapezoid': area = GeometryLogic.calculateTrapezoidArea(v1, v2, v3); break;
      case 'Sector': area = GeometryLogic.calculateSectorArea(v1, v2); break;
      case 'Ellipse': area = GeometryLogic.calculateEllipseArea(v1, v2); break;
      case 'Parallelogram': area = GeometryLogic.calculateParallelogramArea(v1, v2); break;
    }
    setState(() => _areaResult = area);
  }

  @override
  void dispose() {
    _c1.dispose(); _c2.dispose(); _c3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> labels = _shapeInputs[_selectedShape]!;

    return Scaffold(
      appBar: AppBar(title: const Text("C-shape-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // 1. Shape Selector
            DropdownButtonFormField<String>(
              value: _selectedShape,
              decoration: const InputDecoration(labelText: "Select Shape", border: OutlineInputBorder()),
              items: _shapeInputs.keys.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) {
                setState(() {
                  _selectedShape = val!;
                  _areaResult = 0.0;
                  _c1.clear(); _c2.clear(); _c3.clear();
                });
              },
            ),
            const SizedBox(height: 30),

            // 2. The Visual Aid (Dynamic based on selected shape)
            ShapeVisual(shapeType: _selectedShape),
            
            const SizedBox(height: 30),

            // 3. Dynamic Inputs
            if (labels.length >= 1) _buildInput(_c1, labels[0]),
            if (labels.length >= 2) ...[const SizedBox(height: 15), _buildInput(_c2, labels[1])],
            if (labels.length == 3) ...[const SizedBox(height: 15), _buildInput(_c3, labels[2])],
            
            const SizedBox(height: 40),

            // 4. Result Section
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.08),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.teal.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  const Text("Calculated Area:", style: TextStyle(color: Colors.grey, fontSize: 14)),
                  Text(
                    "${_areaResult.toStringAsFixed(2)} sq. units",
                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      onChanged: (_) => _calculate(), // Natural Input (Calc on change)
    );
  }
}