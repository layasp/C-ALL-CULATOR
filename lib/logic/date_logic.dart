class DateLogic {
  static Map<String, int> calculateAge(DateTime birthDate) {
    DateTime now = DateTime.now();
    
    int years = now.year - birthDate.year;
    int months = now.month - birthDate.month;
    int days = now.day - birthDate.day;

    // Adjust if current month/day is before birth month/day
    if (days < 0) {
      months -= 1;
      // Get days in the previous month
      days += DateTime(now.year, now.month, 0).day;
    }

    if (months < 0) {
      years -= 1;
      months += 12;
    }

    return {
      'years': years,
      'months': months,
      'days': days,
    };
  }
}