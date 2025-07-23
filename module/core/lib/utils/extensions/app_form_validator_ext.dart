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
  //
}
