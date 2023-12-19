abstract final class PhoneNumber {
  static String toCountryIraq(String phone) {
    if (phone.startsWith("0")) {
      return phone.replaceFirst("0", "+964");
    } else if (phone.startsWith("+964")) {
      return phone;
    } else {
      return "+964$phone";
    }
  }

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
