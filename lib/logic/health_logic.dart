import 'package:flutter/material.dart';
import 'dart:math';

class HealthLogic {
  static double calculateBMI(double weightKg, double heightCm) {
    if (heightCm <= 0) return 0.0;
    double heightMeters = heightCm / 100;
    return weightKg / (heightMeters * heightMeters);
  }

  static String getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  static Color getBMIColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.orange;
    return Colors.red;
  }

  static double calculateBodyFat({
    required bool isMale,
    required double height,
    required double neck,
    required double waist,
    double hip = 0,
  }) {
    if (isMale) {
      return 495 / (1.0324 - 0.19077 * _log10(waist - neck) + 0.15456 * _log10(height)) - 450;
    } else {
      return 495 / (1.29579 - 0.35004 * _log10(waist + hip - neck) + 0.22100 * _log10(height)) - 450;
    }
  }

  static double _log10(num x) => log(x) / ln10;

  static String getCategory(double fat, bool isMale) {
    if (isMale) {
      if (fat < 6) return "Essential Fat";
      if (fat < 14) return "Athlete";
      if (fat < 18) return "Fitness";
      if (fat < 25) return "Average";
      return "Obese";
    } else {
      if (fat < 14) return "Essential Fat";
      if (fat < 21) return "Athlete";
      if (fat < 25) return "Fitness";
      if (fat < 32) return "Average";
      return "Obese";
    }
  }

  static Map<String, double> calculateHealthyWeightRange(double heightCm) {
    double heightMeters = heightCm / 100;
    double heightSq = heightMeters * heightMeters;

    return {
      'min': 18.5 * heightSq,
      'max': 24.9 * heightSq,
      'ideal': 21.7 * heightSq, // Midpoint of the healthy range
    };
  }
}

class BabySize {
  final String fruit;
  final String length;
  final String weight;
  final String icon; // We can use Emojis for now or asset paths later

  BabySize({required this.fruit, required this.length, required this.weight, required this.icon});
}

class PregnancyLogic {
  // Standard pregnancy is 280 days from Last Menstrual Period (LMP)
  // or roughly 266 days from conception.
  static DateTime getConceptionDate(DateTime dueDate) {
    return dueDate.subtract(const Duration(days: 280));
  }

  static List<PregnancyMilestone> getTimeline(DateTime dueDate) {
    DateTime start = getConceptionDate(dueDate);
    
    return [
      PregnancyMilestone(week: 4, label: "Implantation", date: start.add(const Duration(days: 28))),
      PregnancyMilestone(week: 8, label: "Heartbeat detectable", date: start.add(const Duration(days: 56))),
      PregnancyMilestone(week: 12, label: "End of 1st Trimester", date: start.add(const Duration(days: 84))),
      PregnancyMilestone(week: 20, label: "Halfway Point", date: start.add(const Duration(days: 140))),
      PregnancyMilestone(week: 24, label: "Viability Threshold", date: start.add(const Duration(days: 168))),
      PregnancyMilestone(week: 28, label: "Start of 3rd Trimester", date: start.add(const Duration(days: 196))),
      PregnancyMilestone(week: 37, label: "Full Term", date: start.add(const Duration(days: 259))),
      PregnancyMilestone(week: 40, label: "Due Date", date: dueDate),
    ];
  }

  static int getCurrentWeek(DateTime dueDate) {
    DateTime start = getConceptionDate(dueDate);
    int daysPassed = DateTime.now().difference(start).inDays;
    return (daysPassed / 7).floor();
  }

  static BabySize getBabySize(int week) {
    // A simplified map of milestones
    final Map<int, BabySize> sizes = {
      4: BabySize(fruit: "Poppy Seed", length: "2 mm", weight: "< 1 g", icon: "🌱"),
      8: BabySize(fruit: "Raspberry", length: "1.6 cm", weight: "1 g", icon: "🍓"),
      12: BabySize(fruit: "Lime", length: "5.4 cm", weight: "14 g", icon: "🍋"),
      16: BabySize(fruit: "Avocado", length: "11.6 cm", weight: "100 g", icon: "🥑"),
      20: BabySize(fruit: "Banana", length: "25.6 cm", weight: "300 g", icon: "🍌"),
      24: BabySize(fruit: "Ear of Corn", length: "30 cm", weight: "600 g", icon: "🌽"),
      28: BabySize(fruit: "Eggplant", length: "37.6 cm", weight: "1 kg", icon: "🍆"),
      32: BabySize(fruit: "Squash", length: "42.4 cm", weight: "1.7 kg", icon: "🎃"),
      36: BabySize(fruit: "Papaya", length: "47.4 cm", weight: "2.6 kg", icon: "🍈"),
      40: BabySize(fruit: "Watermelon", length: "51.2 cm", weight: "3.5 kg", icon: "🍉"),
    };

    // Logic to find the closest milestone if the exact week isn't in the map
    int closestWeek = sizes.keys.firstWhere((k) => k >= week, orElse: () => 40);
    return sizes[closestWeek]!;
  }
}

class PregnancyMilestone {
  final int week;
  final String label;
  final DateTime date;
  PregnancyMilestone({required this.week, required this.label, required this.date});
}