import "package:cyarty/common_lib.dart";
import "package:cyarty/src/authentication/login_page.dart";
import "package:cyarty/src/main_page.dart";

extension NavigatorStateX on NavigatorState {
  Future<void> pushRoute(Widget page) {
    return push(MaterialPageRoute(builder: (_) => page));
  }

  Future<void> pushRouteAndRemoveUntil(Widget page) {
    return pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page),
      (_) => false,
    );
  }

  Future<void> pushAuthenticationRoute() {
    return push(MaterialPageRoute(builder: (_) => const LoginPage()));
  }
  
  Future<void> pushNotAuthenticationRoute() {
    return push(MaterialPageRoute(builder: (_) => const MainPage()));
  }
}
