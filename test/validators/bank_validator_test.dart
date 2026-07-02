import 'package:test/test.dart';
import 'package:persian_number_utility/src/validators/bank_validator.dart';

void main() {
  group('BankValidator.verifyCardNumber', () {
    test('returns false for non-numeric input', () {
      expect(BankValidator.verifyCardNumber('abcdefghijklmnop'), false);
    });

    test('returns false for card numbers shorter than 16 digits', () {
      expect(BankValidator.verifyCardNumber('123456789012345'), false);
    });

    test('returns false for card number with zeros in middle section', () {
      // substring(1,11) == 0
      expect(BankValidator.verifyCardNumber('1000000000012345'), false);
    });

    test('returns false for card number with zeros in last section', () {
      // substring(10,16) == 0
      expect(BankValidator.verifyCardNumber('1232234543000000'), false);
    });

    test('returns false for invalid card number per Luhn-like check', () {
      expect(BankValidator.verifyCardNumber('1232234543212345'), false);
    });

    test('returns true for a valid card number (Luhn check passes)', () {
      // Known valid test card: 6037997599430734
      expect(BankValidator.verifyCardNumber('6037997599430734'), true);
    });

    test('returns false for mixed alpha-numeric 16-char string', () {
      expect(BankValidator.verifyCardNumber('603799759943073a'), false);
    });
  });
}
