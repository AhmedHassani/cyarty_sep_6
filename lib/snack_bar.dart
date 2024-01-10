import "package:flutter/material.dart";

void showErrorMessage({
  required BuildContext context,
  required String message,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  final textTheme = theme.textTheme;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      backgroundColor: colorScheme.error,
      content: Text(
        message,
        style: textTheme.bodySmall?.copyWith(color: colorScheme.onError),
      ),
    ),
  );
}

void showSuccessMessage({
  required BuildContext context,
  required String message,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  final textTheme = theme.textTheme;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      backgroundColor: colorScheme.primary,
      content: Text(
        message,
        style: textTheme.bodySmall?.copyWith(color: colorScheme.onPrimary),
      ),
    ),
  );
}

Future showDefaultDialog({
  required BuildContext context,
  required String title,
  required Widget content,
}) {
  return showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(title),
      content: content,
    ),
  );
}
