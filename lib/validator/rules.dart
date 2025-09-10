import "package:cyarty/l10n/l10n.dart";
import "package:flutter/material.dart";
import "package:form_validator/form_validator.dart";

import "../l10n/app_localizations.dart";

class AppValidationBuilder extends ValidationBuilder {
  final BuildContext context;

  AppValidationBuilder({
    required this.context,
    required super.optional,
    super.locale,
  });

  AppLocalizations get _l10n => AppLocalizations.of(context);

  ValidationBuilder phoneNumberIQ() {
    return regExp(
      RegExp(r"^(0)?7[0-9]{9}$"),
      _l10n.validationPhoneNumberIQ,
    );
  }
}
