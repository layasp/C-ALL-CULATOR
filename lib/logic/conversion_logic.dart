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
    if (from == 'Fahrenheit') celsius = (val - 32) * 5 / 9;
    else if (from == 'Kelvin') celsius = val - 273.15;
    else celsius = val;

    // Convert Celsius to Target
    if (to == 'Fahrenheit') return (celsius * 9 / 5) + 32;
    if (to == 'Kelvin') return celsius + 273.15;
    return celsius;
  }

  static Future<Map<String, String>> getAllCurrencies() async {
    try {
      final url = Uri.parse('https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies.json');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        // Returns a Map like {"usd": "United States Dollar", "inr": "Indian Rupee", ...}
        return Map<String, String>.from(json.decode(response.body));
      }
    } catch (e) {
      print("Error fetching currency list: $e");
    }
    return {"usd": "US Dollar", "eur": "Euro"}; // Fallback
  }

  // 2. Fetch the specific rate between two currencies
  static Future<double> getRate(String from, String to) async {
    try {
      // API format: .../currencies/{from}.json
      final url = Uri.parse('https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies/${from.toLowerCase()}.json');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data[from.toLowerCase()][to.toLowerCase()].toDouble();
      }
    } catch (e) {
      print("Error fetching rate: $e");
    }
    return 0.0;
  }
}
