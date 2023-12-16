import "package:cyarty/config/constant.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

R? runIfAuthenticated<R>(
  R Function() callback, {
  bool ignoreInDebugMode = false,
  required BuildContext context,
  R Function()? orElse,
}) {
  final tokenBox = Get.find<Box>(tag: tokenTag);

  if (tokenBox.get(tokenTag, defaultValue: null) == null &&
      !(ignoreInDebugMode && kDebugMode)) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    Get.defaultDialog(
      content: SizedBox(
        width: 300,
        height: 98,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.pleaseSignInToContinueUsingThisFeature,
                style: TextStyle(fontSize: 17, color: Colors.grey[700]),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  InkWell(
                    child: Container(
                      width: 100,
                      height: 32,
                      decoration: BoxDecoration(
                        color: secondaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          l10n.login,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    onTap: () => Get.to(LoginPage.new),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    child: Container(
                      width: 100,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          l10n.cancel,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                    onTap: () {
                      Get.back();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      title: l10n.warning,
      titleStyle: TextStyle(
        color: colorScheme.onSurface,
        fontSize: 16,
      ),
    );
    return orElse?.call();
  } else {
    return callback();
  }
}
