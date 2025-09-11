import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'plans_state.freezed.dart';
part 'plans_state.g.dart';

@freezed
abstract class PlansState with _$PlansState {
  const factory PlansState.get({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _Get;

  const factory PlansState.getById({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _GetById;

  const factory PlansState.create({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _Create;

  const factory PlansState.update({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _Update;

  const factory PlansState.managePlanUser({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _ManagePlanUser;

  const factory PlansState.delete({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _Delete;

  const factory PlansState.initial({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) dynamic data,
  }) = _Initial;

  factory PlansState.fromJson(Map<String, dynamic> json) =>
      _$PlansStateFromJson(json);
}
