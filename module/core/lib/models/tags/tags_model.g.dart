// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tags_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TagsModelImpl _$$TagsModelImplFromJson(Map<String, dynamic> json) =>
    _$TagsModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      color: json['color'] as String,
      order: (json['order'] as num).toInt(),
      createdAt: _dateTimeFromJsonNonNull(json['createdAt']),
      updatedAt: _dateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$TagsModelImplToJson(_$TagsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
      'order': instance.order,
      'createdAt': _dateTimeToJsonNonNull(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
    };
