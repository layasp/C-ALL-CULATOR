import 'package:flutter/material.dart';
import 'dart:async';
import 'package:dropdown_search/dropdown_search.dart';
import '../logic/conversion_logic.dart';

class CurrencyPage extends StatefulWidget {
  const CurrencyPage({super.key});

  @override
  State<CurrencyPage> createState() => _CurrencyPageState();
}

class _CurrencyPageState extends State<CurrencyPage> {
  Map<String, String> _allCurrencies = {};
  String _from = 'USD';
  String _to = 'INR';
  double _rate = 0.0;
  double _result = 0.0;

  bool _isLoadingList = true; // For the initial page load
  bool _isFetchingRate = false; // For the "hanging" UI fix

  final _amountController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _amountController.dispose();
    super.dispose();
  }

  void _loadInitialData() async {
    var list = await ConversionLogic.getAllCurrencies();
    if (mounted) {
      setState(() {
        _allCurrencies = list;
        _isLoadingList = false;
      });
      _updateRate();
    }
  }

  void _updateRate() async {
    setState(() => _isFetchingRate = true);
    double r = await ConversionLogic.getRate(_from, _to);
    if (mounted) {
      setState(() {
        _rate = r;
        _isFetchingRate = false;
        _calculateResult();
      });
    }
  }

  void _onAmountChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _calculateResult();
    });
  }

  void _calculateResult() {
    double input = double.tryParse(_amountController.text) ?? 0.0;
    setState(() => _result = input * _rate);
  }

  void _swapCurrencies() {
    setState(() {
      String temp = _from;
      _from = _to;
      _to = temp;
    });
    _updateRate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-ash-culator")),
      body: _isLoadingList
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: "Enter Amount",
                      prefixIcon: Icon(Icons.payments_outlined),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: _onAmountChanged,
                  ),
                  const SizedBox(height: 25),
                  _buildCurrencyRow(),
                  const SizedBox(height: 50),

                  // Result Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.teal.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        if (_isFetchingRate)
                          const CircularProgressIndicator(strokeWidth: 2)
                        else ...[
                          Text(
                            "${_result.toStringAsFixed(2)} ${_to.toUpperCase()}",
                            style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "1 ${_from.toUpperCase()} = ${_rate.toStringAsFixed(4)} ${_to.toUpperCase()}",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    "Made with ❤️ by Srilaya",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCurrencyRow() {
    return Row(
      children: [
        Expanded(
          child: _buildDropdown(_from, (val) {
            setState(() => _from = val!);
            _updateRate();
          }),
        ),
        IconButton(
          onPressed: _swapCurrencies,
          icon: const Icon(Icons.swap_horiz, color: Colors.teal, size: 32),
        ),
        Expanded(
          child: _buildDropdown(_to, (val) {
            setState(() => _to = val!);
            _updateRate();
          }),
        ),
      ],
    );
  }

  Widget _buildDropdown(String selected, Function(String?) onChanged) {
    return DropdownSearch<String>(
      items: (filter, infiniteScrollProps) {
        var keys = _allCurrencies.keys.toList();
        if (filter.isEmpty) return keys;

        return keys
            .where(
              (k) =>
                  k.toLowerCase().contains(filter.toLowerCase()) ||
                  (_allCurrencies[k]?.toLowerCase().contains(
                        filter.toLowerCase(),
                      ) ??
                      false),
            )
            .toList();
      },
      selectedItem: selected,
      onChanged: onChanged,
      popupProps: PopupProps.menu(
        showSearchBox: true,
        searchFieldProps: const TextFieldProps(
          decoration: InputDecoration(
            hintText: "Search (e.g. INR)",
            prefixIcon: Icon(Icons.search),
          ),
        ),
        itemBuilder: (context, item, isSelected, isHighlighted) {
          return ListTile(
            title: Text("${item.toUpperCase()} - ${_allCurrencies[item]}"),
            selected: isSelected,
          );
        },
      ),
      dropdownBuilder: (context, selectedItem) {
        return Text(
          selectedItem?.toUpperCase() ?? "",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        );
      },
    );
  }
}
