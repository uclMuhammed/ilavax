import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:core/models/bloc/block_check_list_model/block_check_list_model.dart';
import 'package:core/models/messages/messages.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bloc_model.freezed.dart';
part 'bloc_model.g.dart';

@freezed
abstract class Bloc with _$Bloc {
  const factory Bloc({
    required String id,
    required String? title,
    required List<BlocCheckListModel> contentList,
    required List<Messages> messages,
    required bool isCompleted,
    required int order,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime? completedAt,
  }) = BlocList;

  factory Bloc.fromJson(Map<String, dynamic> json) => _$BlocFromJson(json);

  factory Bloc.empty() => Bloc(
        id: '',
        title: '',
        contentList: [],
        messages: [],
        isCompleted: false,
        order: 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        completedAt: null,
      );
}

extension DataExtension on Bloc {
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'title': title,
      'contentList': contentList.map((e) => _serializeContentList(e)).toList(),
      'messages': messages.map((e) => _serializeMessages(e)).toList(),
      'isCompleted': isCompleted,
      'order': order,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'completedAt': completedAt,
    };
  }

  Map<String, dynamic> _serializeContentList(BlocCheckListModel content) {
    return {
      'id': content.id,
      'content': content.content,
      'order': content.order,
      'isCompleted': content.isCompleted,
      'completedAt': content.completedAt,
      'createdAt': content.createdAt,
      'updatedAt': content.updatedAt,
      'deletedAt': content.deletedAt,
    };
  }

  Map<String, dynamic> _serializeMessages(Messages message) {
    return {
      'id': message.id,
      'senderId': message.senderId,
      'content': message.content,
      'sentAt': message.sentAt,
    };
  }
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
