import '../models/pet_model.dart';

class MockPetData {
  static List<Pet> getPets() {
    return [
      Pet(
        id: '1',
        name: 'Max',
        species: PetSpecies.dog,
        breed: 'Golden Retriever',
        ageMonths: 18,
        gender: PetGender.male,
        size: PetSize.large,
        description:
            'Friendly and energetic golden retriever. Great with kids and loves to play fetch. Well-trained and obedient.',
        location: 'Delhi Animal Shelter',
        imageUrls: [
          'https://images.unsplash.com/photo-1633722715463-d30f4f325e24?w=400',
        ],
        vaccinated: true,
        neutered: true,
        healthStatus: 'Excellent',
        ngoName: 'Paws Foundation',
        contactPhone: '+91 98765 43210',
      ),
      Pet(
        id: '2',
        name: 'Luna',
        species: PetSpecies.cat,
        breed: 'Persian',
        ageMonths: 8,
        gender: PetGender.female,
        size: PetSize.small,
        description:
            'Beautiful Persian cat with soft fur. Very calm and loves to cuddle. Perfect for apartment living.',
        location: 'Mumbai Pet Rescue',
        imageUrls: [
          'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400',
        ],
        vaccinated: true,
        neutered: false,
        healthStatus: 'Good',
        ngoName: 'Feline Friends',
        contactPhone: '+91 98765 43211',
      ),
      Pet(
        id: '3',
        name: 'Buddy',
        species: PetSpecies.dog,
        breed: 'Labrador',
        ageMonths: 24,
        gender: PetGender.male,
        size: PetSize.large,
        description:
            'Loyal and loving Labrador. Excellent family dog, good with children and other pets.',
        location: 'Bangalore Animal Care',
        imageUrls: [
          'https://images.unsplash.com/photo-1587300003388-59208cc962cb?w=400',
        ],
        vaccinated: true,
        neutered: true,
        healthStatus: 'Excellent',
        ngoName: 'Happy Tails',
        contactPhone: '+91 98765 43212',
      ),
      Pet(
        id: '4',
        name: 'Whiskers',
        species: PetSpecies.cat,
        breed: 'Siamese',
        ageMonths: 6,
        gender: PetGender.male,
        size: PetSize.small,
        description:
            'Playful Siamese kitten. Very active and loves attention. Great personality.',
        location: 'Pune Pet Haven',
        imageUrls: [
          'https://images.unsplash.com/photo-1513360371669-4adf3dd7dff8?w=400',
        ],
        vaccinated: true,
        neutered: false,
        healthStatus: 'Excellent',
        ngoName: 'Cat Lovers Society',
        contactPhone: '+91 98765 43213',
      ),
      Pet(
        id: '5',
        name: 'Rocky',
        species: PetSpecies.dog,
        breed: 'German Shepherd',
        ageMonths: 36,
        gender: PetGender.male,
        size: PetSize.large,
        description:
            'Protective and intelligent German Shepherd. Well-trained guard dog, loyal companion.',
        location: 'Hyderabad Rescue Center',
        imageUrls: [
          'https://images.unsplash.com/photo-1568572933382-74d440642117?w=400',
        ],
        vaccinated: true,
        neutered: true,
        healthStatus: 'Good',
        ngoName: 'Guardian Angels',
        contactPhone: '+91 98765 43214',
      ),
      Pet(
        id: '6',
        name: 'Bella',
        species: PetSpecies.dog,
        breed: 'Beagle',
        ageMonths: 12,
        gender: PetGender.female,
        size: PetSize.medium,
        description:
            'Sweet and gentle Beagle. Loves long walks and playing outdoors. Very friendly.',
        location: 'Chennai Animal Welfare',
        imageUrls: [
          'https://images.unsplash.com/photo-1505628346881-b72b27e84530?w=400',
        ],
        vaccinated: true,
        neutered: true,
        healthStatus: 'Excellent',
        ngoName: 'Beagle Rescue',
        contactPhone: '+91 98765 43215',
      ),
    ];
  }
}
