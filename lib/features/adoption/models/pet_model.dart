import 'package:json_annotation/json_annotation.dart';

part 'pet_model.g.dart';

enum PetSpecies { dog, cat, bird, rabbit, other }

enum PetGender { male, female }

enum PetSize { small, medium, large }

@JsonSerializable()
class Pet {
  final String id;
  final String name;
  final PetSpecies species;
  final String breed;
  final int ageMonths;
  final PetGender gender;
  final PetSize size;
  final String description;
  final String location;
  final List<String> imageUrls;
  final bool vaccinated;
  final bool neutered;
  final String healthStatus;
  final String ngoName;
  final String contactPhone;

  Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.gender,
    required this.size,
    required this.description,
    required this.location,
    required this.imageUrls,
    required this.vaccinated,
    required this.neutered,
    required this.healthStatus,
    required this.ngoName,
    required this.contactPhone,
  });

  factory Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);
  Map<String, dynamic> toJson() => _$PetToJson(this);

  String get ageText {
    if (ageMonths < 12) {
      return '$ageMonths months';
    } else {
      final years = ageMonths ~/ 12;
      final months = ageMonths % 12;
      if (months == 0) {
        return '$years ${years == 1 ? "year" : "years"}';
      }
      return '$years ${years == 1 ? "year" : "years"} $months months';
    }
  }

  String get speciesText {
    switch (species) {
      case PetSpecies.dog:
        return 'Dog';
      case PetSpecies.cat:
        return 'Cat';
      case PetSpecies.bird:
        return 'Bird';
      case PetSpecies.rabbit:
        return 'Rabbit';
      case PetSpecies.other:
        return 'Other';
    }
  }
}
