import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'my_text.dart';

class MyFabButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  const MyFabButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      child: Container(
        padding: EdgeInsets.all(AppConstants.defaultPadding),
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.tertiary,
            borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.shadow,
                blurRadius: 5,
                spreadRadius: -3,
                offset: const Offset(0, 2),
              ),
            ]),
        child: Row(
          spacing: AppConstants.smallPadding,
          mainAxisSize: MainAxisSize.min,
          children: [
            BodyText(
              text: text,
              color: Theme.of(context).colorScheme.onTertiary,
              fontSize: AppConstants.defaultBodySize,
              fontWeight: FontWeight.w500,
            ),
            Icon(
              icon,
              color: Theme.of(context).colorScheme.onTertiary,
              size: AppConstants.smallIconSize,
            ),
          ],
        ),
      ),
    );
  }
}
