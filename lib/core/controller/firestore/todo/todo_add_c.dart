import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/state/app/todo/add_todo_state.dart';
import 'package:ilavax/model/menu/todo_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../repo/firestore/todo_repo.dart';

part 'todo_add_c.g.dart';

@riverpod
class TodoAddC extends _$TodoAddC {
  late final TodoRepo _todoRepo;

  @override
  AddTodoState build() {
    _todoRepo = ref.watch(todoRepoProvider);
    return const AddTodoState.initial();
  }

  Future<void> addTodo(TodoModel todo) async {
    try {
      state = const AddTodoState.loading();
      await _todoRepo.addTodo(todo);
      state = const AddTodoState.success();
    } on FirebaseException catch (e) {
      state = AddTodoState.error(e);
    }
  }
}

@riverpod
Stream<List<TodoModel>> todoAddStateChanges(Ref ref) {
  return ref.watch(todoRepoProvider).getTodos();
}
