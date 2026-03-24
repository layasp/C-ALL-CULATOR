import 'package:flutter/material.dart';
import '../logic/utility_logic.dart';

class BillSplitterPage extends StatefulWidget {
  const BillSplitterPage({super.key});

  @override
  State<BillSplitterPage> createState() => _BillSplitterPageState();
}

class _BillSplitterPageState extends State<BillSplitterPage> {
  bool _isItemized = false;
  final _totalController = TextEditingController();
  final _taxTipController = TextEditingController();
  int _peopleCount = 2;

  // For Itemized Split
  final List<TextEditingController> _itemControllers = [TextEditingController(), TextEditingController()];

  double _resultPerPerson = 0.0;

  void _calculate() {
    double total = double.tryParse(_totalController.text) ?? 0.0;
    
    setState(() {
      if (!_isItemized) {
        _resultPerPerson = UtilityLogic.calculateEqualSplit(total, _peopleCount);
      } else {
        // Simple itemized logic: Sum of all item fields
        double currentSubtotal = _itemControllers.fold(0, (sum, c) => sum + (double.tryParse(c.text) ?? 0));
        double taxTip = double.tryParse(_taxTipController.text) ?? 0.0;
        
        // This calculates the first person's share as an example
        _resultPerPerson = UtilityLogic.calculateItemizedShare(
          personSubtotal: double.tryParse(_itemControllers[0].text) ?? 0,
          totalSubtotal: currentSubtotal,
          taxAndTipAmount: taxTip,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-plit-culator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text("Equal Split"), icon: Icon(Icons.groups)),
                ButtonSegment(value: true, label: Text("Itemized"), icon: Icon(Icons.list_alt)),
              ],
              selected: {_isItemized},
              onSelectionChanged: (val) => setState(() => _isItemized = val.first),
            ),
            const SizedBox(height: 30),
            if (!_isItemized) _buildQuickSplit() else _buildItemizedSplit(),
            const SizedBox(height: 40),
            _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickSplit() {
    return Column(
      children: [
        TextField(
          controller: _totalController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Total Bill Amount", prefixText: "₹ ", border: OutlineInputBorder()),
          onChanged: (_) => _calculate(),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Number of People", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                IconButton(onPressed: () => setState(() { if(_peopleCount > 1) _peopleCount--; _calculate(); }), icon: const Icon(Icons.remove_circle_outline)),
                Text("$_peopleCount", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(onPressed: () => setState(() { _peopleCount++; _calculate(); }), icon: const Icon(Icons.add_circle_outline)),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildItemizedSplit() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _taxTipController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Total Tax + Tip", prefixText: "₹ ", border: OutlineInputBorder()),
          onChanged: (_) => _calculate(),
        ),
        const SizedBox(height: 20),
        const Text("Enter Individual Shares (Subtotals):", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
        ..._itemControllers.map((c) => Padding(
          padding: const EdgeInsets.only(top: 10),
          child: TextField(
            controller: c,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: "Person ${_itemControllers.indexOf(c) + 1}", isDense: true, border: const OutlineInputBorder()),
            onChanged: (_) => _calculate(),
          ),
        )),
        TextButton.icon(
          onPressed: () => setState(() => _itemControllers.add(TextEditingController())),
          icon: const Icon(Icons.add),
          label: const Text("Add Person"),
        )
      ],
    );
  }

  Widget _buildResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Text(_isItemized ? "Person 1's Share" : "Each Person Pays", style: const TextStyle(color: Colors.black54)),
          Text("₹ ${_resultPerPerson.toStringAsFixed(2)}", style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.teal)),
        ],
      ),
    );
  }
}