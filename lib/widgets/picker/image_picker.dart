import "package:cyarty/common_lib.dart";
import "package:image_picker/image_picker.dart";

Future<void> showAdaptiveImagePicker({
  required BuildContext context,
  required ValueChanged<XFile> onFilePicked,
}) async {
  final l10n = context.l10n;

  const int imageQuality = 50;

  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: Text(l10n.gallery),
            onTap: () async {
              final image = await ImagePicker().pickImage(
                source: ImageSource.gallery,
                imageQuality: imageQuality,
              );
              if (image != null) {
                onFilePicked(image);
                context.router.popForced();
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: Text(l10n.takePicture),
            onTap: () async {
              final image = await ImagePicker().pickImage(
                source: ImageSource.camera,
                imageQuality: imageQuality,
              );
              if (image != null) {
                onFilePicked(image);
                context.router.popForced();
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.cancel),
            title: Text(l10n.cancel),
            onTap: () {
              context.router.popForced();
            },
          ),
        ],
      );
    },
  );
}
