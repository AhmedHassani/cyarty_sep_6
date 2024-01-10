import "package:cyarty/common_lib.dart";
import "package:image_picker/image_picker.dart";

Future<void> showAdaptiveImagePicker({
  required BuildContext context,
  required ValueChanged<XFile> onFilePicked,
}) async {
  final l10n = context.l10n;

  const int imageQuality = 50;

  // return showAdaptiveActionSheet(
  //   context: context,
  //   title: Text(l10n.shareImage),
  //   androidBorderRadius: 30,
  //   actions: [
  //     BottomSheetAction(
  //       title: Text(
  //         l10n.gallery,
  //         style: const TextStyle(fontSize: 14),
  //       ),
  //       onPressed: (context) async {
  //         final image = await ImagePicker().pickImage(
  //           source: ImageSource.gallery,
  //           imageQuality: imageQuality,
  //         );
  //         if (image != null) {
  //           onFilePicked(image);
  //           context.router.pop();
  //         }
  //       },
  //     ),
  //     BottomSheetAction(
  //       title: Text(
  //         l10n.takePicture,
  //         style: const TextStyle(fontSize: 14),
  //       ),
  //       onPressed: (context) async {
  //         final image = await ImagePicker().pickImage(
  //           source: ImageSource.camera,
  //           imageQuality: imageQuality,
  //         );
  //         if (image != null) {
  //           onFilePicked(image);
  //           context.router.pop();
  //         }
  //       },
  //     ),
  //   ],
  //   cancelAction: CancelAction(
  //     title: Text(l10n.cancel),
  //   ),
  // );
}
