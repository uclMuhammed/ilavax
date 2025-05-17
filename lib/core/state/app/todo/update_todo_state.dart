import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_todo_state.freezed.dart';

@freezed
class UpdateTodoState with _$UpdateTodoState {
  const factory UpdateTodoState.initial() = _Initial;
  const factory UpdateTodoState.loading() = _Loading;
  const factory UpdateTodoState.success() = _Success;
  const factory UpdateTodoState.error(FirebaseException e) = _Error;
}
