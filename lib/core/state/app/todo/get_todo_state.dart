import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../model/menu/todo_model.dart';

part 'get_todo_state.freezed.dart';

@freezed
class GetTodoState with _$GetTodoState {
  const factory GetTodoState.initial() = _Initial;
  const factory GetTodoState.loading() = _Loading;
  const factory GetTodoState.success(List<TodoModel> todos) = _Success;
  const factory GetTodoState.error(FirebaseException e) = _Error;
}
