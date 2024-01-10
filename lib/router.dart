import 'package:cyarty/common_lib.dart';

extension StackRouterX on StackRouter {
  // Remove all routes and replace with the given route.
  Future<Object?> replaceForced(PageRouteInfo<void> route) {
    return pushAndPopUntil(
      route,
      predicate: (_) => false,
    );
  }
}
