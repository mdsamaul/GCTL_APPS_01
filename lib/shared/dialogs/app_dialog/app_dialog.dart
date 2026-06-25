import 'package:flutter/material.dart';
import 'package:gctl_apps/app/theme/colors/app_colors.dart';
import 'package:gctl_apps/shared/dialogs/framework/app_dialog_config.dart';

class AppDialog {
  const AppDialog._();

  static Future<bool?> show(
    BuildContext context, {
    String title = '',
    String message = '',
    AppDialogType type = AppDialogType.info,
    String confirmLabel = 'OK',
    String cancelLabel = 'Cancel',
    bool showCancel = false,
    bool barrierDismissible = true,
    IconData? icon,
    Widget? customContent,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AlertDialog(
        icon: Icon(icon ?? _iconForType(type), color: _colorForType(type)),
        title: title.isNotEmpty ? Text(title) : null,
        content: customContent ?? (message.isNotEmpty ? Text(message) : null),
        actions: [
          if (showCancel)
            TextButton(
              onPressed: () {
                onCancel?.call();
                Navigator.of(context).pop(false);
              },
              child: Text(cancelLabel),
            ),
          TextButton(
            onPressed: () {
              onConfirm?.call();
              Navigator.of(context).pop(true);
            },
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  static Future<bool?> confirm(
    BuildContext context, {
    String title = 'Confirm',
    String message = 'Are you sure?',
    String confirmLabel = 'Yes',
    String cancelLabel = 'No',
  }) {
    return show(
      context,
      title: title,
      message: message,
      type: AppDialogType.confirm,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      showCancel: true,
    );
  }

  static IconData _iconForType(AppDialogType type) => switch (type) {
        AppDialogType.info => Icons.info_outline,
        AppDialogType.success => Icons.check_circle_outline,
        AppDialogType.warning => Icons.warning_amber_outlined,
        AppDialogType.error => Icons.error_outline,
        AppDialogType.confirm => Icons.help_outline,
        AppDialogType.custom => Icons.chat_bubble_outline,
      };

  static Color _colorForType(AppDialogType type) => switch (type) {
        AppDialogType.info => AppColors.info,
        AppDialogType.success => AppColors.success,
        AppDialogType.warning => AppColors.warning,
        AppDialogType.error => AppColors.error,
        AppDialogType.confirm => AppColors.primary,
        AppDialogType.custom => AppColors.primary,
      };
}
