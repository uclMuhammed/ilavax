import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:core/core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tags_repo.g.dart';

@Riverpod(keepAlive: true)
class TagsRepo extends _$TagsRepo {
  FirebaseFirestore get _firestore => ref.watch(firebaseFirestoreProvider);
  FirebaseFunctions get _functions => ref.watch(firebaseFunctionsProvider);

  @override
  TagsState build() => const TagsState.initial();

  String get _userId {
    final user = ref.read(firebaseAuthProvider).currentUser;
    if (user == null) {
      throw Exception('Authentication Error: User is not logged in.');
    }
    return user.uid;
  }

  Stream<List<TagsModel>> tagsStream() {
    if (_userId.isEmpty) return Stream.value([]);
    try {
      Query<Map<String, dynamic>> baseQuery = _firestore.collection('users').doc(_userId).collection('tags');

      return baseQuery.orderBy('order').snapshots().map((s) {
        final docs = s.docs.toList();
        return docs.map((d) {
          DevLog.info('${TagsModel.fromJson(d.data())}', 'tagStream');
          return TagsModel.fromJson(d.data());
        }).toList();
      });
    } on FirebaseException catch (e) {
      state = TagsState.get(isError: e);
      return Stream.value([]);
    }
  }

  Future<TagsModel> createTag({required String name, required String color, int? order}) async {
    state = const TagsState.create(isLoading: true);
    try {
      final tagsCollection = _firestore.collection('users').doc(_userId).collection('tags');

      final newTagRef = tagsCollection.doc();
      final newTag = TagsModel(
        id: newTagRef.id,
        name: name,
        color: color,
        order: order!,
        createdAt: DateTime.now(), // Geçici, sunucu değeri kullanılacak
        updatedAt: DateTime.now(), // Geçici, sunucu değeri kullanılacak
      );

      // Firestore'a gönderilecek veri. Sunucu zaman damgasını kullanıyoruz.
      final dataToSend = {
        'id': newTag.id,
        'name': newTag.name,
        'color': newTag.color,
        'order': newTag.order,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      await newTagRef.set(dataToSend);
      state = const TagsState.create(
        isSuccess: true,
        isLoading: false,
      );
      return newTag;
    } on FirebaseException catch (e) {
      state = TagsState.create(
        isError: e,
        isLoading: false,
      );
      rethrow;
    }
  }

  Future<void> updateTag(String tagId, {String? name, String? color}) async {
    state = const TagsState.update(isLoading: true);
    try {
      final updateData = <String, dynamic>{};
      if (name != null) updateData['name'] = name;
      if (color != null) updateData['color'] = color;

      if (updateData.isEmpty) {
        state = TagsState.update(
            isError: FirebaseException(
              plugin: '',
              message: 'EmptyData',
              code: 'EmptyData',
            ),
            isLoading: false);
        return;
      }

      updateData['updatedAt'] = FieldValue.serverTimestamp();

      await _firestore.collection('users').doc(_userId).collection('tags').doc(tagId).update(updateData);
      state = const TagsState.update(
        isSuccess: true,
        isLoading: false,
      );
    } on FirebaseException catch (e) {
      state = TagsState.update(
        isError: e,
        isLoading: false,
      );
    }
  }

  Future<void> deleteTag(String tagId) async {
    state = const TagsState.delete(
      isLoading: true,
    );
    try {
      await _firestore.collection('users').doc(_userId).collection('tags').doc(tagId).delete();
      // Not: Bir etiket silindiğinde, diğer etiketlerin 'order' değerlerini
      // yeniden düzenlemek gerekebilir. Bu, daha karmaşık bir işlem gerektirir
      // ve şimdilik kapsam dışı bırakılmıştır. En iyi yöntem, bunu bir Cloud Function
      // ile tetiklemektir.
      state = const TagsState.delete(
        isSuccess: true,
        isLoading: false,
      );
    } on FirebaseException catch (e) {
      state = TagsState.delete(
        isError: e,
        isLoading: false,
      );
    }
  }

  // Bu fonksiyon, toplu sıralama güncellemesi için en verimli yöntem
  // olduğundan bir Cloud Function olarak kalmalıdır.
  Future<void> updateTagsOrder(List<TagsModel> tags) async {
    state = const TagsState.reorder(isLoading: true);
    try {
      // Bu fonksiyonun çalışması için `functions/index.js` içinde
      // `updateTagsOrder` adında bir Cloud Function olmalıdır.
      final callable = _functions.httpsCallable('updateTagsOrder');
      final orderedTagIds = tags.map((tag) => tag.id).toList();
      await callable.call(<String, dynamic>{
        'orderedTagIds': orderedTagIds,
      });
      state = const TagsState.reorder(isSuccess: true);
    } on FirebaseFunctionsException catch (e) {
      state = TagsState.reorder(isError: FirebaseException(plugin: 'Functions', code: e.code, message: e.message));
    } on FirebaseException catch (e) {
      state = TagsState.reorder(isError: e);
    }
  }
}
