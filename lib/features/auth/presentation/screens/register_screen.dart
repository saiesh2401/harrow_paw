import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/core/router/app_router.dart';
import 'package:harrowpaw/core/constants/app_constants.dart';
import 'package:harrowpaw/core/providers/user_provider.dart';
import 'package:harrowpaw/shared/widgets/custom_button.dart';
import 'package:harrowpaw/shared/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  String _selectedUserType = AppConstants.userTypePetOwner;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
      userType: _selectedUserType,
    );

    if (!mounted) return;

    setState(() => _isLoading = false);

    if (success) {
      // Navigate to home
      context.go(AppRoutes.home);
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(userProvider.errorMessage ?? 'Registration failed'),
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
          onPressed: () => context.go(AppRoutes.login),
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
                // Header
                Text(
                  'Create Account',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn().slideY(begin: 0.3, end: 0),

                const SizedBox(height: 8),

                Text(
                      'Join HarrowPaws community today',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey600,
                      ),
                      textAlign: TextAlign.center,
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 100))
                    .slideY(begin: 0.3, end: 0),

                const SizedBox(height: 32),

                // User Type Selection
                Text(
                  'I am a:',
                  style: Theme.of(context).textTheme.titleMedium,
                ).animate().fadeIn(delay: const Duration(milliseconds: 200)),

                const SizedBox(height: 12),

                Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _UserTypeChip(
                          label: 'Pet Owner',
                          icon: Icons.person,
                          value: AppConstants.userTypePetOwner,
                          groupValue: _selectedUserType,
                          onSelected: (value) {
                            setState(() => _selectedUserType = value);
                          },
                        ),
                        _UserTypeChip(
                          label: 'Rescuer',
                          icon: Icons.volunteer_activism,
                          value: AppConstants.userTypeRescuer,
                          groupValue: _selectedUserType,
                          onSelected: (value) {
                            setState(() => _selectedUserType = value);
                          },
                        ),
                        _UserTypeChip(
                          label: 'NGO',
                          icon: Icons.business,
                          value: AppConstants.userTypeNGO,
                          groupValue: _selectedUserType,
                          onSelected: (value) {
                            setState(() => _selectedUserType = value);
                          },
                        ),
                        _UserTypeChip(
                          label: 'Service Provider',
                          icon: Icons.medical_services,
                          value: AppConstants.userTypeServiceProvider,
                          groupValue: _selectedUserType,
                          onSelected: (value) {
                            setState(() => _selectedUserType = value);
                          },
                        ),
                      ],
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 300))
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 24),

                // Name field
                CustomTextField(
                      controller: _nameController,
                      hintText: 'Full Name',
                      prefixIcon: Icons.person_outlined,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 400))
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 16),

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
                    .fadeIn(delay: const Duration(milliseconds: 500))
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 16),

                // Phone field
                CustomTextField(
                      controller: _phoneController,
                      hintText: 'Phone Number',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        return null;
                      },
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 600))
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 16),

                // Password field
                CustomTextField(
                      controller: _passwordController,
                      hintText: 'Password',
                      prefixIcon: Icons.lock_outlined,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a password';
                        }
                        if (value.length < AppConstants.minPasswordLength) {
                          return 'Password must be at least ${AppConstants.minPasswordLength} characters';
                        }
                        return null;
                      },
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 700))
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 16),

                // Confirm Password field
                CustomTextField(
                      controller: _confirmPasswordController,
                      hintText: 'Confirm Password',
                      prefixIcon: Icons.lock_outlined,
                      obscureText: _obscureConfirmPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () {
                          setState(
                            () => _obscureConfirmPassword =
                                !_obscureConfirmPassword,
                          );
                        },
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 800))
                    .slideX(begin: -0.2, end: 0),

                const SizedBox(height: 32),

                // Register button
                GradientButton(
                      text: 'Create Account',
                      onPressed: _handleRegister,
                      isLoading: _isLoading,
                      width: double.infinity,
                    )
                    .animate()
                    .fadeIn(delay: const Duration(milliseconds: 900))
                    .slideY(begin: 0.2, end: 0),

                const SizedBox(height: 24),

                // Login link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        context.go(AppRoutes.login);
                      },
                      child: const Text('Login'),
                    ),
                  ],
                ).animate().fadeIn(delay: const Duration(milliseconds: 1000)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UserTypeChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final String groupValue;
  final ValueChanged<String> onSelected;

  const _UserTypeChip({
    required this.label,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;

    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)],
      ),
      selected: isSelected,
      onSelected: (_) => onSelected(value),
      backgroundColor: AppColors.grey100,
      selectedColor: AppColors.primary,
      checkmarkColor: AppColors.white,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.white : AppColors.textPrimaryLight,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}
