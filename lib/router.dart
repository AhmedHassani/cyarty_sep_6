import "package:cyarty/common_lib.dart";
import "package:cyarty/src/authentication/login_page.dart";
import "package:cyarty/src/main_page.dart";

extension BuildContextX on BuildContext {
  NavigatorState get router => Navigator.of(this);
}

extension NavigatorStateX on NavigatorState {
  Future<void> pushRoute(Widget page) {
    return push(MaterialPageRoute(builder: (_) => page));
  }

  Future<void> replaceRoute(Widget page) {
    return pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page),
      (_) => false,
    );
  }

  Future<void> pushAuthenticationRoute() {
    return pushRoute(const LoginPage());
  }

  Future<void> pushMainRoute() {
    return pushRoute(const MainPage());
  }
}
