import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/rooms/rooms_page.dart';
import "package:hooks_riverpod/hooks_riverpod.dart";

class DefaultAppBar extends HookConsumerWidget implements PreferredSizeWidget {
  const DefaultAppBar({
    super.key,
    this.actions = const [],
  });

  final List<Widget> actions;

  @override
  Size get preferredSize => AppBar().preferredSize;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Theme(
      data: theme.copyWith(
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: colorScheme.onBackground,
        ),
      ),
      child: AppBar(
        title: Theme.of(context).brightness == Brightness.dark
            ? Assets.images.logoDark.svg(height: 36)
            : Assets.images.logoLight.svg(height: 36),
        actions: [
          IconButton(
            onPressed: () {
              ifAuthenticated(
                ref: ref,
                authenticated: (authentication) {
                  Navigator.of(context).pushRoute(const RoomsPage());
                },
                notAuthenticated: () {
                  showAuthenticationDialog(context: context);
                },
              );
            },
            icon: const Icon(Icons.chat),
          ),
          ...actions,
        ],
      ),
    );
  }
}
