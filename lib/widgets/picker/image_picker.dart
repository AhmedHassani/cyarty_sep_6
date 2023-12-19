import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:image_picker/image_picker.dart";

extension XFileToFile on XFile {
  File toFile() {
    return File(path);
  }
}

Future<void> showAdaptiveImagePicker({
  required BuildContext context,
  required ValueChanged<XFile> onFilePicked,
}) {
  final l10n = context.l10n;
  return showAdaptiveActionSheet(
    context: context,
    title: Text(l10n.shareImage),
    androidBorderRadius: 30,
    actions: [
      BottomSheetAction(
        title: Text(
          l10n.gallery,
          style: const TextStyle(fontSize: 14),
        ),
        onPressed: (context) async {
          final image = await ImagePicker().pickImage(
            source: ImageSource.gallery,
          );
          if (image != null) {
            onFilePicked(image);
            Navigator.of(context).pop();
          }
        },
      ),
      BottomSheetAction(
        title: Text(
          l10n.takePicture,
          style: const TextStyle(fontSize: 14),
        ),
        onPressed: (context) async {
          final image = await ImagePicker().pickImage(
            source: ImageSource.camera,
          );
          if (image != null) {
            onFilePicked(image);
            Navigator.of(context).pop();
          }
        },
      ),
    ],
    cancelAction: CancelAction(
      title: Text(l10n.cancel),
    ),
  );
}
