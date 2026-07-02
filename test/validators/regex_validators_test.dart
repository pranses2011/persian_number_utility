import 'package:test/test.dart';
import 'package:persian_number_utility/src/validators/regex_validators.dart';

void main() {
  group('RegexValidators.isValidIranianMobileNumber', () {
    test('returns false for null input', () {
      expect(RegexValidators.isValidIranianMobileNumber(null), false);
    });

    test('returns false for empty string', () {
      expect(RegexValidators.isValidIranianMobileNumber(''), false);
    });

    test('returns true for valid number with 0 prefix', () {
      expect(RegexValidators.isValidIranianMobileNumber('09353391994'), true);
    });

    test('returns true for valid number with +98 prefix', () {
      expect(RegexValidators.isValidIranianMobileNumber('+989353391994'), true);
    });

    test('returns true for valid number with 0098 prefix', () {
      expect(
          RegexValidators.isValidIranianMobileNumber('00989353391994'), true);
    });

    test('returns true for valid number with 98 prefix', () {
      expect(RegexValidators.isValidIranianMobileNumber('989353391994'), true);
    });

    test('returns false for invalid mobile number', () {
      expect(RegexValidators.isValidIranianMobileNumber('01112223344'), false);
    });

    test('returns false for landline number', () {
      expect(RegexValidators.isValidIranianMobileNumber('02112345678'), false);
    });

    test('returns false for too-short number', () {
      expect(RegexValidators.isValidIranianMobileNumber('0935339'), false);
    });

    test('returns false for too-long number', () {
      expect(
          RegexValidators.isValidIranianMobileNumber('093533919940'), false);
    });

    test('returns false for non-numeric input', () {
      expect(RegexValidators.isValidIranianMobileNumber('abcdefghijk'), false);
    });
  });
}
