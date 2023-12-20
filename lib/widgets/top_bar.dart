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
    return Theme(
      data: Theme.of(context).copyWith(
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Theme.of(context).colorScheme.onBackground,
        ),
      ),
      child: AppBar(
        title: FittedBox(child: Assets.images.cyartyLogo.image()),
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
