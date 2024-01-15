import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class EnglishNumbersInputFormatter extends TextInputFormatter {
  const EnglishNumbersInputFormatter();

  @override
  TextEditingValue formatEditUpdate(oldValue, newValue) {
    final text = toEnglishNumbers(newValue.text);

    return TextEditingValue(
      text: text,
      selection: newValue.selection,
    );
  }
}

class EnglishNumbersOnlyInputFormatter extends TextInputFormatter {
  static int? parseInt(String value) => int.tryParse(value.replaceAll(",", ""));

  static double? parseDouble(String value) =>
      double.tryParse(value.replaceAll(",", ""));

  static int? unFormat(String value) {
    return value.isEmpty ? null : int.tryParse(value.replaceAll(",", ""));
  }

  static String format(num value) {
    final formatter = NumberFormat("#,###");
    return formatter.format(value);
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.selection.baseOffset == 0) return newValue;

    // allow only numbers 0-9 and ٠-٩
    final englishAndArabicNumbers = RegExp(r"[0-9٠-٩]");
    if (!englishAndArabicNumbers.hasMatch(newValue.text)) {
      return oldValue;
    }

    final newText = toEnglishNumbers(newValue.text);

    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

String toEnglishNumbers(String value) {
  return value
      .replaceAll("٠", "0")
      .replaceAll("١", "1")
      .replaceAll("٢", "2")
      .replaceAll("٣", "3")
      .replaceAll("٤", "4")
      .replaceAll("٥", "5")
      .replaceAll("٦", "6")
      .replaceAll("٧", "7")
      .replaceAll("٨", "8")
      .replaceAll("٩", "9");
}
