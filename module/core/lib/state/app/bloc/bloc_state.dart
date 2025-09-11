import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:core/models/bloc/bloc_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bloc_state.freezed.dart';
part 'bloc_state.g.dart';

@freezed
abstract class BlocState with _$BlocState {
  const factory BlocState.initial({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default([]) List<Bloc> bloc,
  }) = _Initial;

  const factory BlocState.get({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default([]) List<Bloc> bloc,
  }) = _Get;

  const factory BlocState.getById({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default([]) List<Bloc> bloc,
  }) = _GetById;

  const factory BlocState.create({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default([]) List<Bloc> bloc,
  }) = _Create;

  const factory BlocState.update({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default([]) List<Bloc> bloc,
  }) = _Update;

  const factory BlocState.delete({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default([]) List<Bloc> bloc,
  }) = _Delete;

  factory BlocState.fromJson(Map<String, dynamic> json) =>
      _$BlocStateFromJson(json);
}
