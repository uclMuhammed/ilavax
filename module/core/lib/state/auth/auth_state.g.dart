// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignIn _$SignInFromJson(Map<String, dynamic> json) => _SignIn(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$SignInToJson(_SignIn instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };

_SignUp _$SignUpFromJson(Map<String, dynamic> json) => _SignUp(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$SignUpToJson(_SignUp instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };

_SignOut _$SignOutFromJson(Map<String, dynamic> json) => _SignOut(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$SignOutToJson(_SignOut instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };

_Reload _$ReloadFromJson(Map<String, dynamic> json) => _Reload(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$ReloadToJson(_Reload instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };

_Verify _$VerifyFromJson(Map<String, dynamic> json) => _Verify(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$VerifyToJson(_Verify instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };

_Reset _$ResetFromJson(Map<String, dynamic> json) => _Reset(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$ResetToJson(_Reset instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };

_Initial _$InitialFromJson(Map<String, dynamic> json) => _Initial(
      isLoading: json['isLoading'] as bool? ?? false,
      user:
          const UserConverter().fromJson(json['user'] as Map<String, dynamic>?),
      isSuccess: json['isSuccess'] as bool? ?? false,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$InitialToJson(_Initial instance) => <String, dynamic>{
      'isLoading': instance.isLoading,
      'user': const UserConverter().toJson(instance.user),
      'isSuccess': instance.isSuccess,
      'runtimeType': instance.$type,
    };
