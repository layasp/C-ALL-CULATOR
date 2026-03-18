class GameLogic {
  static int calculateLove(String name1, String name2) {
    if (name1.isEmpty || name2.isEmpty) return 0;

    // Combine and clean names
    String combined = (name1 + name2).toLowerCase().replaceAll(' ', '');
    
    int sum = 0;
    for (int i = 0; i < combined.length; i++) {
      sum += combined.codeUnitAt(i);
    }

    // A little "random" spice based on name lengths
    int result = (sum * (name1.length + name2.length)) % 101;
    
    return result;
  }
}