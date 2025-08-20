// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_plan_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserPlanSummaryImpl _$$UserPlanSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$UserPlanSummaryImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      ownerId: json['ownerId'] as String,
      userId: json['userId'] as String,
      planId: json['planId'] as String,
      userIds:
          (json['userIds'] as List<dynamic>).map((e) => e as String).toList(),
      userPhotoURLs: Map<String, String>.from(json['userPhotoURLs'] as Map),
      owner: json['owner'] as bool,
      writer: json['writer'] as bool,
      reader: json['reader'] as bool,
      pinned: json['pinned'] as bool,
      archived: json['archived'] as bool,
      trashed: json['trashed'] as bool,
      order: (json['order'] as num).toInt(),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      createdAt: _dateTimeFromJsonNonNull(json['createdAt']),
      updatedAt: _dateTimeFromJson(json['updatedAt']),
      trashedAt: _dateTimeFromJson(json['trashedAt']),
    );

Map<String, dynamic> _$$UserPlanSummaryImplToJson(
        _$UserPlanSummaryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'ownerId': instance.ownerId,
      'userId': instance.userId,
      'planId': instance.planId,
      'userIds': instance.userIds,
      'userPhotoURLs': instance.userPhotoURLs,
      'owner': instance.owner,
      'writer': instance.writer,
      'reader': instance.reader,
      'pinned': instance.pinned,
      'archived': instance.archived,
      'trashed': instance.trashed,
      'order': instance.order,
      'tags': instance.tags,
      'createdAt': _dateTimeToJsonNonNull(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
      'trashedAt': _dateTimeToJson(instance.trashedAt),
    };
