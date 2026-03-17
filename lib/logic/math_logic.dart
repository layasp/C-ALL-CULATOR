class MathLogic {
  static final Map<String, int> _romanMap = {
    'M': 1000, 'CM': 900, 'D': 500, 'CD': 400,
    'C': 100, 'XC': 90, 'L': 50, 'XL': 40,
    'X': 10, 'IX': 9, 'V': 5, 'IV': 4, 'I': 1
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
}