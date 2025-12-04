import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/core/providers/user_provider.dart';
import 'package:harrowpaw/shared/widgets/custom_button.dart';
import 'package:harrowpaw/shared/widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleResetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.sendPasswordResetEmail(
      _emailController.text.trim(),
    );

    if (!mounted) return;

    setState(() => _isLoading = false);

    if (success) {
      setState(() => _emailSent = true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            userProvider.errorMessage ?? 'Failed to send reset email',
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),

                // Icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.lock_reset,
                    size: 50,
                    color: AppColors.white,
                  ),
                ).animate().scale(curve: Curves.elasticOut).fadeIn(),

                const SizedBox(height: 32),

                // Title
                Text(
                  _emailSent ? 'Check Your Email' : 'Forgot Password?',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn().slideY(begin: 0.3, end: 0),

                const SizedBox(height: 16),

                // Description
                Text(
                      _emailSent
                          ? 'We\'ve sent a password reset link to ${_emailController.text}. Please check your email and follow the instructions.'
                          : 'Enter your email address and we\'ll send you a link to reset your password.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey600,
                      ),
                      textAlign: TextAlign.center,
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 100))
                    .slideY(begin: 0.3, end: 0),

                const SizedBox(height: 48),

                if (!_emailSent) ...[
                  // Email field
                  CustomTextField(
                        controller: _emailController,
                        hintText: 'Email',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      )
                      .animate()
                      .fadeIn(delay: const Duration(milliseconds: 200))
                      .slideX(begin: -0.2, end: 0),

                  const SizedBox(height: 32),

                  // Reset button
                  GradientButton(
                        text: 'Send Reset Link',
                        onPressed: _handleResetPassword,
                        isLoading: _isLoading,
                        width: double.infinity,
                      )
                      .animate()
                      .fadeIn(delay: const Duration(milliseconds: 300))
                      .slideY(begin: 0.2, end: 0),
                ] else ...[
                  // Success icon
                  const Icon(
                        Icons.check_circle_outline,
                        size: 80,
                        color: AppColors.success,
                      )
                      .animate()
                      .scale(
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.elasticOut,
                      )
                      .fadeIn(),

                  const SizedBox(height: 32),

                  // Back to login button
                  GradientButton(
                    text: 'Back to Login',
                    onPressed: () => context.pop(),
                    width: double.infinity,
                  ).animate().fadeIn().slideY(begin: 0.2, end: 0),
                ],

                const SizedBox(height: 24),

                // Back to login link
                if (!_emailSent)
                  TextButton(
                    onPressed: () => context.pop(),
                    child: const Text('Back to Login'),
                  ).animate().fadeIn(delay: const Duration(milliseconds: 400)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
