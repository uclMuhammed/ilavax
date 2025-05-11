import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_pass_state.freezed.dart';

@freezed
class SendResetPasswordState with _$SendResetPasswordState {
  const factory SendResetPasswordState.initial() = _Initial;
  const factory SendResetPasswordState.loading() = _Loading;
  const factory SendResetPasswordState.success() = _Success;
  const factory SendResetPasswordState.error(FirebaseAuthException e) = _Error;
}
