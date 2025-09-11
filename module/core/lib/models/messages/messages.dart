import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'messages.freezed.dart';
part 'messages.g.dart';

@freezed
class Messages with _$Messages {
  const factory Messages({
    required String id,
    required String senderId,
    required String content,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
    required DateTime sentAt,
  }) = _Messages;

  factory Messages.fromJson(Map<String, dynamic> json) =>
      _$MessagesFromJson(json);
}

DateTime _dateTimeFromJsonNonNull(dynamic value) {
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.parse(value);
  if (value is DateTime) return value;
  return DateTime.now();
}

String _dateTimeToJson(DateTime date) => date.toIso8601String();
