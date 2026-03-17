import 'dart:math';

class PasswordLogic {
  static String generatePassword({
    required int length,
    required bool useUppercase,
    required bool useNumbers,
    required bool useSpecial,
  }) {
    const String lowercase = "abcdefghijklmnopqrstuvwxyz";
    const String uppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    const String numbers = "0123456789";
    const String special = "!@#\$%^&*()_+=-[]{}|;:,.<>?";

    String allowedChars = lowercase;
    if (useUppercase) allowedChars += uppercase;
    if (useNumbers) allowedChars += numbers;
    if (useSpecial) allowedChars += special;

    return List.generate(length, (index) {
      final randomIndex = Random().nextInt(allowedChars.length);
      return allowedChars[randomIndex];
    }).join();
  }
}