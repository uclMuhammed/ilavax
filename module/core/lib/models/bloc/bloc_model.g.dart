// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bloc_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BlocListImpl _$$BlocListImplFromJson(Map<String, dynamic> json) =>
    _$BlocListImpl(
      id: json['id'] as String,
      title: json['title'] as String?,
      contentList: (json['contentList'] as List<dynamic>)
          .map((e) => BlocCheckListModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      messages: (json['messages'] as List<dynamic>)
          .map((e) => Messages.fromJson(e as Map<String, dynamic>))
          .toList(),
      isCompleted: json['isCompleted'] as bool,
      order: (json['order'] as num).toInt(),
      createdAt: _dateTimeFromJsonNonNull(json['createdAt']),
      updatedAt: _dateTimeFromJsonNonNull(json['updatedAt']),
      completedAt: _dateTimeFromJson(json['completedAt']),
    );

Map<String, dynamic> _$$BlocListImplToJson(_$BlocListImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'contentList': instance.contentList,
      'messages': instance.messages,
      'isCompleted': instance.isCompleted,
      'order': instance.order,
      'createdAt': _dateTimeToJson(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
      'completedAt': _dateTimeToJson(instance.completedAt),
    };
