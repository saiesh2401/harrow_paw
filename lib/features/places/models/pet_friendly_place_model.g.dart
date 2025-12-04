// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_friendly_place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PetFriendlyPlace _$PetFriendlyPlaceFromJson(Map<String, dynamic> json) =>
    PetFriendlyPlace(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$PlaceTypeEnumMap, json['type']),
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      reviewCount: (json['reviewCount'] as num).toInt(),
      phone: json['phone'] as String,
      amenities: (json['amenities'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      outdoorSeating: json['outdoorSeating'] as bool,
      petMenu: json['petMenu'] as bool,
      openingHours: json['openingHours'] as String,
    );

Map<String, dynamic> _$PetFriendlyPlaceToJson(PetFriendlyPlace instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$PlaceTypeEnumMap[instance.type]!,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'phone': instance.phone,
      'amenities': instance.amenities,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'outdoorSeating': instance.outdoorSeating,
      'petMenu': instance.petMenu,
      'openingHours': instance.openingHours,
    };

const _$PlaceTypeEnumMap = {
  PlaceType.restaurant: 'restaurant',
  PlaceType.supermarket: 'supermarket',
};
