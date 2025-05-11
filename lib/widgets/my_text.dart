import 'package:flutter/material.dart';

import '../../core/utils/constants.dart';

class HeadingText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  const HeadingText({super.key, required this.text, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: const TextStyle(
        fontSize: AppConstants.headingLargeSize,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class SubHeadingText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  const SubHeadingText({super.key, required this.text, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Theme.of(context).colorScheme.onSurface,
        fontSize: AppConstants.headingSmallSize,
        fontWeight: FontWeight.w900,
      ),
      textAlign: textAlign,
    );
  }
}

class BodyText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  const BodyText(
      {super.key, required this.text, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: const TextStyle(
        fontSize: AppConstants.bodyLargeSize,
      ),
    );
  }
}

class DescriptionText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  const DescriptionText(
      {super.key, required this.text, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      style: const TextStyle(
        fontSize: AppConstants.bodyMediumSize,
      ),
    );
  }
}
