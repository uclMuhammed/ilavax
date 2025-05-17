import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'toggle_todo_state.freezed.dart';

@freezed
class ToggleTodoState with _$ToggleTodoState {
  const factory ToggleTodoState.initial() = _Initial;
  const factory ToggleTodoState.loading() = _Loading;
  const factory ToggleTodoState.success() = _Success;
  const factory ToggleTodoState.error(FirebaseException e) = _Error;
}
