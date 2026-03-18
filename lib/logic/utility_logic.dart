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
}