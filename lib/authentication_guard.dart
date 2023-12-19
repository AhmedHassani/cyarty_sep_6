import 'package:cyarty/api/models/requests/login_request.dart';
import "package:cyarty/views/login/authentication_provider.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

R ifAuthenticated<R>({
  required R Function(LoginResponse value) authenticated,
  required WidgetRef ref,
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
