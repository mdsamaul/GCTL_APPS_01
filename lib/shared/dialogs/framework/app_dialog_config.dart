import 'package:flutter/material.dart';

enum AppDialogType { info, success, warning, error, confirm, custom }

class AppDialogConfig {
  const AppDialogConfig({
    this.title = '',
    this.message = '',
    this.type = AppDialogType.info,
    this.confirmLabel = 'OK',
    this.cancelLabel = 'Cancel',
    this.showCancel = false,
    this.barrierDismissible = true,
    this.icon,
    this.customContent,
    this.onConfirm,
    this.onCancel,
  });

  final String title;
  final String message;
  final AppDialogType type;
  final String confirmLabel;
  final String cancelLabel;
  final bool showCancel;
  final bool barrierDismissible;
  final IconData? icon;
  final Widget? customContent;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
}
