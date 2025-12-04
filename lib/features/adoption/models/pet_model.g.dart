// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pet _$PetFromJson(Map<String, dynamic> json) => Pet(
  id: json['id'] as String,
  name: json['name'] as String,
  species: $enumDecode(_$PetSpeciesEnumMap, json['species']),
  breed: json['breed'] as String,
  ageMonths: (json['ageMonths'] as num).toInt(),
  gender: $enumDecode(_$PetGenderEnumMap, json['gender']),
  size: $enumDecode(_$PetSizeEnumMap, json['size']),
  description: json['description'] as String,
  location: json['location'] as String,
  imageUrls: (json['imageUrls'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  vaccinated: json['vaccinated'] as bool,
  neutered: json['neutered'] as bool,
  healthStatus: json['healthStatus'] as String,
  ngoName: json['ngoName'] as String,
  contactPhone: json['contactPhone'] as String,
);

Map<String, dynamic> _$PetToJson(Pet instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'species': _$PetSpeciesEnumMap[instance.species]!,
  'breed': instance.breed,
  'ageMonths': instance.ageMonths,
  'gender': _$PetGenderEnumMap[instance.gender]!,
  'size': _$PetSizeEnumMap[instance.size]!,
  'description': instance.description,
  'location': instance.location,
  'imageUrls': instance.imageUrls,
  'vaccinated': instance.vaccinated,
  'neutered': instance.neutered,
  'healthStatus': instance.healthStatus,
  'ngoName': instance.ngoName,
  'contactPhone': instance.contactPhone,
};

const _$PetSpeciesEnumMap = {
  PetSpecies.dog: 'dog',
  PetSpecies.cat: 'cat',
  PetSpecies.bird: 'bird',
  PetSpecies.rabbit: 'rabbit',
  PetSpecies.other: 'other',
};

const _$PetGenderEnumMap = {PetGender.male: 'male', PetGender.female: 'female'};

const _$PetSizeEnumMap = {
  PetSize.small: 'small',
  PetSize.medium: 'medium',
  PetSize.large: 'large',
};
