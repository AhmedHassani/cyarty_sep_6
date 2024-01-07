abstract final class PhoneNumber {
  /// add +964 to phone number
  static String toCountryIraq(String phone) {
    if (phone.startsWith("0")) {
      return phone.replaceFirst("0", "+964");
    } else if (phone.startsWith("+964")) {
      return phone;
    } else if (phone.startsWith("964")) {
      return "+$phone";
    } else {
      return "+964$phone";
    }
  }

  /// remove +964 from phone number
  static String fromLocaleIraq(String phone) {
    if (phone.startsWith("+964")) {
      return phone.replaceFirst("+964", "0");
    } else if (phone.startsWith("0")) {
      return phone;
    } else {
      return "0$phone";
    }
  }
}
