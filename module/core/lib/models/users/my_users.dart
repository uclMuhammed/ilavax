import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_users.freezed.dart';
part 'my_users.g.dart';

@freezed
abstract class MyUsers with _$MyUsers {
  const factory MyUsers({
    required String uid,
    required String email,
    required String displayName,
    required String photoURL,
    required List<String> planIds,
    required int planCount,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
    required DateTime updatedAt,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
    required DateTime lastLogin,
  }) = _MyUsers;

  factory MyUsers.fromJson(Map<String, dynamic> json) =>
      _$MyUsersFromJson(json);
}

DateTime _dateTimeFromJsonNonNull(dynamic value) {
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.parse(value);
  if (value is DateTime) return value;
  return DateTime.now();
}

String _dateTimeToJsonNonNull(DateTime date) => date.toIso8601String();
