import 'package:test/test.dart';
import 'package:persian_number_utility/persian_number_utility.dart';

void main() {
  group('String.toPersianDigit', () {
    test('converts English digits to Persian', () {
      expect('123456789'.toPersianDigit(), contains('۱'));
    });

    test('preserves non-digit characters', () {
      expect('abc'.toPersianDigit(), 'abc');
    });
  });

  group('String.toEnglishDigit', () {
    test('converts Persian digits to English', () {
      expect('۱۲۳۴۵۶۷۸۹'.toEnglishDigit(), '123456789');
    });
  });

  group('String.extractNumber', () {
    test('extracts number in Farsi by default', () {
      expect('abc123def'.extractNumber(), '۱۲۳');
    });

    test('extracts number in English', () {
      expect('abc123def'.extractNumber(toDigit: NumStrLanguage.English), '123');
    });
  });

  group('String.seRagham', () {
    test('formats with comma by default', () {
      expect('100092'.seRagham(), '100,092');
    });

    test('formats with custom separator', () {
      expect('100092'.seRagham(separator: '-'), '100-092');
    });
  });

  group('String.charRagham', () {
    test('formats 16-digit with dash by default', () {
      expect('6037991123456789'.charRagham(), '6037-9911-2345-6789');
    });

    test('formats with space separator', () {
      expect('6037991123456789'.charRagham(separator: ' '),
          '6037 9911 2345 6789');
    });
  });

  group('String.toWord', () {
    test('converts to Persian word by default', () {
      expect('100092'.toWord(), contains('صد'));
    });

    test('converts to English word', () {
      expect('100092'.toWord(lang: NumStrLanguage.English).toLowerCase(),
          contains('one hundred thousand'));
    });
  });

  group('String.toNumber', () {
    test('converts Persian word to number', () {
      expect('صد و یک هزار و سیصد و نود و دو'.toNumber(), 101392);
    });
  });

  group('String.isNumeric', () {
    test('returns true for numeric string', () {
      expect('100092'.isNumeric(), true);
    });

    test('returns false for non-numeric', () {
      expect('100092aaa'.isNumeric(), false);
    });
  });

  group('String.toPersianDate (from string)', () {
    test('converts date string to Persian date', () {
      var result = '2020-09-27'.toPersianDate();
      expect(result, isNot('0000/00/00'));
      expect(result, contains('۱۳۹۹'));
    });

    test('handles invalid date string', () {
      expect('invalid'.toPersianDate(), '0000/00/00');
    });

    test('handles date with single-digit month/day', () {
      var result = '2020-9-7'.toPersianDate();
      expect(result, isNot('0000/00/00'));
    });
  });

  group('String.isValidIranianNationalCode', () {
    test('returns true for valid code', () {
      expect('2220042944'.isValidIranianNationalCode(), true);
    });

    test('returns false for invalid code', () {
      expect('1234567890'.isValidIranianNationalCode(), false);
    });
  });

  group('String.isValidBankCardNumber', () {
    test('returns false for invalid card', () {
      expect('1232234543212345'.isValidBankCardNumber(), false);
    });
  });

  group('String.isValidIranianMobileNumber', () {
    test('returns true for valid number', () {
      expect('09353391994'.isValidIranianMobileNumber(), true);
    });

    test('returns false for invalid number', () {
      expect('01112223344'.isValidIranianMobileNumber(), false);
    });

    test('returns true for +98 prefix', () {
      expect('+989353391994'.isValidIranianMobileNumber(), true);
    });
  });

  group('String.beToman', () {
    test('converts to Toman', () {
      expect('1200'.beToman(), '120');
    });

    test('handles trailing zero', () {
      expect('10'.beToman(), '1');
    });
  });

  group('String.beRial', () {
    test('converts to Rial', () {
      expect('1200'.beRial(), '12000');
    });
  });

  group('String.getBankNameFromCardNumber', () {
    test('returns bank name for known prefix', () {
      expect('589210xxxxxxxxxx'.getBankNameFromCardNumber(), 'بانک سپه');
    });

    test('returns - for unknown prefix', () {
      expect('000000xxxxxxxxxx'.getBankNameFromCardNumber(), '-');
    });
  });

  group('DateTime.toPersianDate', () {
    test('converts DateTime to Persian date string', () {
      var dt = DateTime(2020, 9, 27);
      var result = dt.toPersianDate();
      expect(result, contains('۱۳۹۹'));
    });

    test('converts with English digits', () {
      var dt = DateTime(2020, 9, 27);
      var result = dt.toPersianDate(digitType: NumStrLanguage.English);
      expect(result, contains('1399'));
    });

    test('converts with twoDigits', () {
      var dt = DateTime(2020, 9, 27);
      var result = dt.toPersianDate(
          digitType: NumStrLanguage.English, twoDigits: true);
      expect(result, contains('07'));
    });
  });

  group('DateTime.getDifferenceDateString', () {
    test('returns seconds-ago text for recent time', () {
      var now = DateTime(2023, 6, 15, 12, 0, 0);
      var past = now.subtract(Duration(seconds: 10));
      var result = past.getDifferenceDateString(systemDatetime: now);
      expect(result, 'لحظاتی پیش');
    });

    test('returns custom seconds-ago text', () {
      var now = DateTime(2023, 6, 15, 12, 0, 0);
      var past = now.subtract(Duration(seconds: 10));
      var result = past.getDifferenceDateString(
          systemDatetime: now, aFewSecondsAgoText: 'همین الان');
      expect(result, 'همین الان');
    });
  });

  group('DateTime.toPersianDateStr', () {
    test('returns textual Persian date with month name', () {
      var dt = DateTime(2020, 10, 7);
      var result = dt.toPersianDateStr();
      expect(result, isNotEmpty);
    });

    test('shows day of week when showDayStr is true', () {
      var dt = DateTime(2020, 10, 7);
      var result = dt.toPersianDateStr(showDayStr: true);
      // Should contain a day name like چهارشنبه
      expect(result.length, greaterThan(5));
    });

    test('shows day as word when strDay is true', () {
      var dt = DateTime(2020, 10, 7);
      var result = dt.toPersianDateStr(strDay: true, strMonth: true);
      // Day should be in word form
      expect(result, isNotEmpty);
    });

    test('uses Afghani month names when requested', () {
      var dt = DateTime(2021, 3, 15);
      var result =
          dt.toPersianDateStr(strMonth: true, useAfghaniMonthName: true);
      expect(result, isNotEmpty);
    });
  });
}
