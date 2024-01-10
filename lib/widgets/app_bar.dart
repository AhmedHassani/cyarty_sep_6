import "package:cyarty/common_lib.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class DefaultAppBar extends HookConsumerWidget implements PreferredSizeWidget {
  const DefaultAppBar({
    super.key,
    this.actions = const [],
    this.showMessages = true,
  });

  final List<Widget> actions;

  final bool showMessages;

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
          if (showMessages)
            IconButton(
              onPressed: () {
                checkAuthentication(
                  ref: ref,
                  authenticated: (authentication) {
                    context.router.push(const RoomsRoute());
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
