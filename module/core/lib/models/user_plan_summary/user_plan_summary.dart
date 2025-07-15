import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_plan_summary.freezed.dart';
part 'user_plan_summary.g.dart';

@freezed
class UserPlanSummary with _$UserPlanSummary {
  const factory UserPlanSummary({
    required String id,
    required String title,
    required String ownerId,
    required String userId,
    required String planId,
    required List<String> userIds,
    required bool owner,
    required bool writer,
    required bool reader,
    required bool pinned,
    required bool archived,
    required bool trashed,
    required int order,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull) required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? updatedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? trashedAt,
  }) = _UserPlanSummary;

  factory UserPlanSummary.fromJson(Map<String, dynamic> json) => _$UserPlanSummaryFromJson(json);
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
