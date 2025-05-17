import 'package:firebase_auth/firebase_auth.dart';
import 'package:ilavax/core/state/app/todo/get_todo_state.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../model/menu/todo_model.dart';
import '../../../repo/firestore/todo_repo.dart';

part 'todo_get_c.g.dart';

@riverpod
class TodoGetC extends _$TodoGetC {
  late final TodoRepo _todoRepo;

  @override
  GetTodoState build() {
    _todoRepo = ref.watch(todoRepoProvider);
    return const GetTodoState.initial();
  }

  Stream<List<TodoModel>> getTodos() async* {
    try {
      state = const GetTodoState.loading();
      await for (final todos in _todoRepo.getTodos()) {
        state = GetTodoState.success(todos);
        yield todos;
      }
    } on FirebaseException catch (e) {
      state = GetTodoState.error(e);
    }
  }
}

@riverpod
Stream<List<TodoModel>> todoGetStateChanges(Ref ref) {
  return ref.watch(todoRepoProvider).getTodos();
}
