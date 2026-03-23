import 'dart:math';

class MathLogic {
  static final Map<String, int> _romanMap = {
    'M': 1000,
    'CM': 900,
    'D': 500,
    'CD': 400,
    'C': 100,
    'XC': 90,
    'L': 50,
    'XL': 40,
    'X': 10,
    'IX': 9,
    'V': 5,
    'IV': 4,
    'I': 1,
  };

  // Convert Integer to Roman (e.g., 2024 -> MMXXIV)
  static String intToRoman(int num) {
    if (num <= 0 || num > 3999) return "Invalid Range (1-3999)";
    String result = "";
    _romanMap.forEach((key, value) {
      while (num >= value) {
        result += key;
        num -= value;
      }
    });
    return result;
  }

  // Convert Roman to Integer (e.g., IX -> 9)
  static int romanToInt(String s) {
    s = s.toUpperCase();
    int total = 0;
    int prevValue = 0;

    for (int i = s.length - 1; i >= 0; i--) {
      int currentValue = _romanMap[s[i]] ?? 0;
      if (currentValue < prevValue) {
        total -= currentValue;
      } else {
        total += currentValue;
      }
      prevValue = currentValue;
    }
    return total;
  }

  static Map<String, double> calculateSimpleInterest(
    double p,
    double r,
    double t,
  ) {
    double interest = (p * r * t) / 100;
    return {'interest': interest, 'total': p + interest};
  }

  static Map<String, double> calculateCompoundInterest(
    double p,
    double r,
    double t,
    int n,
  ) {
    // r is the decimal rate (R/100)
    double ratePerPeriod = (r / 100) / n;
    double periods = n * t;

    double totalAmount = p * pow((1 + ratePerPeriod), periods);
    return {'interest': totalAmount - p, 'total': totalAmount};
  }
  
  // 1. What is X% of Y?
  static double calculatePercentage(double percent, double total) {
    return (percent / 100) * total;
  }

  // 2. X is what % of Y?
  static double calculatePercentageRatio(double part, double total) {
    if (total == 0) return 0.0;
    return (part / total) * 100;
  }

  // 3. Percentage Increase/Decrease
  static double calculatePercentageChange(double oldVal, double newVal) {
    if (oldVal == 0) return 0.0;
    return ((newVal - oldVal) / oldVal) * 100;
  }
}
