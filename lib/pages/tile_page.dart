import 'package:flutter/material.dart';
import '../logic/utility_logic.dart';
import '../uicomponents/construction_visuals.dart';

class TileCalculatorPage extends StatefulWidget {
  const TileCalculatorPage({super.key});

  @override
  State<TileCalculatorPage> createState() => _TileCalculatorPageState();
}

class _TileCalculatorPageState extends State<TileCalculatorPage> {
  final _roomL = TextEditingController(text: "5"); // Meters
  final _roomW = TextEditingController(text: "4"); 
  final _tileL = TextEditingController(text: "60"); // CM
  final _tileW = TextEditingController(text: "60");
  final _grout = TextEditingController(text: "3"); // MM
  final _waste = TextEditingController(text: "10"); // %

  Map<String, dynamic> _res = {};

  void _calculate() {
    double rl = double.tryParse(_roomL.text) ?? 0;
    double rw = double.tryParse(_roomW.text) ?? 0;
    double tl = double.tryParse(_tileL.text) ?? 0;
    double tw = double.tryParse(_tileW.text) ?? 0;
    double g = double.tryParse(_grout.text) ?? 0;
    double w = double.tryParse(_waste.text) ?? 0;

    if (rl > 0 && tl > 0) {
      setState(() {
        _res = UtilityLogic.calculateTiles(
          roomLength: rl, roomWidth: rw,
          tileLength: tl, tileWidth: tw,
          groutSize: g, wastePercent: w,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-eramic-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Center(child: SizedBox(height: 120, width: 150, child: CustomPaint(painter: TilePainter()))),
            const SizedBox(height: 30),
            _buildSectionTitle("Room Dimensions (Meters)"),
            _buildRow(_roomL, "Length", _roomW, "Width"),
            const SizedBox(height: 20),
            _buildSectionTitle("Tile Dimensions (CM)"),
            _buildRow(_tileL, "Length", _tileW, "Width"),
            const SizedBox(height: 20),
            _buildRow(_grout, "Grout (MM)", _waste, "Waste (%)"),
            const SizedBox(height: 40),
            if (_res.isNotEmpty) _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Text("${_res['totalCount']} Tiles", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
          const Text("Required for this area", style: TextStyle(color: Colors.grey)),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _miniRes("Base", "${_res['baseCount']}"),
              _miniRes("Waste", "+${_res['wasteTiles']}"),
              _miniRes("Boxes", "~${_res['boxes']}"),
            ],
          )
        ],
      ),
    );
  }

  Widget _miniRes(String label, String val) {
    return Column(children: [Text(label, style: const TextStyle(fontSize: 12)), Text(val, style: const TextStyle(fontWeight: FontWeight.bold))]);
  }

  Widget _buildRow(TextEditingController c1, String l1, TextEditingController c2, String l2) {
    return Row(children: [
      Expanded(child: TextField(controller: c1, decoration: InputDecoration(labelText: l1, border: const OutlineInputBorder()), keyboardType: TextInputType.number, onChanged: (_) => _calculate())),
      const SizedBox(width: 15),
      Expanded(child: TextField(controller: c2, decoration: InputDecoration(labelText: l2, border: const OutlineInputBorder()), keyboardType: TextInputType.number, onChanged: (_) => _calculate())),
    ]);
  }

  Widget _buildSectionTitle(String title) {
    return Padding(padding: const EdgeInsets.only(bottom: 10), child: Align(alignment: Alignment.centerLeft, child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal))));
  }
}