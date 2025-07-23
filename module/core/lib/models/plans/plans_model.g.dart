// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plans_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlansImpl _$$PlansImplFromJson(Map<String, dynamic> json) => _$PlansImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      ownerId: json['ownerId'] as String,
      userIds:
          (json['userIds'] as List<dynamic>).map((e) => e as String).toList(),
      userPhotoURLs: Map<String, String>.from(json['userPhotoURLs'] as Map),
      createdAt: _dateTimeFromJson(json['createdAt']),
      updatedAt: _dateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$PlansImplToJson(_$PlansImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'ownerId': instance.ownerId,
      'userIds': instance.userIds,
      'userPhotoURLs': instance.userPhotoURLs,
      'createdAt': _dateTimeFromJson(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
    };
