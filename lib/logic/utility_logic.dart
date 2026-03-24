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

  static int rollDie({int sides = 6}) {
    return Random().nextInt(sides) + 1;
  }

  static const Map<String, String> _morseMap = {
    'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.',
    'G': '--.', 'H': '....', 'I': '..', 'J': '.---', 'K': '-.-', 'L': '.-..',
    'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.',
    'S': '...', 'T': '-', 'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-',
    'Y': '-.--', 'Z': '--..', '1': '.----', '2': '..---', '3': '...--',
    '4': '....-', '5': '.....', '6': '-....', '7': '--...', '8': '---..',
    '9': '----.', '0': '-----', ' ': '/', // Slash represents a word space
  };

  static String convertToMorse(String text) {
    return text
        .toUpperCase()
        .split('')
        .map((char) => _morseMap[char] ?? '')
        .join(' ');
  }

  static Map<String, double> calculateStairs({
    required double totalRise,
    required double targetRiserHeight,
    required double treadDepth,
  }) {
    // 1. Calculate number of risers (must be an integer)
    int numberOfRisers = (totalRise / targetRiserHeight).round();
    if (numberOfRisers == 0) numberOfRisers = 1;

    // 2. Actual Riser Height
    double actualRiserHeight = totalRise / numberOfRisers;

    // 3. Number of treads is always risers - 1
    int numberOfTreads = numberOfRisers - 1;

    // 4. Total Run
    double totalRun = numberOfTreads * treadDepth;

    // 5. Stringer Length (Pythagoras: sqrt(Rise^2 + Run^2))
    double stringerLength = sqrt(pow(totalRise, 2) + pow(totalRun, 2));

    // 6. Angle of Incline
    double angle = atan(totalRise / totalRun) * (180 / pi);

    return {
      'risers': numberOfRisers.toDouble(),
      'riserHeight': actualRiserHeight,
      'treads': numberOfTreads.toDouble(),
      'totalRun': totalRun,
      'stringerLength': stringerLength,
      'angle': angle,
    };
  }

  static Map<String, dynamic> calculateTiles({
    required double roomLength,
    required double roomWidth,
    required double tileLength,
    required double tileWidth,
    required double groutSize, // in mm
    required double wastePercent,
  }) {
    // 1. Convert room dimensions to mm for accuracy
    double roomArea = (roomLength * 1000) * (roomWidth * 1000);

    // 2. Tile area including grout
    double totalTileLength = (tileLength * 10) + groutSize; // cm to mm
    double totalTileWidth = (tileWidth * 10) + groutSize;
    double singleTileArea = totalTileLength * totalTileWidth;

    // 3. Base count
    int baseCount = (roomArea / singleTileArea).ceil();

    // 4. Add wastage
    int wasteCount = (baseCount * (wastePercent / 100)).ceil();
    int totalCount = baseCount + wasteCount;

    // 5. Calculate boxes (assuming standard 10 tiles per box, can be made dynamic)
    int boxes = (totalCount / 10).ceil();

    return {
      'baseCount': baseCount,
      'totalCount': totalCount,
      'wasteTiles': wasteCount,
      'boxes': boxes,
      'areaSqM': (roomLength * roomWidth),
    };
  }

  static int generateRandomInt(int min, int max) {
    if (min >= max) return min;
    return min + Random.secure().nextInt(max - min + 1);
  }

  static List<int> generateMultiple(int min, int max, int count) {
    return List.generate(count, (_) => generateRandomInt(min, max));
  }

  static Map<String, double> calculateTip({
    required double billAmount,
    required double tipPercentage,
    required int splitBy,
  }) {
    double totalTip = (billAmount * tipPercentage) / 100;
    double totalBill = billAmount + totalTip;

    return {
      'totalTip': totalTip,
      'totalBill': totalBill,
      'tipPerPerson': totalTip / (splitBy > 0 ? splitBy : 1),
      'totalPerPerson': totalBill / (splitBy > 0 ? splitBy : 1),
    };
  }

static double calculateEqualSplit(double total, int people) {
    if (people <= 0) return total;
    return total / people;
  }

  // Itemized Split: Calculates a person's share based on their items + tax/tip
  static double calculateItemizedShare({
    required double personSubtotal,
    required double totalSubtotal,
    required double taxAndTipAmount,
  }) {
    if (totalSubtotal == 0) return 0.0;
    double taxTipRatio = taxAndTipAmount / totalSubtotal;
    return personSubtotal + (personSubtotal * taxTipRatio);
  }
  
}
