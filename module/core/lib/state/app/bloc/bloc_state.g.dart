// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bloc_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Initial _$InitialFromJson(Map<String, dynamic> json) => _Initial(
      isLoading: json['isLoading'] as bool? ?? false,
      isSuccess: json['isSuccess'] as bool? ?? false,
      bloc: (json['bloc'] as List<dynamic>?)
              ?.map((e) => Bloc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$InitialToJson(_Initial instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'isSuccess': instance.isSuccess,
      'bloc': instance.bloc,
      'runtimeType': instance.$type,
    };

_Get _$GetFromJson(Map<String, dynamic> json) => _Get(
      isLoading: json['isLoading'] as bool? ?? false,
      isSuccess: json['isSuccess'] as bool? ?? false,
      bloc: (json['bloc'] as List<dynamic>?)
              ?.map((e) => Bloc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$GetToJson(_Get instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'isSuccess': instance.isSuccess,
      'bloc': instance.bloc,
      'runtimeType': instance.$type,
    };

_GetById _$GetByIdFromJson(Map<String, dynamic> json) => _GetById(
      isLoading: json['isLoading'] as bool? ?? false,
      isSuccess: json['isSuccess'] as bool? ?? false,
      bloc: (json['bloc'] as List<dynamic>?)
              ?.map((e) => Bloc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$GetByIdToJson(_GetById instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'isSuccess': instance.isSuccess,
      'bloc': instance.bloc,
      'runtimeType': instance.$type,
    };

_Create _$CreateFromJson(Map<String, dynamic> json) => _Create(
      isLoading: json['isLoading'] as bool? ?? false,
      isSuccess: json['isSuccess'] as bool? ?? false,
      bloc: (json['bloc'] as List<dynamic>?)
              ?.map((e) => Bloc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$CreateToJson(_Create instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'isSuccess': instance.isSuccess,
      'bloc': instance.bloc,
      'runtimeType': instance.$type,
    };

_Update _$UpdateFromJson(Map<String, dynamic> json) => _Update(
      isLoading: json['isLoading'] as bool? ?? false,
      isSuccess: json['isSuccess'] as bool? ?? false,
      bloc: (json['bloc'] as List<dynamic>?)
              ?.map((e) => Bloc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$UpdateToJson(_Update instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'isSuccess': instance.isSuccess,
      'bloc': instance.bloc,
      'runtimeType': instance.$type,
    };

_Delete _$DeleteFromJson(Map<String, dynamic> json) => _Delete(
      isLoading: json['isLoading'] as bool? ?? false,
      isSuccess: json['isSuccess'] as bool? ?? false,
      bloc: (json['bloc'] as List<dynamic>?)
              ?.map((e) => Bloc.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$DeleteToJson(_Delete instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'isSuccess': instance.isSuccess,
      'bloc': instance.bloc,
      'runtimeType': instance.$type,
    };
