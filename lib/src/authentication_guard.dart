import "package:cyarty/common_lib.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/views/login/authentication_provider.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

R runIfAuthenticated<R>(
  R Function(LoginResponse authentication) callback, {
  required WidgetRef ref,
  required R Function() orElse,
}) {
  final authentication = ref.watch(authenticationProvider);
  if (authentication == null) {
    final context = ref.context;
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    // Get.defaultDialog(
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
    //                 onTap: () => Get.to(LoginPage.new),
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
    //                   Get.back();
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

    return orElse();
  } else {
    return callback(authentication);
  }
}
