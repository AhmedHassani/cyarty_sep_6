import 'package:cyarty/common_lib.dart';

class DoubleBackToExit extends HookWidget {
  const DoubleBackToExit({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final lastBackPressTime = useState<DateTime?>(null);

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () {
        final now = DateTime.now();
        final lastTime = lastBackPressTime.value;
        if (lastTime == null ||
            now.difference(lastTime) > const Duration(seconds: 2)) {
          lastBackPressTime.value = now;
          showErrorMessage(
            context: context,
            message: context.l10n.pressBackAgainToExit,
          );
          return Future.value(false);
        }
        return Future.value(true);
      },
      child: child,
    );
  }
}
