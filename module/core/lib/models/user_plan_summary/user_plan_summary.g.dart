// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_plan_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserPlanSummaryImpl _$$UserPlanSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$UserPlanSummaryImpl(
      userId: json['userId'] as String,
      planId: json['planId'] as String,
      userIds:
          (json['userIds'] as List<dynamic>).map((e) => e as String).toList(),
      owner: json['owner'] as bool,
      writer: json['writer'] as bool,
      reader: json['reader'] as bool,
      pinned: json['pinned'] as bool,
      trashed: json['trashed'] as bool,
      archived: json['archived'] as bool,
      order: (json['order'] as num).toInt(),
      createdAt: _dateTimeFromJsonNonNull(json['createdAt']),
      updatedAt: _dateTimeFromJson(json['updatedAt']),
      trashedAt: _dateTimeFromJson(json['trashedAt']),
    );

Map<String, dynamic> _$$UserPlanSummaryImplToJson(
        _$UserPlanSummaryImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'planId': instance.planId,
      'userIds': instance.userIds,
      'owner': instance.owner,
      'writer': instance.writer,
      'reader': instance.reader,
      'pinned': instance.pinned,
      'trashed': instance.trashed,
      'archived': instance.archived,
      'order': instance.order,
      'createdAt': _dateTimeToJsonNonNull(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
      'trashedAt': _dateTimeToJson(instance.trashedAt),
    };
