import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:core/core.dart';
import 'package:widget/my_text.dart';

class MyButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double? height;
  final double? width;
  final bool enabled;
  const MyButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.height,
    this.width,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null,
      child: SizedBox(
        width: width ?? context.appWidth,
        height: height ?? context.appHeight * 0.05,
        child: Center(child: child),
      ),
    );
  }
}

class MyOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? height;
  const MyOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      child: SizedBox(
        width: context.appWidth,
        height: height ?? context.appHeight * 0.05,
        child: Center(child: BodyText(text: text)),
      ),
    );
  }
}

class MyTextButton extends StatelessWidget {
  final String? text;
  final String? buttonText;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? buttonColor;
  const MyTextButton({
    super.key,
    this.text,
    this.buttonText,
    this.onPressed,
    this.color,
    this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: AppConstants.defaultBodySize,
          fontWeight: FontWeight.w500,
        ),
        children: [
          TextSpan(
            text: buttonText,
            style: TextStyle(
              color: buttonColor ?? Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: AppConstants.largeBodySize,
            ),
            recognizer: TapGestureRecognizer()..onTap = onPressed,
          ),
        ],
      ),
    );
  }
}

class CheckboxWithText extends StatelessWidget {
  final String? text;
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  const CheckboxWithText({
    super.key,
    required this.text,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: onChanged),
        Text(text ?? ''),
      ],
    );
  }
}
