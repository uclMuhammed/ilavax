import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_email_state.freezed.dart';

@freezed
class VerifyEmailState with _$VerifyEmailState {
  const factory VerifyEmailState.initial() = _Initial;
  const factory VerifyEmailState.loading() = _Loading;
  const factory VerifyEmailState.success() = _Success;
  const factory VerifyEmailState.error(FirebaseAuthException e) = _Error;
}
