// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rescue_case_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RescueCase _$RescueCaseFromJson(Map<String, dynamic> json) => RescueCase(
  id: json['id'] as String,
  reporterName: json['reporterName'] as String,
  reporterPhone: json['reporterPhone'] as String,
  animalType: $enumDecode(_$AnimalTypeEnumMap, json['animalType']),
  description: json['description'] as String,
  location: json['location'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  status: $enumDecode(_$RescueStatusEnumMap, json['status']),
  reportedAt: DateTime.parse(json['reportedAt'] as String),
  imageUrl: json['imageUrl'] as String?,
  assignedTo: json['assignedTo'] as String?,
  completedAt: json['completedAt'] == null
      ? null
      : DateTime.parse(json['completedAt'] as String),
);

Map<String, dynamic> _$RescueCaseToJson(RescueCase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reporterName': instance.reporterName,
      'reporterPhone': instance.reporterPhone,
      'animalType': _$AnimalTypeEnumMap[instance.animalType]!,
      'description': instance.description,
      'location': instance.location,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'status': _$RescueStatusEnumMap[instance.status]!,
      'reportedAt': instance.reportedAt.toIso8601String(),
      'imageUrl': instance.imageUrl,
      'assignedTo': instance.assignedTo,
      'completedAt': instance.completedAt?.toIso8601String(),
    };

const _$AnimalTypeEnumMap = {
  AnimalType.dog: 'dog',
  AnimalType.cat: 'cat',
  AnimalType.bird: 'bird',
  AnimalType.other: 'other',
};

const _$RescueStatusEnumMap = {
  RescueStatus.pending: 'pending',
  RescueStatus.inProgress: 'inProgress',
  RescueStatus.completed: 'completed',
  RescueStatus.cancelled: 'cancelled',
};
