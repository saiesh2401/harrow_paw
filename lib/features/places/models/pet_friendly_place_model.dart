import 'package:json_annotation/json_annotation.dart';

part 'pet_friendly_place_model.g.dart';

enum PlaceType { restaurant, supermarket }

@JsonSerializable()
class PetFriendlyPlace {
  final String id;
  final String name;
  final PlaceType type;
  final String address;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviewCount;
  final String phone;
  final List<String> amenities;
  final String description;
  final String imageUrl;
  final bool outdoorSeating;
  final bool petMenu;
  final String openingHours;

  PetFriendlyPlace({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviewCount,
    required this.phone,
    required this.amenities,
    required this.description,
    required this.imageUrl,
    required this.outdoorSeating,
    required this.petMenu,
    required this.openingHours,
  });

  factory PetFriendlyPlace.fromJson(Map<String, dynamic> json) =>
      _$PetFriendlyPlaceFromJson(json);
  Map<String, dynamic> toJson() => _$PetFriendlyPlaceToJson(this);

  String get typeText =>
      type == PlaceType.restaurant ? 'Restaurant' : 'Supermarket';

  double get distance => 2.5; // Mock distance in km
}
