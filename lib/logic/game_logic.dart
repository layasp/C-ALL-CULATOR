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

  static Map<String, dynamic> calculateFlames(String name1, String name2) {
    String n1 = name1.toLowerCase().replaceAll(' ', '');
    String n2 = name2.toLowerCase().replaceAll(' ', '');

    List<String> list1 = n1.split('');
    List<String> list2 = n2.split('');

    // 1. Cross out common letters
    for (int i = 0; i < list1.length; i++) {
      for (int j = 0; j < list2.length; j++) {
        if (list1[i] == list2[j] && list1[i] != "") {
          list1[i] = ""; // Mark as crossed out
          list2[j] = "";
          break;
        }
      }
    }

    // 2. Count remaining letters (n)
    int count = list1.where((c) => c != "").length + list2.where((c) => c != "").length;

    // 3. FLAMES Elimination (Josephus Variation)
    List<String> flames = ["F", "L", "A", "M", "E", "S"];
    List<String> eliminationOrder = [];
    
    int index = 0;
    while (flames.length > 1) {
      index = (index + count - 1) % flames.length;
      eliminationOrder.add(flames.removeAt(index));
    }

    return {
      'count': count,
      'resultLetter': flames[0],
      'eliminated': eliminationOrder, // Which letters were crossed out and in what order
      'name1Chars': n1.split(''), // Original chars to show crossing in UI
      'name2Chars': n2.split(''),
    };
  }

  static String getFlamesMeaning(String letter) {
    switch (letter) {
      case 'F': return "Friends";
      case 'L': return "Lovers";
      case 'A': return "Affection";
      case 'M': return "Marriage";
      case 'E': return "Enemies";
      case 'S': return "Siblings";
      default: return "";
    }
  }
}