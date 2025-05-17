import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../model/menu/todo_model.dart';
import '../../../repo/firestore/todo_repo.dart';
import '../../../state/app/todo/update_todo_state.dart';

part 'todo_update_c.g.dart';

@riverpod
class TodoUpdateC extends _$TodoUpdateC {
  late final TodoRepo _todoRepo;

  @override
  UpdateTodoState build() {
    _todoRepo = ref.watch(todoRepoProvider);
    return const UpdateTodoState.initial();
  }

  Future<void> updateTodo(TodoModel todo) async {
    try {
      state = const UpdateTodoState.loading();
      await _todoRepo.updateTodo(todo);
      state = const UpdateTodoState.success();
    } on FirebaseException catch (e) {
      state = UpdateTodoState.error(e);
    }
  }
}

@riverpod
Stream<List<TodoModel>> todoUpdateStateChanges(Ref ref) {
  return ref.watch(todoRepoProvider).getTodos();
}
