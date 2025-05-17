import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_todo_state.freezed.dart';

@freezed
class AddTodoState with _$AddTodoState {
  const factory AddTodoState.initial() = _Initial;
  const factory AddTodoState.loading() = _Loading;
  const factory AddTodoState.success() = _Success;
  const factory AddTodoState.error(FirebaseException e) = _Error;
}
