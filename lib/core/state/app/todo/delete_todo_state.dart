import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_todo_state.freezed.dart';

@freezed
class DeleteTodoState with _$DeleteTodoState {
  const factory DeleteTodoState.initial() = _Initial;
  const factory DeleteTodoState.loading() = _Loading;
  const factory DeleteTodoState.success() = _Success;
  const factory DeleteTodoState.error(FirebaseException e) = _Error;
}
