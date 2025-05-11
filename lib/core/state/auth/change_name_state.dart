import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_name_state.freezed.dart';

@freezed
class ChangeNameState with _$ChangeNameState {
  const factory ChangeNameState.initial() = _Initial;
  const factory ChangeNameState.loading() = _Loading;
  const factory ChangeNameState.success() = _Success;
  const factory ChangeNameState.error(FirebaseAuthException e) = _Error;
}
