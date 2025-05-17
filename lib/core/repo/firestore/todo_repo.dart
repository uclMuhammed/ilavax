import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ilavax/core/providers/firebase_p.dart';
import 'package:ilavax/model/menu/todo_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_repo.g.dart';

class TodoRepo {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  TodoRepo({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
  })  : _firestore = firestore,
        _auth = auth;

  String get _userId => _auth.currentUser!.uid;

  CollectionReference<Map<String, dynamic>> get _todosCollection =>
      _firestore.collection('users').doc(_userId).collection('todos');

  Stream<List<TodoModel>> getTodos() {
    return _todosCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => TodoModel.fromJson(doc.data()))
          .toList();
    });
  }

  Future<void> addTodo(TodoModel todo) async {
    await _todosCollection.doc(todo.id).set(todo.toJson());
  }

  Future<void> updateTodo(TodoModel todo) async {
    await _todosCollection.doc(todo.id).update(todo.toJson());
  }

  Future<void> deleteTodo(String id) async {
    await _todosCollection.doc(id).delete();
  }

  Future<void> toggleTodo(String id, bool isDone) async {
    await _todosCollection.doc(id).update({
      'isDone': isDone,
      'completedAt': isDone ? DateTime.now() : null,
    });
  }
}

@riverpod
TodoRepo todoRepo(Ref ref) {
  return TodoRepo(
    firestore: ref.read(firebaseFirestoreProvider),
    auth: ref.read(firebaseAuthProvider),
  );
}
