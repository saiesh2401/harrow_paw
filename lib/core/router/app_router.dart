import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:harrowpaw/features/auth/presentation/screens/splash_screen.dart';
import 'package:harrowpaw/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:harrowpaw/features/auth/presentation/screens/login_screen.dart';
import 'package:harrowpaw/features/auth/presentation/screens/register_screen.dart';
import 'package:harrowpaw/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:harrowpaw/features/home/presentation/screens/main_screen.dart';

// Route paths
class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String rescue = '/home/rescue';
  static const String reportAnimal = '/rescue/report';
  static const String rescueDetail = '/rescue/:id';
  static const String adoption = '/home/adoption';
  static const String petDetail = '/adoption/:id';
  static const String matchingQuiz = '/adoption/quiz';
  static const String services = '/home/services';
  static const String serviceCategory = '/services/:category';
  static const String serviceProviderDetail = '/services/provider/:id';
  static const String booking = '/services/booking/:providerId';
  static const String store = '/home/store';
  static const String productDetail = '/store/product/:id';
  static const String cart = '/store/cart';
  static const String checkout = '/store/checkout';
  static const String community = '/home/community';
  static const String createPost = '/community/create';
  static const String userProfile = '/community/user/:id';
  static const String aiChat = '/ai-chat';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String healthDashboard = '/health';
}

// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // Splash Screen
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      // Onboarding
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Authentication
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Main App with Bottom Navigation
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const MainScreen(),
      ),

      // Rescue Network
      GoRoute(
        path: AppRoutes.reportAnimal,
        builder: (context, state) => const ReportAnimalScreen(),
      ),
      GoRoute(
        path: AppRoutes.rescueDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return RescueDetailScreen(rescueId: id);
        },
      ),

      // Adoption
      GoRoute(
        path: AppRoutes.petDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PetDetailScreen(petId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.matchingQuiz,
        builder: (context, state) => const MatchingQuizScreen(),
      ),

      // Services
      GoRoute(
        path: AppRoutes.serviceCategory,
        builder: (context, state) {
          final category = state.pathParameters['category']!;
          return ServiceCategoryScreen(category: category);
        },
      ),
      GoRoute(
        path: AppRoutes.serviceProviderDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ServiceProviderDetailScreen(providerId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.booking,
        builder: (context, state) {
          final providerId = state.pathParameters['providerId']!;
          return BookingScreen(providerId: providerId);
        },
      ),

      // Store
      GoRoute(
        path: AppRoutes.productDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ProductDetailScreen(productId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.cart,
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        builder: (context, state) => const CheckoutScreen(),
      ),

      // Community
      GoRoute(
        path: AppRoutes.createPost,
        builder: (context, state) => const CreatePostScreen(),
      ),
      GoRoute(
        path: AppRoutes.userProfile,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return UserProfileScreen(userId: id);
        },
      ),

      // AI Chat
      GoRoute(
        path: AppRoutes.aiChat,
        builder: (context, state) => const AIChatScreen(),
      ),

      // Profile & Settings
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),

      // Health Dashboard
      GoRoute(
        path: AppRoutes.healthDashboard,
        builder: (context, state) => const HealthDashboardScreen(),
      ),
    ],
    errorBuilder: (context, state) => const ErrorScreen(),
  );
});

// Placeholder screens (to be implemented)

class ReportAnimalScreen extends StatelessWidget {
  const ReportAnimalScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Report Animal')));
}

class RescueDetailScreen extends StatelessWidget {
  final String rescueId;
  const RescueDetailScreen({super.key, required this.rescueId});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Rescue Detail: $rescueId')));
}

class PetDetailScreen extends StatelessWidget {
  final String petId;
  const PetDetailScreen({super.key, required this.petId});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Pet Detail: $petId')));
}

class MatchingQuizScreen extends StatelessWidget {
  const MatchingQuizScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Matching Quiz')));
}

class ServiceCategoryScreen extends StatelessWidget {
  final String category;
  const ServiceCategoryScreen({super.key, required this.category});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Service: $category')));
}

class ServiceProviderDetailScreen extends StatelessWidget {
  final String providerId;
  const ServiceProviderDetailScreen({super.key, required this.providerId});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Provider: $providerId')));
}

class BookingScreen extends StatelessWidget {
  final String providerId;
  const BookingScreen({super.key, required this.providerId});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Booking: $providerId')));
}

class ProductDetailScreen extends StatelessWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('Product: $productId')));
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Cart')));
}

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Checkout')));
}

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Create Post')));
}

class UserProfileScreen extends StatelessWidget {
  final String userId;
  const UserProfileScreen({super.key, required this.userId});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('User: $userId')));
}

class AIChatScreen extends StatelessWidget {
  const AIChatScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('AI Chat')));
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Profile')));
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Settings')));
}

class HealthDashboardScreen extends StatelessWidget {
  const HealthDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Health Dashboard')));
}

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Error 404')));
}
