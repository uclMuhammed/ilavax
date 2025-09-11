import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tags_state.freezed.dart';
part 'tags_state.g.dart';

@freezed
abstract class TagsState with _$TagsState {
  const factory TagsState.initial({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Initial;

  const factory TagsState.get({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Get;

  const factory TagsState.create({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Create;

  const factory TagsState.update({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Update;

  const factory TagsState.delete({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Delete;

  const factory TagsState.reorder({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Reorder;

  const factory TagsState.manage({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
  }) = _Manage;

  factory TagsState.fromJson(Map<String, dynamic> json) =>
      _$TagsStateFromJson(json);
}
