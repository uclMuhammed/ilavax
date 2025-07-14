// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'block_check_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BlocCheckListImpl _$$BlocCheckListImplFromJson(Map<String, dynamic> json) =>
    _$BlocCheckListImpl(
      id: json['id'] as String,
      content: json['content'] as String,
      order: (json['order'] as num).toInt(),
      isCompleted: json['isCompleted'] as bool,
      completedAt: _dateTimeFromJson(json['completedAt']),
      createdAt: _dateTimeFromJsonNonNull(json['createdAt']),
      updatedAt: _dateTimeFromJson(json['updatedAt']),
      deletedAt: _dateTimeFromJson(json['deletedAt']),
    );

Map<String, dynamic> _$$BlocCheckListImplToJson(_$BlocCheckListImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'order': instance.order,
      'isCompleted': instance.isCompleted,
      'completedAt': _dateTimeToJson(instance.completedAt),
      'createdAt': _dateTimeToJson(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
      'deletedAt': _dateTimeToJson(instance.deletedAt),
    };
