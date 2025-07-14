import 'package:core/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:theme/vintage_theme.dart';
import 'package:widget/my_text.dart';

enum AlertType { error, success, warning, info }

Color getColor(AlertType type) {
  switch (type) {
    case AlertType.error:
      return VintageColors.error;
    case AlertType.success:
      return VintageColors.success;
    case AlertType.warning:
      return VintageColors.alert;
    case AlertType.info:
      return VintageColors.info;
  }
}

IconData getIcon(AlertType type) {
  switch (type) {
    case AlertType.error:
      return Icons.error_outline;
    case AlertType.success:
      return Icons.check_circle_outline;
    case AlertType.warning:
      return Icons.warning_amber_outlined;
    case AlertType.info:
      return Icons.info_outline;
  }
}

class AlertSystem extends StatelessWidget {
  final String title;
  final Widget message;
  final AlertType type;
  final VoidCallback? onConfirm;
  final VoidCallback? onClose;
  const AlertSystem({
    super.key,
    required this.title,
    required this.message,
    required this.type,
    this.onConfirm,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      title: Row(
        children: [
          Icon(getIcon(type)),
          const SizedBox(width: 10),
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(color: getColor(type)),
          ),
        ],
      ),
      content: message,
      actions: [
        if (onClose != null)
          TextButton(
            onPressed: onClose,
            child: Text(AppConstants.buttonCancel),
          ),
        if (onConfirm != null)
          TextButton(
            onPressed: onConfirm,
            child: Text(AppConstants.buttonConfirm),
          ),
      ],
    );
  }
}

void showISnackBar(
  BuildContext context, {
  required String message,
  required AlertType type,
  Widget? preffix,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        spacing: AppConstants.defaultPadding,
        children: [
          Icon(getIcon(type)),
          Expanded(child: BodyText(text: message, textAlign: TextAlign.left)),
          if (preffix != null) preffix,
        ],
      ),
      backgroundColor: getColor(type),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
    ),
  );
}
