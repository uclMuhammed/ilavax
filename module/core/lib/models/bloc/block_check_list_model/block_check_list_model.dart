import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'block_check_list_model.freezed.dart';
part 'block_check_list_model.g.dart';

@freezed
class BlocCheckListModel with _$BlocCheckListModel {
  const factory BlocCheckListModel({
    required String id,
    required String content,
    required int order,
    required bool isCompleted,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? completedAt,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson) required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? updatedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? deletedAt,
  }) = BlocCheckList;

  factory BlocCheckListModel.fromJson(Map<String, dynamic> json) => _$BlocCheckListModelFromJson(json);
}

DateTime _dateTimeFromJsonNonNull(dynamic value) {
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.parse(value);
  if (value is DateTime) return value;
  return DateTime.now();
}

DateTime? _dateTimeFromJson(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.parse(value);
  if (value is DateTime) return value;
  return null;
}

String? _dateTimeToJson(DateTime? date) => date?.toIso8601String();
