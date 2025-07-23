// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_users.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MyUsersImpl _$$MyUsersImplFromJson(Map<String, dynamic> json) =>
    _$MyUsersImpl(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      photoURL: json['photoURL'] as String,
      planIds:
          (json['planIds'] as List<dynamic>).map((e) => e as String).toList(),
      planCount: (json['planCount'] as num).toInt(),
      createdAt: _dateTimeFromJsonNonNull(json['createdAt']),
      updatedAt: _dateTimeFromJsonNonNull(json['updatedAt']),
      lastLogin: _dateTimeFromJsonNonNull(json['lastLogin']),
    );

Map<String, dynamic> _$$MyUsersImplToJson(_$MyUsersImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoURL': instance.photoURL,
      'planIds': instance.planIds,
      'planCount': instance.planCount,
      'createdAt': _dateTimeToJsonNonNull(instance.createdAt),
      'updatedAt': _dateTimeToJsonNonNull(instance.updatedAt),
      'lastLogin': _dateTimeToJsonNonNull(instance.lastLogin),
    };
