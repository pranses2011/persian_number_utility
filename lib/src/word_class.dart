/// Pads [inputNumber] to 15 digits and splits into 5 three-digit groups:
/// [trillion, billions, millions, hundredThousands, thousands].
List<int> _splitNumberGroups(String inputNumber) {
  var padded = inputNumber.padLeft(15, '0');
  return [
    int.parse(padded.substring(0, 3)),
    int.parse(padded.substring(3, 6)),
    int.parse(padded.substring(6, 9)),
    int.parse(padded.substring(9, 12)),
    int.parse(padded.substring(12, 15)),
  ];
}

/// Converts a number (0–999) to words using the given word lists.
///
/// [numNames] maps 0–19 to their word forms.
/// [tensNames] maps 0–9 to tens-place words (index 0 unused).
/// [hundredsNames] maps 0–9 to hundreds-place words (index 0 unused).
String _convertLessThanOneThousand(
  int number, {
  required List<String> numNames,
  required List<String> tensNames,
  required List<String> hundredsNames,
}) {
  String soFar;
  if (number % 100 < 20) {
    soFar = numNames[number % 100];
    number = number ~/ 100;
  } else {
    soFar = numNames[number % 10];
    number = number ~/ 10;
    soFar = tensNames[number % 10] + soFar;
    number = number ~/ 10;
  }
  if (number == 0) return soFar;
  return hundredsNames[number] + soFar;
}

class EnWord {
  static const List<String> _numNames = [
    "",
    " one",
    " two",
    " three",
    " four",
    " five",
    " six",
    " seven",
    " eight",
    " nine",
    " ten",
    " eleven",
    " twelve",
    " thirteen",
    " fourteen",
    " fifteen",
    " sixteen",
    " seventeen",
    " eighteen",
    " nineteen"
  ];

  static const List<String> _tensNames = [
    "",
    " ten",
    " twenty",
    " thirty",
    " forty",
    " fifty",
    " sixty",
    " seventy",
    " eighty",
    " ninety"
  ];

  static const List<String> _hundredsNames = [
    "",
    " one hundred",
    " two hundred",
    " three hundred",
    " four hundred",
    " five hundred",
    " six hundred",
    " seven hundred",
    " eight hundred",
    " nine hundred"
  ];

  static const List<String> _groupLabels = [
    " Trillion ",
    " billion ",
    " million ",
    " thousand ",
  ];

  static String toWord(String inputNumber) {
    int number = int.parse(inputNumber);
    if (number == 0) return "zero";

    var groups = _splitNumberGroups(inputNumber);
    String result = "";

    for (var i = 0; i < 4; i++) {
      if (groups[i] == 0) continue;
      if (i == 3 && groups[i] == 1) {
        result += "one thousand ";
      } else {
        result += _convertGroup(groups[i]) + _groupLabels[i];
      }
    }

    result += _convertGroup(groups[4]);
    return result;
  }

  static String _convertGroup(int number) {
    return _convertLessThanOneThousand(
      number,
      numNames: _numNames,
      tensNames: _tensNames,
      hundredsNames: _hundredsNames,
    );
  }
}

class FaWord {
  static final List<String> tensNames = [
    "",
    " ده و",
    " بیست و",
    " سی و",
    " چهل و",
    " پنجاه و",
    " شصت و",
    " هفتاد و",
    " هشتاد و",
    " نود و"
  ];

  static final List<String> numNames = [
    "",
    " یک",
    " دو",
    " سه",
    " چهار",
    " پنج",
    " شش",
    " هفت",
    " هشت",
    " نه",
    " ده",
    " یازده",
    " دوازده",
    " سیزده",
    " چهارده",
    " پانزده",
    " شانزده",
    " هفده",
    " هجده",
    " نوزده"
  ];

  static final List<String> thousandsNames = [
    "",
    " صد و",
    " دویست و",
    " سیصد و",
    " چهارصد و",
    " پانصد و",
    " ششصد و",
    " هفتصد و",
    " هشتصد و",
    " نهصد و"
  ];

  static final Map<String, int> tensMap = {
    "": 0,
    "ده": 10,
    "بیست": 20,
    "سی": 30,
    "چهل": 40,
    "پنجاه": 50,
    "شصت": 60,
    "هفتاد": 70,
    "هشتاد": 80,
    "نود": 90,
  };

  static final Map<String, int> numsMap = {
    "": 0,
    "یک": 1,
    "دو": 2,
    "سه": 3,
    "چهار": 4,
    "پنج": 5,
    "شش": 6,
    "هفت": 7,
    "هشت": 8,
    "نه": 9,
    "ده": 10,
    "یازده": 11,
    "دوازده": 12,
    "سیزده": 13,
    "چهارده": 14,
    "پانزده": 15,
    "شانزده": 16,
    "هفده": 17,
    "هجده": 18,
    "نوزده": 19,
  };

  static final Map<String, int> thousandsMap = {
    "": 0,
    "صد": 100,
    "دویست": 200,
    "سیصد": 300,
    "چهارصد": 400,
    "پانصد": 500,
    "ششصد": 600,
    "هفتصد": 700,
    "هشتصد": 800,
    "نهصد": 900,
  };

  static final Map<String, int> millionsMap = {
    "هزار": 1000,
    "میلیون": 1000000,
    "میلیارد": 1000000000,
    "تریلیون": 1000000000000,
  };

  static int toNumber(String word) {
    List<String> words = word.split(" و");
    int finalValue = 0;
    int tempValue = 0;
    for (var word in words) {
      List<String> temps = word.split(" ");
      for (var item in temps) {
        if (numsMap.containsKey(item)) {
          tempValue += numsMap[item] ?? 0;
        } else if (tensMap.containsKey(item)) {
          tempValue += tensMap[item] ?? 0;
        } else if (thousandsMap.containsKey(item)) {
          tempValue += thousandsMap[item] ?? 0;
        } else if (millionsMap.containsKey(item)) {
          if (tempValue == 0) {
            tempValue += millionsMap[item]!;
          } else {
            tempValue *= millionsMap[item]!;
          }
          finalValue += tempValue;
          tempValue = 0;
        } else {
          throw Exception("Not correct format / Wrong language!");
        }
      }
    }
    finalValue += tempValue;
    return finalValue;
  }

  static const List<String> _groupLabels = [
    " تریلیون ",
    " میلیارد و",
    " میلیون و",
    " هزار و",
  ];

  static const List<String> _groupLabelsTrailingConnector = [
    " تریلیون و",
    " میلیارد و",
    " میلیون و",
    " هزار و",
  ];

  static String toWord(String inputNumber) {
    int number = int.parse(inputNumber);
    if (number == 0) return "صفر";

    var groups = _splitNumberGroups(inputNumber);
    String result = "";

    for (var i = 0; i < 4; i++) {
      if (groups[i] == 0) continue;
      if (i == 3 && groups[i] == 1) {
        result += "هزار و";
      } else {
        var label = (i == 0 && groups[i] == 1)
            ? _groupLabels[i]
            : _groupLabelsTrailingConnector[i];
        result += _convertGroup(groups[i]) + label;
      }
    }

    result += _convertGroup(groups[4]);

    if (result.endsWith(" و")) {
      result = result.substring(0, result.length - 2);
    }

    return result;
  }

  static String _convertGroup(int number) {
    var raw = _convertLessThanOneThousand(
      number,
      numNames: numNames,
      tensNames: tensNames,
      hundredsNames: thousandsNames,
    );
    if (raw.endsWith(" و") || raw.endsWith("و ")) {
      raw = raw.substring(0, raw.length - 2);
    }
    return raw;
  }
}
