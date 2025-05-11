import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_image_state.freezed.dart';

@freezed
class ProfileImageState with _$ProfileImageState {
  const factory ProfileImageState.initial() = _Initial;
  const factory ProfileImageState.loading() = _Loading;
  const factory ProfileImageState.success() = _Success;
  const factory ProfileImageState.error(FirebaseException message) = _Error;
}
