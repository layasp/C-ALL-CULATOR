import 'package:flutter/material.dart';
import '../logic/conversion_logic.dart';

class CurrencyPage extends StatefulWidget {
  const CurrencyPage({super.key});
  @override
  State<CurrencyPage> createState() => _CurrencyPageState();
}

class _CurrencyPageState extends State<CurrencyPage> {
  Map<String, String> _allCurrencies = {};
  String _from = 'usd';
  String _to = 'inr';
  double _rate = 0.0;
  bool _isLoading = true;
  final _amountController = TextEditingController();
  double _result = 0.0;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  // Fetch the full list once when the page starts
  void _loadInitialData() async {
    var list = await ConversionLogic.getAllCurrencies();
    setState(() {
      _allCurrencies = list;
      _isLoading = false;
    });
    _updateRate();
  }

  void _updateRate() async {
    double r = await ConversionLogic.getRate(_from, _to);
    setState(() {
      _rate = r;
      _calculateResult();
    });
  }

  void _calculateResult() {
    double input = double.tryParse(_amountController.text) ?? 0.0;
    setState(() => _result = input * _rate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-ash-culator (Global)")),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator()) 
        : Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Amount", border: OutlineInputBorder()),
                  onChanged: (_) => _calculateResult(),
                ),
                const SizedBox(height: 20),
                _buildCurrencyRow(),
                const SizedBox(height: 40),
                Text("Result: ${_result.toStringAsFixed(2)} ${_to.toUpperCase()}", 
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
                Text("Rate: 1 ${_from.toUpperCase()} = $_rate ${_to.toUpperCase()}", 
                  style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
    );
  }

  Widget _buildCurrencyRow() {
    return Row(
      children: [
        Expanded(child: _buildDropdown(_from, (val) {
          setState(() => _from = val!);
          _updateRate();
        })),
        const Icon(Icons.swap_horiz, color: Colors.teal),
        Expanded(child: _buildDropdown(_to, (val) {
          setState(() => _to = val!);
          _updateRate();
        })),
      ],
    );
  }

  Widget _buildDropdown(String current, Function(String?) onChanged) {
    return DropdownButton<String>(
      value: current,
      isExpanded: true,
      items: _allCurrencies.entries.map((e) => DropdownMenuItem(
        value: e.key,
        child: Text("${e.key.toUpperCase()} - ${e.value}"),
      )).toList(),
      onChanged: onChanged,
    );
  }
}