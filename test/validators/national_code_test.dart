import 'package:test/test.dart';
import 'package:persian_number_utility/src/validators/national_code.dart';

void main() {
  group('NationalCode.isValidNationalCode', () {
    test('returns false for null input', () {
      expect(NationalCode.isValidNationalCode(null), false);
    });

    test('returns false for empty string', () {
      expect(NationalCode.isValidNationalCode(''), false);
    });

    test('returns true for known valid national codes', () {
      expect(NationalCode.isValidNationalCode('2220042944'), true);
      expect(NationalCode.isValidNationalCode('0499370899'), true);
    });

    test('returns false for known invalid national codes', () {
      expect(NationalCode.isValidNationalCode('1234567890'), false);
    });

    test('all-zeros code passes algorithm (edge case)', () {
      // 0000000000 has sum=0, remainder=0, control=0 => passes
      expect(NationalCode.isValidNationalCode('0000000000'), true);
    });

    test('pads short codes with leading zeros', () {
      // A code shorter than 10 digits is padded with leading zeros
      expect(NationalCode.isValidNationalCode('499370899'), true);
    });

    test('throws for non-numeric strings (library does not guard)', () {
      // The library does int.parse on each character without guard
      expect(
          () => NationalCode.isValidNationalCode('abcdefghij'), throwsA(anything));
    });

    test('returns false for codes with wrong check digit', () {
      // Change the last digit of a valid code
      expect(NationalCode.isValidNationalCode('2220042945'), false);
    });
  });
}
