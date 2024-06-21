import 'package:cyarty/common_lib.dart';
import 'package:flutter_async_hook/flutter_async_hook.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

@RoutePage()
class ErrorPage extends HookConsumerWidget {
  const ErrorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot();
    final l10n = context.l10n;

    return Scaffold(
      appBar: const DefaultAppBar(),
      body: Center(
        child: Column(
          children: [
            Text(context.l10n.defaultErrorMessage),
            FilledButton(
              onPressed: () async {
                await state(logout(ref: ref));

                state.value.whenOrNull(
                  data: (data) {
                    context.router.push(const MainRoute());
                    showSuccessMessage(
                      context: context,
                      message: l10n.logoutSuccessfully,
                    );
                  },
                );
              },
              child: Text(context.l10n.logout),
            ),
          ],
        ),
      ),
    );
  }
}
