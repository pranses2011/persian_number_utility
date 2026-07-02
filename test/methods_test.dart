import 'package:test/test.dart';
import 'package:persian_number_utility/persian_number_utility.dart';

void main() {
  group('NumberUtility.isNumeric', () {
    test('returns true for integer strings', () {
      expect(NumberUtility.isNumeric('123'), true);
      expect(NumberUtility.isNumeric('0'), true);
      expect(NumberUtility.isNumeric('-42'), true);
    });

    test('returns true for decimal strings', () {
      expect(NumberUtility.isNumeric('3.14'), true);
      expect(NumberUtility.isNumeric('-0.5'), true);
    });

    test('returns false for non-numeric strings', () {
      expect(NumberUtility.isNumeric('abc'), false);
      expect(NumberUtility.isNumeric('12a'), false);
      expect(NumberUtility.isNumeric(''), false);
    });

    test('returns false for null', () {
      expect(NumberUtility.isNumeric(null), false);
    });
  });

  group('NumberUtility.changeDigit', () {
    test('converts English digits to Persian', () {
      expect(NumberUtility.changeDigit('0123456789', NumStrLanguage.Farsi),
          contains('۰'));
    });

    test('converts Persian digits to English', () {
      expect(NumberUtility.changeDigit('۰۱۲۳۴۵۶۷۸۹', NumStrLanguage.English),
          '0123456789');
    });

    test('converts Arabic digits to English', () {
      expect(NumberUtility.changeDigit('٠١٢٣٤٥٦٧٨٩', NumStrLanguage.English),
          '0123456789');
    });

    test('preserves non-digit characters', () {
      expect(NumberUtility.changeDigit('abc', NumStrLanguage.English), 'abc');
    });
  });

  group('NumberUtility.extractNumber', () {
    test('extracts digits from mixed string to Persian', () {
      expect(NumberUtility.extractNumber('abc123xyz', NumStrLanguage.Farsi),
          '۱۲۳');
    });

    test('extracts digits from mixed string to English', () {
      expect(NumberUtility.extractNumber('abc123xyz', NumStrLanguage.English),
          '123');
    });

    test('extracts Persian digits and returns English', () {
      expect(
          NumberUtility.extractNumber('ابپ۱۲۳ن', NumStrLanguage.English), '123');
    });

    test('returns empty string when no digits present', () {
      expect(NumberUtility.extractNumber('abcxyz', NumStrLanguage.English), '');
    });
  });

  group('NumberUtility.seRagham', () {
    test('separates 3-digit groups with comma', () {
      expect(NumberUtility.seRagham('1000000'), '1,000,000');
    });

    test('uses custom separator', () {
      expect(NumberUtility.seRagham('1000000', separator: '.'), '1.000.000');
    });

    test('handles small numbers without separator', () {
      expect(NumberUtility.seRagham('100'), '100');
    });

    test('handles exact 3-digit number', () {
      expect(NumberUtility.seRagham('999'), '999');
    });

    test('handles 4-digit number', () {
      expect(NumberUtility.seRagham('1234'), '1,234');
    });

    test('handles number with decimal part', () {
      expect(NumberUtility.seRagham('1234567.89'), '1,234,567.89');
    });

    test('strips existing separator before reformatting', () {
      expect(NumberUtility.seRagham('1,000,000'), '1,000,000');
    });
  });

  group('NumberUtility.charRagham', () {
    test('separates 16-digit number into 4-digit groups', () {
      expect(NumberUtility.charRagham('6037991123456789'),
          '6037-9911-2345-6789');
    });

    test('uses custom separator', () {
      expect(NumberUtility.charRagham('6037991123456789', separator: ' '),
          '6037 9911 2345 6789');
    });

    test('handles number not divisible by 4', () {
      expect(NumberUtility.charRagham('12345'), '1-2345');
    });

    test('strips existing separator before reformatting', () {
      expect(NumberUtility.charRagham('6037-9911-2345-6789'),
          '6037-9911-2345-6789');
    });
  });

  group('NumberUtility.toWord', () {
    test('converts zero in Persian', () {
      expect(NumberUtility.toWord('0', NumStrLanguage.Farsi), 'صفر');
    });

    test('converts zero in English', () {
      expect(NumberUtility.toWord('0', NumStrLanguage.English), 'zero');
    });

    test('converts small number in Persian', () {
      var result = NumberUtility.toWord('5', NumStrLanguage.Farsi);
      expect(result, contains('پنج'));
    });

    test('converts number with thousands in Persian', () {
      var result = NumberUtility.toWord('1000', NumStrLanguage.Farsi);
      expect(result, contains('هزار'));
    });

    test('converts 100092 in Persian', () {
      var result = NumberUtility.toWord('100092', NumStrLanguage.Farsi);
      expect(result, contains('صد'));
      expect(result, contains('هزار'));
      expect(result, contains('نود'));
      expect(result, contains('دو'));
    });

    test('converts 100092 in English', () {
      var result = NumberUtility.toWord('100092', NumStrLanguage.English);
      expect(result.toLowerCase(), contains('one hundred thousand'));
      expect(result.toLowerCase(), contains('ninety'));
      expect(result.toLowerCase(), contains('two'));
    });

    test('returns empty string for non-numeric input', () {
      expect(NumberUtility.toWord('abc', NumStrLanguage.Farsi), '');
    });
  });

  group('NumberUtility.toNumber', () {
    test('converts simple Persian word to number', () {
      expect(NumberUtility.toNumber('پنج'), 5);
    });

    test('converts compound Persian word to number', () {
      expect(NumberUtility.toNumber('صد و یک هزار و سیصد و نود و دو'), 101392);
    });

    test('converts هزار to 1000', () {
      expect(NumberUtility.toNumber('هزار'), 1000);
    });
  });

  group('NumberUtility.getPersianMonthLetter', () {
    test('returns correct Persian month names', () {
      expect(NumberUtility.getPersianMonthLetter('1'), 'فروردین');
      expect(NumberUtility.getPersianMonthLetter('7'), 'مهر');
      expect(NumberUtility.getPersianMonthLetter('12'), 'اسفند');
    });

    test('returns Afghani month names when requested', () {
      expect(
          NumberUtility.getPersianMonthLetter('1', useAfghaniMonthName: true),
          'حمل');
      expect(
          NumberUtility.getPersianMonthLetter('12', useAfghaniMonthName: true),
          'حوت');
    });

    test('handles leading zero in month number', () {
      expect(NumberUtility.getPersianMonthLetter('01'), 'فروردین');
      expect(NumberUtility.getPersianMonthLetter('07'), 'مهر');
    });

    test('handles Persian digit input', () {
      expect(NumberUtility.getPersianMonthLetter('۱'), 'فروردین');
    });

    test('returns empty for invalid month', () {
      expect(NumberUtility.getPersianMonthLetter('13'), '');
    });
  });

  group('NumberUtility.getPersianDayLetter', () {
    test('returns correct day names', () {
      expect(NumberUtility.getPersianDayLetter('1'), 'دوشنبه');
      expect(NumberUtility.getPersianDayLetter('5'), 'جمعه');
      expect(NumberUtility.getPersianDayLetter('6'), 'شنبه');
      expect(NumberUtility.getPersianDayLetter('7'), 'یکشنبه');
    });

    test('handles leading zero', () {
      expect(NumberUtility.getPersianDayLetter('01'), 'دوشنبه');
    });

    test('returns empty for invalid day', () {
      expect(NumberUtility.getPersianDayLetter('8'), '');
    });
  });

  group('NumberUtility.getBankNameFromCardNumber', () {
    test('returns bank name for valid card prefixes', () {
      expect(NumberUtility.getBankNameFromCardNumber('589210xxxxxxxxxx'),
          'بانک سپه');
      expect(NumberUtility.getBankNameFromCardNumber('603799xxxxxxxxxx'),
          'بانک ملی ایران');
      expect(NumberUtility.getBankNameFromCardNumber('636214xxxxxxxxxx'),
          'بانک آینده');
    });

    test('returns - for unknown prefix', () {
      expect(NumberUtility.getBankNameFromCardNumber('000000xxxxxxxxxx'), '-');
    });

    test('returns - for too-short input', () {
      expect(NumberUtility.getBankNameFromCardNumber('12345'), '-');
    });

    test('returns bank name for exactly 6 digits', () {
      expect(NumberUtility.getBankNameFromCardNumber('603799'), 'بانک ملی ایران');
    });
  });
}
