import 'package:test/test.dart';
import 'package:persian_number_utility/src/date_class.dart';

void main() {
  late PersianDate persianDate;

  setUp(() {
    persianDate = PersianDate();
  });

  group('PersianDate.toJalali', () {
    test('converts known Gregorian date to Jalali', () {
      // 2020-09-27 => 1399/7/6
      var result = persianDate.toJalali(2020, 9, 27);
      expect(result, '1399/7/6');
    });

    test('converts with twoDigits option', () {
      var result = persianDate.toJalali(2020, 9, 27, twoDigits: true);
      expect(result, '1399/07/06');
    });

    test('converts January 1 2000', () {
      var result = persianDate.toJalali(2000, 1, 1);
      expect(result, contains('1378'));
    });

    test('converts March 20 (Nowruz approx)', () {
      // March 20, 2021 => ~1400/1/1
      var result = persianDate.toJalali(2021, 3, 21);
      expect(result, '1400/1/1');
    });

    test('converts date before 1600 CE', () {
      // Test the branch y <= 1600
      var result = persianDate.toJalali(1500, 6, 15);
      expect(result, isNotEmpty);
    });

    test('handles leap year boundary', () {
      var result = persianDate.toJalali(2020, 2, 29);
      expect(result, isNotEmpty);
    });

    test('handles end of year', () {
      var result = persianDate.toJalali(2021, 3, 20);
      expect(result, contains('1399'));
    });
  });

  group('PersianDate.jalaliToGregorian', () {
    test('converts known Jalali date to Gregorian', () {
      // 1399/7/6 => 2020/9/27
      var result = persianDate.jalaliToGregorian(1399, 7, 6);
      expect(result, contains('2020'));
      expect(result, contains('9'));
      expect(result, contains('27'));
    });

    test('converts Nowruz date', () {
      // 1400/1/1 => 2021/3/21 approximately
      var result = persianDate.jalaliToGregorian(1400, 1, 1);
      expect(result, contains('2021'));
    });

    test('uses custom separator', () {
      var result = persianDate.jalaliToGregorian(1399, 7, 6, '-');
      expect(result, contains('-'));
    });

    test('converts date before Jalali 979', () {
      // Test the branch y <= 979
      var result = persianDate.jalaliToGregorian(500, 1, 1);
      expect(result, isNotEmpty);
    });
  });
}
