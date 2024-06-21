import "package:cyarty/common_lib.dart";
import "package:cyarty/preferences.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "authentication_provider.g.dart";

@riverpod
class Authentication extends _$Authentication
    with NullablePreferenceNotifierMixin<LoginResponse> {
  @protected
  @override
  String get key => Preferences.authentication;

  @override
  LoginResponse? build() => firstBuild();

  @override
  LoginResponse? fromJson(Map<String, dynamic>? map) {
    return map == null ? null : LoginResponse.fromJson(map);
  }

  @override
  Map<String, dynamic>? toJson(LoginResponse? value) {
    return value?.toJson();
  }
}

R checkAuthentication<R>({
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
        child: ColumnSeparated(
          separatorBuilder: (_) => const Gap(24),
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
                    context.router.push(const LoginRoute());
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
                    context.router.popForced();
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
