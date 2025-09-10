import "package:flutter/material.dart";

import "app_localizations.dart";
import "lib.dart";

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
