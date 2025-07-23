import 'package:core/core.dart';
import 'package:flutter/material.dart';

class HeadingText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextOverflow? overflow;
  const HeadingText({
    super.key,
    required this.text,
    this.textAlign,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ).headingTextStyle,
    );
  }
}

class SubHeadingText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextOverflow? overflow;
  const SubHeadingText({
    super.key,
    required this.text,
    this.textAlign,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: overflow,
      maxLines: maxLines,
      textAlign: textAlign,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ).subHeadingTextStyle,
    );
  }
}

class BodyText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextOverflow? overflow;
  const BodyText({
    super.key,
    required this.text,
    this.textAlign,
    this.maxLines,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ).bodyTextStyle,
    );
  }
}

class DescriptionText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextOverflow? overflow;
  const DescriptionText({
    super.key,
    required this.text,
    this.textAlign,
    this.maxLines,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ).descriptionTextStyle,
    );
  }
}

extension TextExtension on TextStyle {
  TextStyle get headingTextStyle => TextStyle(
        color: color,
        fontSize: fontSize ?? AppConstants.largeHeadingSize,
        fontWeight: fontWeight ?? FontWeight.w900,
      );

  TextStyle get subHeadingTextStyle => TextStyle(
        color: color,
        fontSize: AppConstants.smallHeadingSize,
        fontWeight: FontWeight.w900,
      );

  TextStyle get bodyTextStyle => TextStyle(
        color: color,
        fontSize: fontSize ?? AppConstants.largeBodySize,
        fontWeight: fontWeight ?? FontWeight.w400,
      );

  TextStyle get descriptionTextStyle => TextStyle(
        color: color,
        fontSize: fontSize ?? AppConstants.defaultBodySize,
        fontWeight: fontWeight ?? FontWeight.w400,
      );
}
