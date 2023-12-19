import "package:cyarty/common_lib.dart";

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
}
