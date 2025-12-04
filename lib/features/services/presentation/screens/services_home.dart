import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';

class ServicesHome extends StatelessWidget {
  const ServicesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Services')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pet Services',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Find the best care for your pets',
            style: TextStyle(fontSize: 14, color: AppColors.grey600),
          ),
          const SizedBox(height: 24),
          _buildServiceCategory(
                context,
                'Veterinary',
                'Expert medical care for your pets',
                Icons.medical_services,
                AppColors.error,
                12,
              )
              .animate()
              .fadeIn(delay: const Duration(milliseconds: 100))
              .slideX(begin: -0.2, end: 0),
          const SizedBox(height: 16),
          _buildServiceCategory(
                context,
                'Grooming',
                'Professional grooming services',
                Icons.content_cut,
                AppColors.secondary,
                8,
              )
              .animate()
              .fadeIn(delay: const Duration(milliseconds: 200))
              .slideX(begin: -0.2, end: 0),
          const SizedBox(height: 16),
          _buildServiceCategory(
                context,
                'Boarding',
                'Safe and comfortable pet boarding',
                Icons.hotel,
                AppColors.info,
                5,
              )
              .animate()
              .fadeIn(delay: const Duration(milliseconds: 300))
              .slideX(begin: -0.2, end: 0),
          const SizedBox(height: 16),
          _buildServiceCategory(
                context,
                'Training',
                'Professional pet training programs',
                Icons.school,
                AppColors.warning,
                7,
              )
              .animate()
              .fadeIn(delay: const Duration(milliseconds: 400))
              .slideX(begin: -0.2, end: 0),
          const SizedBox(height: 16),
          _buildServiceCategory(
                context,
                'Walking',
                'Daily dog walking services',
                Icons.directions_walk,
                AppColors.success,
                15,
              )
              .animate()
              .fadeIn(delay: const Duration(milliseconds: 500))
              .slideX(begin: -0.2, end: 0),
          const SizedBox(height: 16),
          _buildServiceCategory(
                context,
                'Pet Sitting',
                'In-home pet care while you\'re away',
                Icons.home,
                AppColors.accent,
                10,
              )
              .animate()
              .fadeIn(delay: const Duration(milliseconds: 600))
              .slideX(begin: -0.2, end: 0),
        ],
      ),
    );
  }

  Widget _buildServiceCategory(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    int providerCount,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opening $title services...'),
              duration: const Duration(seconds: 1),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 14, color: AppColors.grey600),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.business,
                          size: 14,
                          color: AppColors.grey500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$providerCount providers',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 18, color: AppColors.grey400),
            ],
          ),
        ),
      ),
    );
  }
}
