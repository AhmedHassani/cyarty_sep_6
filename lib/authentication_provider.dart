import "package:cyarty/common_lib.dart";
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
    // showDefaultDialog(
    //   context:context,
    //   content: SizedBox(
    //     width: 300,
    //     height: 98,
    //     child: Padding(
    //       padding: const EdgeInsets.symmetric(horizontal: 10),
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Text(
    //             l10n.pleaseSignInToContinueUsingThisFeature,
    //             style: TextStyle(fontSize: 17, color: Colors.grey[700]),
    //           ),
    //           const SizedBox(height: 24),
    //           Row(
    //             children: [
    //               InkWell(
    //                 child: Container(
    //                   width: 100,
    //                   height: 32,
    //                   decoration: BoxDecoration(
    //                     color: secondaryColor,
    //                     borderRadius: BorderRadius.circular(20),
    //                   ),
    //                   child: Center(
    //                     child: Text(
    //                       l10n.login,
    //                       style: const TextStyle(
    //                         fontSize: 14,
    //                         color: Colors.white,
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //                 onTap: () => Navigator.of(context).pushRoute(LoginPage.new),
    //               ),
    //               const SizedBox(width: 10),
    //               InkWell(
    //                 child: Container(
    //                   width: 100,
    //                   height: 32,
    //                   decoration: BoxDecoration(
    //                     color: Colors.grey[400],
    //                     borderRadius: BorderRadius.circular(20),
    //                   ),
    //                   child: Center(
    //                     child: Text(
    //                       l10n.cancel,
    //                       style: const TextStyle(fontSize: 14),
    //                     ),
    //                   ),
    //                 ),
    //                 onTap: () {
    //                   Navigator.of(context).pop();
    //                 },
    //               ),
    //             ],
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    //   title: l10n.warning,
    //   titleStyle: TextStyle(
    //     color: colorScheme.onSurface,
    //     fontSize: 16,
    //   ),
    // );

    return notAuthenticated();
  } else {
    return authenticated(authentication);
  }
}
