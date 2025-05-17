import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../model/menu/todo_model.dart';
import '../../../repo/firestore/todo_repo.dart';
import '../../../state/app/todo/toggle_todo_state.dart';

part 'todo_toggle_c.g.dart';

@riverpod
class TodoToggleC extends _$TodoToggleC {
  late final TodoRepo _todoRepo;

  @override
  ToggleTodoState build() {
    _todoRepo = ref.watch(todoRepoProvider);
    return const ToggleTodoState.initial();
  }

  Future<void> toggleTodo(String id, bool isDone) async {
    try {
      state = const ToggleTodoState.loading();
      await _todoRepo.toggleTodo(id, isDone);
      state = const ToggleTodoState.success();
    } on FirebaseException catch (e) {
      state = ToggleTodoState.error(e);
    }
  }
}

@riverpod
Stream<List<TodoModel>> todoToggleStateChanges(Ref ref) {
  return ref.watch(todoRepoProvider).getTodos();
}
