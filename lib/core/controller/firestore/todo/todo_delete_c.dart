import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/repo/firestore/todo_repo.dart';
import 'package:ilavax/core/state/app/todo/delete_todo_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../model/menu/todo_model.dart';

part 'todo_delete_c.g.dart';

@riverpod
class TodoDeleteC extends _$TodoDeleteC {
  late final TodoRepo _todoRepo;

  @override
  DeleteTodoState build() {
    _todoRepo = ref.watch(todoRepoProvider);
    return const DeleteTodoState.initial();
  }

  Future<void> deleteTodo(String id) async {
    try {
      state = const DeleteTodoState.loading();
      await _todoRepo.deleteTodo(id);
      state = const DeleteTodoState.success();
    } on FirebaseException catch (e) {
      state = DeleteTodoState.error(e);
    }
  }
}

@riverpod
Stream<List<TodoModel>> todoDeleteStateChanges(Ref ref) {
  return ref.watch(todoRepoProvider).getTodos();
}
