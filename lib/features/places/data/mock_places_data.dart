import '../models/pet_friendly_place_model.dart';

class MockPlacesData {
  static List<PetFriendlyPlace> getRestaurants() {
    return [
      PetFriendlyPlace(
        id: '1',
        name: 'The Barking Cafe',
        type: PlaceType.restaurant,
        address: 'Hauz Khas Village, New Delhi',
        latitude: 28.5494,
        longitude: 77.1960,
        rating: 4.5,
        reviewCount: 234,
        phone: '+91 11 4567 8901',
        amenities: ['Outdoor Seating', 'Pet Menu', 'Water Bowls', 'Pet Treats'],
        description:
            'A cozy cafe with a dedicated pet-friendly outdoor area. Serves special treats for your furry friends!',
        imageUrl:
            'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=400',
        outdoorSeating: true,
        petMenu: true,
        openingHours: '9:00 AM - 10:00 PM',
      ),
      PetFriendlyPlace(
        id: '2',
        name: 'Paws & Coffee',
        type: PlaceType.restaurant,
        address: 'Bandra West, Mumbai',
        latitude: 19.0596,
        longitude: 72.8295,
        rating: 4.7,
        reviewCount: 456,
        phone: '+91 22 2345 6789',
        amenities: ['Outdoor Seating', 'Pet Menu', 'Play Area', 'Grooming'],
        description:
            'Pet cafe with play area and grooming services. Perfect for a day out with your pet!',
        imageUrl:
            'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400',
        outdoorSeating: true,
        petMenu: true,
        openingHours: '8:00 AM - 11:00 PM',
      ),
      PetFriendlyPlace(
        id: '3',
        name: 'Tail Waggers Bistro',
        type: PlaceType.restaurant,
        address: 'Koramangala, Bangalore',
        latitude: 12.9352,
        longitude: 77.6245,
        rating: 4.3,
        reviewCount: 189,
        phone: '+91 80 1234 5678',
        amenities: ['Outdoor Seating', 'Water Bowls', 'Pet Parking'],
        description:
            'Family-friendly restaurant with spacious outdoor seating for pets.',
        imageUrl:
            'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400',
        outdoorSeating: true,
        petMenu: false,
        openingHours: '11:00 AM - 11:00 PM',
      ),
    ];
  }

  static List<PetFriendlyPlace> getSupermarkets() {
    return [
      PetFriendlyPlace(
        id: '4',
        name: 'Pet Paradise Mart',
        type: PlaceType.supermarket,
        address: 'Sector 18, Noida',
        latitude: 28.5677,
        longitude: 77.3240,
        rating: 4.6,
        reviewCount: 567,
        phone: '+91 120 4567 890',
        amenities: [
          'Pet Section',
          'Vet Consultation',
          'Grooming Products',
          'Pet Food',
        ],
        description:
            'Complete pet supplies supermarket with vet consultation services.',
        imageUrl:
            'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=400',
        outdoorSeating: false,
        petMenu: false,
        openingHours: '9:00 AM - 9:00 PM',
      ),
      PetFriendlyPlace(
        id: '5',
        name: 'Furry Friends Superstore',
        type: PlaceType.supermarket,
        address: 'Andheri East, Mumbai',
        latitude: 19.1136,
        longitude: 72.8697,
        rating: 4.4,
        reviewCount: 342,
        phone: '+91 22 6789 0123',
        amenities: ['Pet Section', 'Toys', 'Accessories', 'Pet Food', 'Treats'],
        description:
            'Large pet supplies section with everything your pet needs.',
        imageUrl:
            'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=400',
        outdoorSeating: false,
        petMenu: false,
        openingHours: '10:00 AM - 10:00 PM',
      ),
      PetFriendlyPlace(
        id: '6',
        name: 'Pet Essentials Plus',
        type: PlaceType.supermarket,
        address: 'Whitefield, Bangalore',
        latitude: 12.9698,
        longitude: 77.7499,
        rating: 4.5,
        reviewCount: 423,
        phone: '+91 80 9876 5432',
        amenities: [
          'Pet Section',
          'Pet Food',
          'Health Products',
          'Training Supplies',
        ],
        description:
            'Comprehensive pet care products and premium pet food brands.',
        imageUrl:
            'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=400',
        outdoorSeating: false,
        petMenu: false,
        openingHours: '9:00 AM - 10:00 PM',
      ),
    ];
  }

  static List<PetFriendlyPlace> getAllPlaces() {
    return [...getRestaurants(), ...getSupermarkets()];
  }
}
