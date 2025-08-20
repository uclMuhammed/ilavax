import 'package:flutter/services.dart';

import '../../core.dart';

extension AppFormValidator on String {
  //
  String? nameValidator() {
    if (isEmpty) {
      return RegisterStrings.nameError;
    } else if (length < AppConstants.minUsernameLength) {
      return RegisterStrings.nameLength;
    } else if (length > AppConstants.maxUsernameLength) {
      return RegisterStrings.nameMaxLength;
    } else if (!RegExp(AppConstants.lettersRegex).hasMatch(this)) {
      return 'Sadece harf kullanabilirsiniz';
    } else if (contains(RegExp(AppConstants.specialCharRegex))) {
      return RegisterStrings.specialCharError;
    } else if (contains(RegExp(AppConstants.numberRegex))) {
      return RegisterStrings.numberError;
    } else if (trim().isEmpty) {
      return RegisterStrings.nameError;
    }
    return null;
  }

  //
  String? specialCharValidator() {
    if (contains(RegExp(AppConstants.specialCharRegex))) {
      return RegisterStrings.specialCharError;
    }
    return null;
  }

  //
  String? emailValidator() {
    if (isEmpty) {
      return RegisterStrings.emailError;
    } else if (!RegExp(AppConstants.emailRegex).hasMatch(this)) {
      return RegisterStrings.emailError;
    }
    return null;
  }

  //
  String? passwordValidator() {
    if (isEmpty) {
      return RegisterStrings.passwordError;
    } else if (length < AppConstants.minPasswordLength) {
      return RegisterStrings.passwordLength;
    }
    return null;
  }

  //
  String? confirmPasswordValidator(String value) {
    if (value.isEmpty) {
      return RegisterStrings.confirmPasswordError;
    } else if (value != this) {
      return RegisterStrings.confirmPasswordError;
    }
    return null;
  }

  // Converts a standard hex color string (e.g., "#RRGGBB" or "RRGGBB")
  // to a Dart integer literal string format (e.g., "0xFFRRGGBB").
  String toColorIntString() {
    // Ensure the string is uppercase and remove the leading '#' if it exists.
    final hex = toUpperCase().replaceAll('#', '');

    if (hex.length == 6) {
      // Prepend '0xFF' for full opacity.
      return '0xFF$hex';
    } else if (hex.length == 8) {
      // It already has an alpha channel, just prepend '0x'.
      return '0x$hex';
    }
    throw ArgumentError(
      'Invalid hex color string: "$this". Must be 6 or 8 characters long, optionally with a leading #.',
    );
  }

  Color toColor() {
    if (startsWith('#')) {
      var hexColor = replaceAll("#", "");
      if (hexColor.length == 6) {
        hexColor = "FF$hexColor";
      }
      if (hexColor.length == 8) {
        return Color(int.parse(hexColor, radix: 16));
      }
    } else if (startsWith('0x')) {
      return Color(int.parse(substring(2), radix: 16));
    }

    throw ArgumentError('Invalid hex color string format: "$this"');
  }
}

class PrefixInputFormatter extends TextInputFormatter {
  final String prefix;

  PrefixInputFormatter(this.prefix);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.length < prefix.length || !newValue.text.startsWith(prefix)) {
      return oldValue;
    }

    if (newValue.selection.baseOffset < prefix.length) {
      return newValue.copyWith(
        selection: TextSelection.fromPosition(TextPosition(offset: prefix.length)),
      );
    }
    return newValue;
  }
}
