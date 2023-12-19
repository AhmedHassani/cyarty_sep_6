import "dart:math";

class AppFaker {
  static const String name = "محمد اثير";
  static const String phone = "07713456677";
  static const String myPhone = "07707868927";
  static const String password = "123!@#Aa";

  static String randomPhone() {
    int random() => Random().nextInt(9);
    return "0770${List.generate(7, (index) => random().toString()).join("")}";
  }
}
