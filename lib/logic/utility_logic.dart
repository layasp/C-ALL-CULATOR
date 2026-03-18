import 'dart:math';

class UtilityLogic {
  static double calculateGPA(List<double> grades, List<double> credits) {
    if (grades.isEmpty || credits.isEmpty || grades.length != credits.length) {
      return 0.0;
    }

    double totalPoints = 0;
    double totalCredits = 0;

    for (int i = 0; i < grades.length; i++) {
      totalPoints += (grades[i] * credits[i]);
      totalCredits += credits[i];
    }

    return totalCredits == 0 ? 0.0 : totalPoints / totalCredits;
  }
  static bool flipCoin() {
    return Random().nextBool();
  }
  static Map<String, String> calculateBraSize(double underbust, double bust) {
    // 1. Calculate Band Size (Standard US/UK method)
    // If even, add 4. If odd, add 5.
    int bandSize = (underbust % 2 == 0) 
        ? (underbust + 4).toInt() 
        : (underbust + 5).toInt();

    // 2. Calculate Cup Size
    double difference = bust - bandSize;
    
    String cupSize;
    if (difference < 1) {
      cupSize = "AA";
    } else {
      // Map difference to standard cup sizes
      List<String> cups = ["A", "B", "C", "D", "DD", "DDD", "G", "H", "I", "J"];
      int index = (difference.floor() - 1);
      cupSize = (index >= 0 && index < cups.length) ? cups[index] : "Unknown";
    }

    return {
      "band": bandSize.toString(),
      "cup": cupSize,
      "fullSize": "$bandSize$cupSize",
    };
  }

}