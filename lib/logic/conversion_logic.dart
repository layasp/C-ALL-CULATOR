import 'dart:convert';
import 'package:http/http.dart' as http;

class ConversionLogic {
  // Conversion factors relative to 1 Meter
  static const Map<String, double> lengthFactors = {
    'Meters': 1.0,
    'Kilometers': 0.001,
    'Centimeters': 100.0,
    'Feet': 3.28084,
    'Inches': 39.3701,
    'Miles': 0.000621371,
  };

  // Conversion factors relative to 1 Kilogram
  static const Map<String, double> weightFactors = {
    'Kilograms': 1.0,
    'Grams': 1000.0,
    'Pounds': 2.20462,
    'Ounces': 35.274,
  };

  static double convert(double value, String from, String to, String category) {
    if (category == 'Temperature') return _convertTemp(value, from, to);

    final factors = category == 'Length' ? lengthFactors : weightFactors;

    // Convert to Base (Value / FactorFrom = Base)
    double baseValue = value / factors[from]!;
    // Convert to Target (Base * FactorTo = Result)
    return baseValue * factors[to]!;
  }

  static double _convertTemp(double val, String from, String to) {
    if (from == to) return val;
    double celsius;
    // Convert to Celsius first
    if (from == 'Fahrenheit')
      celsius = (val - 32) * 5 / 9;
    else if (from == 'Kelvin')
      celsius = val - 273.15;
    else
      celsius = val;

    // Convert Celsius to Target
    if (to == 'Fahrenheit') return (celsius * 9 / 5) + 32;
    if (to == 'Kelvin') return celsius + 273.15;
    return celsius;
  }

  static Map<String, String>? _cachedCurrencies;

  // 1. Fetch only ONCE per app session
  static Future<Map<String, String>> getAllCurrencies() async {
    if (_cachedCurrencies != null) return _cachedCurrencies!;

    try {
      final url = Uri.parse('https://api.frankfurter.dev/v1/currencies');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        _cachedCurrencies = Map<String, String>.from(
          json.decode(response.body),
        );
        return _cachedCurrencies!;
      }
    } catch (e) {
      print("Error: $e");
    }
    return {"USD": "US Dollar", "INR": "Indian Rupee"};
  }

  static Future<double> getRate(String from, String to) async {
    if (from == to) return 1.0;
    try {
      // Direct API call (no CDN) for today's data
      final url = Uri.parse(
        'https://api.frankfurter.dev/v1/latest?base=$from&symbols=$to',
      );
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['rates'][to] as num).toDouble();
      }
    } catch (e) {
      print("Rate Error: $e");
    }
    return 0.0;
  }
}
