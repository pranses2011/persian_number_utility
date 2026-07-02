import 'package:test/test.dart';
import 'package:persian_number_utility/src/difference_date.dart';

void main() {
  group('DifferenceDate.getStringDate', () {
    late DateTime now;

    setUp(() {
      now = DateTime(2023, 6, 15, 12, 0, 0);
    });

    test('returns seconds-ago text for recent time', () {
      var input = now.subtract(Duration(seconds: 10));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'لحظاتی پیش');
    });

    test('returns minutes-ago text', () {
      var input = now.subtract(Duration(minutes: 5));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'دقایقی پیش');
    });

    test('returns hours-ago text', () {
      var input = now.subtract(Duration(hours: 3));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'ساعاتی پیش');
    });

    test('returns yesterday text', () {
      var input = now.subtract(Duration(hours: 30));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'دیروز');
    });

    test('returns a-few-days-ago text', () {
      var input = now.subtract(Duration(days: 3));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'چند روز پیش');
    });

    test('returns last-week text', () {
      var input = now.subtract(Duration(days: 10));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'هفته پیش');
    });

    test('returns a-few-weeks-ago text', () {
      var input = now.subtract(Duration(days: 20));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'چند هفته پیش');
    });

    test('returns last-month text', () {
      var input = now.subtract(Duration(days: 35));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'ماه پیش');
    });

    test('returns a-few-months-ago text', () {
      var input = now.subtract(Duration(days: 90));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'چند ماه پیش');
    });

    test('returns last-year text', () {
      var input = now.subtract(Duration(days: 400));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'سال پیش');
    });

    test('returns some-years-ago text', () {
      var input = now.subtract(Duration(days: 800));
      var result =
          DifferenceDate.getStringDate(input, systemDatetime: now);
      expect(result, 'چند سال پیش');
    });

    test('uses custom text parameters', () {
      var input = now.subtract(Duration(seconds: 10));
      var result = DifferenceDate.getStringDate(input,
          systemDatetime: now, aFewSecondsAgoText: 'just now');
      expect(result, 'just now');
    });

    test('uses custom yesterday text', () {
      var input = now.subtract(Duration(hours: 30));
      var result = DifferenceDate.getStringDate(input,
          systemDatetime: now, yesterdayText: 'Yesterday');
      expect(result, 'Yesterday');
    });

    test('uses custom last year text', () {
      var input = now.subtract(Duration(days: 400));
      var result = DifferenceDate.getStringDate(input,
          systemDatetime: now, lastYearText: 'پارسال');
      expect(result, 'پارسال');
    });
  });
}
