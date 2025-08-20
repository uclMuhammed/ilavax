import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tags_model.freezed.dart';
part 'tags_model.g.dart';

@freezed
class TagsModel with _$TagsModel {
  const factory TagsModel({
    required String id,
    required String name,
    required String color,
    required int order,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull) required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? updatedAt,
  }) = _TagsModel;

  factory TagsModel.fromJson(Map<String, dynamic> json) => _$TagsModelFromJson(json);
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
String _dateTimeToJsonNonNull(DateTime date) => date.toIso8601String();
