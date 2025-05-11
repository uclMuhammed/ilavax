import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_reload_state.freezed.dart';

@freezed
class UserReloadState with _$UserReloadState {
  const factory UserReloadState.initial() = _Initial;
  const factory UserReloadState.loading() = _Loading;
  const factory UserReloadState.success() = _Success;
  const factory UserReloadState.error(FirebaseAuthException e) = _Error;
}
