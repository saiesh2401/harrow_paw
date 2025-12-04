import 'package:json_annotation/json_annotation.dart';

part 'rescue_case_model.g.dart';

enum RescueStatus { pending, inProgress, completed, cancelled }

enum AnimalType { dog, cat, bird, other }

@JsonSerializable()
class RescueCase {
  final String id;
  final String reporterName;
  final String reporterPhone;
  final AnimalType animalType;
  final String description;
  final String location;
  final double latitude;
  final double longitude;
  final RescueStatus status;
  final DateTime reportedAt;
  final String? imageUrl;
  final String? assignedTo;
  final DateTime? completedAt;

  RescueCase({
    required this.id,
    required this.reporterName,
    required this.reporterPhone,
    required this.animalType,
    required this.description,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.reportedAt,
    this.imageUrl,
    this.assignedTo,
    this.completedAt,
  });

  factory RescueCase.fromJson(Map<String, dynamic> json) =>
      _$RescueCaseFromJson(json);

  Map<String, dynamic> toJson() => _$RescueCaseToJson(this);

  String get statusText {
    switch (status) {
      case RescueStatus.pending:
        return 'Pending';
      case RescueStatus.inProgress:
        return 'In Progress';
      case RescueStatus.completed:
        return 'Completed';
      case RescueStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get animalTypeText {
    switch (animalType) {
      case AnimalType.dog:
        return 'Dog';
      case AnimalType.cat:
        return 'Cat';
      case AnimalType.bird:
        return 'Bird';
      case AnimalType.other:
        return 'Other';
    }
  }
}
