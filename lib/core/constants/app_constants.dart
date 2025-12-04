/// App-wide constants for HarrowPaws
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'HarrowPaws';
  static const String appTagline = 'AI-Powered Animal Rescue & Pet Care';
  static const String appVersion = '1.0.0';

  // API Configuration (Update with your backend URL)
  static const String baseUrl = 'https://api.harrowpaws.com';
  static const String apiVersion = 'v1';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserId = 'user_id';
  static const String keyUserType = 'user_type';
  static const String keyThemeMode = 'theme_mode';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyUserProfile = 'user_profile';

  // User Types
  static const String userTypePetOwner = 'pet_owner';
  static const String userTypeRescuer = 'rescuer';
  static const String userTypeNGO = 'ngo';
  static const String userTypeServiceProvider = 'service_provider';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;

  // Image Configuration
  static const int maxImageSizeMB = 5;
  static const int imageQuality = 85;
  static const List<String> allowedImageFormats = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];

  // Map Configuration
  static const double defaultMapZoom = 14.0;
  static const double defaultLatitude = 28.6139; // Delhi, India (default)
  static const double defaultLongitude = 77.2090;

  // Rescue Priority Levels
  static const String priorityCritical = 'critical';
  static const String priorityHigh = 'high';
  static const String priorityMedium = 'medium';
  static const String priorityLow = 'low';

  // Animal Species
  static const List<String> animalSpecies = [
    'Dog',
    'Cat',
    'Bird',
    'Rabbit',
    'Hamster',
    'Guinea Pig',
    'Fish',
    'Turtle',
    'Other',
  ];

  // Service Categories
  static const List<String> serviceCategories = [
    'Veterinary',
    'Grooming',
    'Boarding',
    'Training',
    'Pet Taxi',
  ];

  // Product Categories
  static const List<String> productCategories = [
    'Food',
    'Toys',
    'Medicines',
    'Accessories',
    'Grooming Products',
  ];

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Debounce Durations
  static const Duration searchDebounce = Duration(milliseconds: 500);
  static const Duration typingDebounce = Duration(milliseconds: 300);

  // Cache Durations
  static const Duration shortCache = Duration(minutes: 5);
  static const Duration mediumCache = Duration(hours: 1);
  static const Duration longCache = Duration(days: 1);

  // Validation
  static const int minPasswordLength = 8;
  static const int maxBioLength = 500;
  static const int maxPostLength = 2000;

  // Error Messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork =
      'No internet connection. Please check your network.';
  static const String errorTimeout = 'Request timeout. Please try again.';
  static const String errorUnauthorized =
      'Session expired. Please login again.';
  static const String errorNotFound = 'Resource not found.';
  static const String errorServerError =
      'Server error. Please try again later.';

  // Success Messages
  static const String successLogin = 'Login successful!';
  static const String successRegister = 'Registration successful!';
  static const String successRescueReport =
      'Rescue report submitted successfully!';
  static const String successAdoptionApplication =
      'Adoption application submitted!';
  static const String successBooking = 'Booking confirmed!';
  static const String successOrderPlaced = 'Order placed successfully!';
}
