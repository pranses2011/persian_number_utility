import '../extensions.dart';

class BankValidator {
  static bool verifyCardNumber(String inputString) {
    if (inputString.isEmpty) {
      throw ArgumentError('Card number must not be empty');
    }
    if (!inputString.isNumeric()) {
      return false;
    }

    var length = inputString.length;
    if (length < 16) {
      return false;
    }

    var middleSection = int.tryParse(inputString.substring(1, 11));
    var endSection = int.tryParse(inputString.substring(10, 16));
    if (middleSection == null || endSection == null) {
      return false;
    }
    if (middleSection == 0 || endSection == 0) {
      return false;
    }

    int sumOfItems = 0;
    for (int i = 0; i < 16; i++) {
      int even = i % 2 == 0 ? 2 : 1;
      int tempDigit = int.parse(inputString.substring(i, i + 1)) * even;
      sumOfItems += tempDigit > 9 ? tempDigit - 9 : tempDigit;
    }
    return sumOfItems % 10 == 0;
  }
}
