import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:core/models/index.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'plans_state.freezed.dart';
part 'plans_state.g.dart';

@freezed
class PlansState with _$PlansState {
  const factory PlansState.get({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false) FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) List<Plans> data,
  }) = _Get;

  const factory PlansState.getById({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false) FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) List<Plans> data,
  }) = _GetById;

  const factory PlansState.create({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false) FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) List<Plans> data,
  }) = _Create;

  const factory PlansState.update({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false) FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) List<Plans> data,
  }) = _Update;

  const factory PlansState.delete({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false) FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) List<Plans> data,
  }) = _Delete;

  const factory PlansState.initial({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false) FirebaseException? isError,
    @Default(false) bool isSuccess,
    @Default([]) List<Plans> data,
  }) = initial;

  factory PlansState.fromJson(Map<String, dynamic> json) => _$PlansStateFromJson(json);
}
