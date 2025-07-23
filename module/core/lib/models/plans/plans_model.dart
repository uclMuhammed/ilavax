import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'plans_model.freezed.dart';
part 'plans_model.g.dart';

@freezed
class Plans with _$Plans {
  const factory Plans({
    required String id,
    required String title,
    required String ownerId,
    required List<String> userIds,
    required Map<String, String> userPhotoURLs,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson) required DateTime? createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime? updatedAt,
  }) = _Plans;

  factory Plans.fromJson(Map<String, dynamic> json) => _$PlansFromJson(json);

  factory Plans.empty() => Plans(
        id: '',
        title: '',
        ownerId: '',
        userIds: [],
        userPhotoURLs: {},
        createdAt: null,
        updatedAt: null,
      );
}

extension PlanExtension on Plans {
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'title': title,
      'ownerId': ownerId,
      'userIds': userIds,
      'userPhotoURLs': userPhotoURLs,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

DateTime? _dateTimeFromJson(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is String) return DateTime.parse(value);
  if (value is DateTime) return value;
  return null;
}

String? _dateTimeToJson(DateTime? date) => date?.toIso8601String();
