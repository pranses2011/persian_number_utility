import 'package:test/test.dart';
import 'package:persian_number_utility/src/word_class.dart';

void main() {
  group('EnWord.toWord', () {
    test('converts 0 to zero', () {
      expect(EnWord.toWord('0'), 'zero');
    });

    test('converts single digits', () {
      expect(EnWord.toWord('1').trim(), 'one');
      expect(EnWord.toWord('9').trim(), 'nine');
    });

    test('converts teens', () {
      expect(EnWord.toWord('11').trim(), 'eleven');
      expect(EnWord.toWord('19').trim(), 'nineteen');
    });

    test('converts tens', () {
      expect(EnWord.toWord('20').trim(), 'twenty');
      expect(EnWord.toWord('50').trim(), 'fifty');
    });

    test('converts hundreds', () {
      expect(EnWord.toWord('100').trim(), contains('one hundred'));
      expect(EnWord.toWord('999').trim(), contains('nine hundred'));
    });

    test('converts thousands', () {
      expect(EnWord.toWord('1000').trim(), contains('one thousand'));
      expect(EnWord.toWord('5000').trim(), contains('five thousand'));
    });

    test('converts millions', () {
      expect(EnWord.toWord('1000000').trim(), contains('million'));
    });

    test('converts billions', () {
      expect(EnWord.toWord('1000000000').trim(), contains('billion'));
    });
  });

  group('FaWord.toWord', () {
    test('converts 0 to صفر', () {
      expect(FaWord.toWord('0'), 'صفر');
    });

    test('converts single digits', () {
      expect(FaWord.toWord('1').trim(), contains('یک'));
      expect(FaWord.toWord('9').trim(), contains('نه'));
    });

    test('converts teens', () {
      expect(FaWord.toWord('11').trim(), contains('یازده'));
      expect(FaWord.toWord('19').trim(), contains('نوزده'));
    });

    test('converts tens', () {
      expect(FaWord.toWord('20').trim(), contains('بیست'));
      expect(FaWord.toWord('30').trim(), contains('سی'));
    });

    test('converts hundreds', () {
      expect(FaWord.toWord('100').trim(), contains('صد'));
      expect(FaWord.toWord('300').trim(), contains('سیصد'));
    });

    test('converts thousands', () {
      expect(FaWord.toWord('1000').trim(), contains('هزار'));
      expect(FaWord.toWord('2000').trim(), contains('هزار'));
    });

    test('converts millions', () {
      expect(FaWord.toWord('1000000').trim(), contains('میلیون'));
    });

    test('converts billions', () {
      expect(FaWord.toWord('1000000000').trim(), contains('میلیارد'));
    });

    test('converts compound number', () {
      var result = FaWord.toWord('101392').trim();
      expect(result, contains('صد'));
      expect(result, contains('هزار'));
    });
  });

  group('FaWord.toNumber', () {
    test('converts simple words', () {
      expect(FaWord.toNumber('یک'), 1);
      expect(FaWord.toNumber('ده'), 10);
      expect(FaWord.toNumber('صد'), 100);
    });

    test('converts compound words', () {
      expect(FaWord.toNumber('صد و یک هزار و سیصد و نود و دو'), 101392);
    });

    test('converts هزار alone to 1000', () {
      expect(FaWord.toNumber('هزار'), 1000);
    });

    test('converts میلیون alone', () {
      expect(FaWord.toNumber('میلیون'), 1000000);
    });

    test('converts بیست و یک to 21', () {
      expect(FaWord.toNumber('بیست و یک'), 21);
    });

    test('throws for invalid input', () {
      expect(() => FaWord.toNumber('hello'), throwsException);
    });
  });
}
