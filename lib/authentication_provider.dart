import "package:cyarty/common_lib.dart";
import "package:cyarty/src/authentication/login_page.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "authentication_provider.g.dart";

@riverpod
class Authentication extends _$Authentication
    with NullableObjectPreferenceProviderMixin<LoginResponse> {
  @protected
  @override
  String get key => "authentication";

  @override
  LoginResponse? build() => firstBuild();

  @override
  LoginResponse? fromJson(Map<String, dynamic>? map) =>
      map == null ? null : LoginResponse.fromJson(map);

  @override
  Map<String, dynamic>? toJson(LoginResponse? value) => value?.toJson();
}

R ifAuthenticated<R>({
  required WidgetRef ref,
  required R Function(LoginResponse value) authenticated,
  required R Function() notAuthenticated,
}) {
  final authentication = ref.watch(authenticationProvider);
  if (authentication == null) {
    return notAuthenticated();
  } else {
    return authenticated(authentication);
  }
}

showAuthenticationDialog({
  required BuildContext context,
}) {
  showDefaultDialog(
    context: context,
    content: SizedBox(
      width: 300,
      height: 100,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: ColumnPadded(
          gap: 24,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.pleaseSignInToContinueUsingThisFeature,
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Center(
                      child: Text(
                        context.l10n.login,
                        style: TextStyle(
                          fontSize: 14,
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pushRoute(const LoginPage());
                  },
                ),
                const SizedBox(width: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(100),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Center(
                      child: Text(
                        context.l10n.cancel,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    title: context.l10n.warning,
  );
}
