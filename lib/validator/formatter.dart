import "package:flutter/services.dart";

class EnglishNumbersOnlyInputFormatter extends TextInputFormatter {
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

    final newText = _toEnglishNumbers(newValue.text);

    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

String _toEnglishNumbers(String value) {
  const arabicNumbers = "٠١٢٣٤٥٦٧٨٩";
  const englishNumbers = "0123456789";
  for (var i = 0; i < arabicNumbers.length; i++) {
    value = value.replaceAll(arabicNumbers[i], englishNumbers[i]);
  }
  return value;
}
