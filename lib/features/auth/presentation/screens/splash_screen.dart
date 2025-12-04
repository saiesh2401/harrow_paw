import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/core/router/app_router.dart';
import 'package:harrowpaw/core/providers/user_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    // Simulate initialization and data loading
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final userProvider = context.read<UserProvider>();

    // Check onboarding and login status
    if (!userProvider.isOnboardingComplete) {
      // First time user - show onboarding
      context.go(AppRoutes.onboarding);
    } else if (!userProvider.isLoggedIn) {
      // Onboarding complete but not logged in - show login
      context.go(AppRoutes.login);
    } else {
      // User is logged in - go to home
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary,
              AppColors.primaryLight,
              AppColors.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Logo with animation
              Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.pets,
                      size: 80,
                      color: AppColors.primary,
                    ),
                  )
                  .animate()
                  .scale(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.elasticOut,
                  )
                  .fadeIn(duration: const Duration(milliseconds: 400)),

              const SizedBox(height: 32),

              // App Name
              const Text(
                    'HarrowPaws',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                      letterSpacing: 1.2,
                    ),
                  )
                  .animate()
                  .fadeIn(
                    delay: const Duration(milliseconds: 300),
                    duration: const Duration(milliseconds: 600),
                  )
                  .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),

              const SizedBox(height: 12),

              // Tagline
              const Text(
                    'AI-Powered Animal Rescue & Pet Care',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.white,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  )
                  .animate()
                  .fadeIn(
                    delay: const Duration(milliseconds: 600),
                    duration: const Duration(milliseconds: 600),
                  )
                  .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),

              const Spacer(),

              // Loading indicator
              const SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.white,
                      ),
                    ),
                  )
                  .animate(onPlay: (controller) => controller.repeat())
                  .fadeIn(
                    delay: const Duration(milliseconds: 900),
                    duration: const Duration(milliseconds: 400),
                  ),

              const SizedBox(height: 20),

              // Loading text
              const Text(
                    'Initializing AI Systems...',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  )
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .fadeIn(delay: const Duration(milliseconds: 1000))
                  .then()
                  .fadeOut(delay: const Duration(milliseconds: 1000)),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
