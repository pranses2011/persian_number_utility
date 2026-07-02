// Copyright (c) 2020, Mehdi Nemati.
library persian_number_utility;

import 'word_class.dart';
import 'enums.dart';

class NumberUtility {
  ///convert number to string , like: 1000 to 'one thousand' or 'هزار'
  static String toWord(String number, NumStrLanguage lang) {
    String _words = "";
    String _result = "";
    number = changeDigit(number, NumStrLanguage.English);
    number = extractNumber(number, NumStrLanguage.English);
    if (!isNumeric(number)) {
      return "";
    }
    if (number == "") {
      return '';
    }
    switch (lang) {
      case NumStrLanguage.English:
        _words = EnWord.toWord(number);
        break;
      case NumStrLanguage.Farsi:
        _words = FaWord.toWord(number);
        break;
    }
    _result = _words.replaceAll("^\\s+", "").replaceAll("\\b\\s{2,}\\b", " ");
    return _result.trim();
  }

  /// Converts a string like 'هزار' to 1000
  static int toNumber(String number) {
    return FaWord.toNumber(number);
  }

  ///string is numeric or not
  static bool isNumeric(String? s) {
    if (s == null) {
      return false;
    }
    return double.tryParse(s) != null;
  }

  ///convert 123456789 to 123,456,789
  static String seRagham(String number, {String separator = ","}) {
    return _groupDigits(number, groupSize: 3, separator: separator);
  }

  ///convert 123456789 to ۱۲۳۴۵۶۷۸۹  Or  ۱۲۳۴۵۶۷۸۹ to 123456789
  static String changeDigit(String number, NumStrLanguage toDigit) {
    var persianNumbers = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
    var arabicNumbers = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var enNumbers = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "."];

    if (toDigit == NumStrLanguage.English) {
      for (var i = 0; i < 10; i++) {
        number = number
            .replaceAll(RegExp(persianNumbers[i]), enNumbers[i])
            .replaceAll(RegExp(arabicNumbers[i]), enNumbers[i]);
      }
    } else {
      for (var i = 0; i < 10; i++) {
        number = number
            .replaceAll(RegExp(enNumbers[i]), persianNumbers[i])
            .replaceAll(RegExp(enNumbers[i]), arabicNumbers[i]);
      }
    }
    return number;
  }

  ///extract number from string; abc123456789xyz to ۱۲۳۴۵۶۷۸۹  Or  ابپ۱۲۳۴۵۶۷۸۹ن to 123456789
  static String extractNumber(String inputString, NumStrLanguage toDigit) {
    String number = "";
    inputString = changeDigit(inputString, NumStrLanguage.English);
    number = inputString.replaceAll(RegExp(r'[^0-9]'), ''); // '23'
    return changeDigit(number, toDigit);
  }

  static const List<String> _persianMonthNames = [
    "فروردین", "اردیبهشت", "خرداد", "تیر", "مرداد", "شهریور",
    "مهر", "ابان", "اذر", "دی", "بهمن", "اسفند",
  ];

  static const List<String> _afghaniMonthNames = [
    "حمل", "ثور", "جوزا", "سرطان", "اسد", "سنبله",
    "میزان", "عقرب", "قوس", "جدی", "دلو", "حوت",
  ];

  static const List<String> _persianDayNames = [
    "دوشنبه", "سه شنبه", "چهارشنبه", "پنج شنبه", "جمعه", "شنبه", "یکشنبه",
  ];

  /// بدست اوردن نام ماه شمسی
  static String getPersianMonthLetter(
    String monthNumber, {
    bool useAfghaniMonthName = false,
  }) {
    var index = _parseIndex(monthNumber);
    if (index < 1 || index > 12) return "";
    return useAfghaniMonthName
        ? _afghaniMonthNames[index - 1]
        : _persianMonthNames[index - 1];
  }

  /// بدست اوردن نام روز
  static String getPersianDayLetter(String dayNumber) {
    var index = _parseIndex(dayNumber);
    if (index < 1 || index > 7) return "";
    return _persianDayNames[index - 1];
  }

  /// Parses a digit string (Persian or English) into a 1-based int index.
  static int _parseIndex(String input) {
    input = changeDigit(input, NumStrLanguage.English);
    if (input.startsWith('0')) input = input.replaceAll("0", "");
    return int.tryParse(input) ?? 0;
  }

  static String getBankNameFromCardNumber(String cartNumber) {
    if (cartNumber.length < 6) {
      return '-';
    }
    cartNumber = cartNumber.substring(0, 6);

    switch (cartNumber) {
      case '636214':
        return 'بانک آینده';

      case '627381':
        return 'بانک انصار';

      case '505785':
        return 'بانک ایران زمین';

      case '622106':
      case '627884':
      case '639194':
        return 'بانک پارسیان';

      case '502229':
      case '639347':
        return 'بانک پاسارگاد';

      case '627760':
        return 'پست بانک ایران';

      case '585983':
      case '627353':
        return 'بانک تجارت';

      case '502908':
        return 'بانک توسعه تعاون';

      case '504172':
        return 'بانک رسالت';

      case '207177':
      case '627648':
        return 'بانک توسعه صادرات';

      case '636949':
        return 'بانک حکمت ایرانیان';

      case '585947':
        return 'بانک خاورمیانه';

      case '627412':
        return 'بانک اقتصاد نوین';

      case '502938':
        return 'بانک دی';

      case '589463':
        return 'بانک رفاه کارگران';

      case '621986':
        return 'بانک سامان';

      case '589210':
        return 'بانک سپه';

      case '639607':
        return 'بانک سرمایه';

      case '639346':
        return 'بانک سینا';

      case '504706':
      case '502806':
        return 'بانک شهر';

      case '603769':
        return 'بانک صادرات ایران';

      case '627961':
        return 'بانک صنعت و معدن';

      case '639599':
        return 'بانک قوامین';

      case '627488':
      case '502910':
        return 'بانک کارآفرین';

      case '639217':
      case '603770':
        return 'بانک کشاورزی';

      case '505416':
        return 'بانک گردشگری';

      case '636795':
        return 'بانک مرکزی';

      case '628023':
        return 'بانک مسکن';

      case '991975':
      case '610433':
        return 'بانک ملت';

      case '603799':
        return 'بانک ملی ایران';

      case '606373':
        return 'بانک قرض الحسنه مهر ایران';

      case '505801':
        return 'موسسه کوثر';

      case '606256':
        return 'موسسه اعتباری ملل';

      case '628157':
        return 'موسسه اعتباری توسعه';

      case '639370':
        return 'بانک مهر اقتصاد';

      default:
        return '-';
    }
  }

  /// جداسازی چهار رقم اعداد (استفاده معمول برای خوانا کردن شماره کارت)
  static String charRagham(String inputNumber, {String separator = "-"}) {
    return _groupDigits(inputNumber, groupSize: 4, separator: separator);
  }

  /// Groups digits from right to left with the given [groupSize] and [separator].
  static String _groupDigits(String input,
      {required int groupSize, required String separator}) {
    String result = "";
    var parts = input.split('.');
    input = parts[0].replaceAll(separator, '');
    for (var i = input.length; i > 0;) {
      if (i > groupSize) {
        result = separator + input.substring(i - groupSize, i) + result;
      } else {
        result = input.substring(0, i) + result;
      }
      i = i - groupSize;
    }
    if (parts.length > 1) {
      result += '.' + parts[1];
    }
    return result;
  }
}
