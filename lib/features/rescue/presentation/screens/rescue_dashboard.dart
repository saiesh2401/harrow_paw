import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/core/router/app_router.dart';
import 'package:harrowpaw/core/providers/user_provider.dart';
import 'package:harrowpaw/features/rescue/models/rescue_case_model.dart';
import 'package:harrowpaw/features/rescue/data/mock_rescue_data.dart';
import 'package:intl/intl.dart';

class RescueDashboard extends StatefulWidget {
  const RescueDashboard({super.key});

  @override
  State<RescueDashboard> createState() => _RescueDashboardState();
}

class _RescueDashboardState extends State<RescueDashboard> {
  RescueStatus? _selectedFilter;
  final List<RescueCase> _rescueCases = MockRescueData.getRescueCases();

  List<RescueCase> get _filteredCases {
    if (_selectedFilter == null) return _rescueCases;
    return _rescueCases.where((c) => c.status == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rescue Network'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final userProvider = context.read<UserProvider>();
              await userProvider.logout();
              if (context.mounted) {
                context.go(AppRoutes.login);
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Stats Cards
          _buildStatsSection(),

          // Filter Chips
          _buildFilterChips(),

          // Rescue Cases List
          Expanded(
            child: _filteredCases.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredCases.length,
                    itemBuilder: (context, index) {
                      return _buildRescueCard(_filteredCases[index])
                          .animate()
                          .fadeIn(delay: Duration(milliseconds: 100 * index))
                          .slideX(begin: -0.1, end: 0);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(AppRoutes.reportAnimal);
        },
        icon: const Icon(Icons.add),
        label: const Text('Report Animal'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildStatsSection() {
    final pending = _rescueCases
        .where((c) => c.status == RescueStatus.pending)
        .length;
    final inProgress = _rescueCases
        .where((c) => c.status == RescueStatus.inProgress)
        .length;
    final completed = _rescueCases
        .where((c) => c.status == RescueStatus.completed)
        .length;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Pending',
              pending,
              AppColors.warning,
              Icons.pending_actions,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Active',
              inProgress,
              AppColors.info,
              Icons.access_time,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Saved',
              completed,
              AppColors.success,
              Icons.check_circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, int count, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(label, style: TextStyle(fontSize: 12, color: AppColors.grey600)),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildFilterChip('All', null),
          const SizedBox(width: 8),
          _buildFilterChip('Pending', RescueStatus.pending),
          const SizedBox(width: 8),
          _buildFilterChip('In Progress', RescueStatus.inProgress),
          const SizedBox(width: 8),
          _buildFilterChip('Completed', RescueStatus.completed),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, RescueStatus? status) {
    final isSelected = _selectedFilter == status;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = selected ? status : null;
        });
      },
      backgroundColor: AppColors.grey100,
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.white : AppColors.textPrimaryLight,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildRescueCard(RescueCase rescueCase) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          context.push('${AppRoutes.rescueDetail}/${rescueCase.id}');
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAnimalIcon(rescueCase.animalType),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rescueCase.animalTypeText,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          rescueCase.location,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(rescueCase.status),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                rescueCase.description,
                style: TextStyle(fontSize: 14, color: AppColors.grey700),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 16,
                    color: AppColors.grey500,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    rescueCase.reporterName,
                    style: TextStyle(fontSize: 12, color: AppColors.grey600),
                  ),
                  const Spacer(),
                  Icon(Icons.access_time, size: 16, color: AppColors.grey500),
                  const SizedBox(width: 4),
                  Text(
                    _formatTime(rescueCase.reportedAt),
                    style: TextStyle(fontSize: 12, color: AppColors.grey600),
                  ),
                ],
              ),
              if (rescueCase.assignedTo != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.info.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.group, size: 14, color: AppColors.info),
                      const SizedBox(width: 4),
                      Text(
                        rescueCase.assignedTo!,
                        style: TextStyle(fontSize: 12, color: AppColors.info),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimalIcon(AnimalType type) {
    IconData icon;
    Color color;
    switch (type) {
      case AnimalType.dog:
        icon = Icons.pets;
        color = AppColors.primary;
        break;
      case AnimalType.cat:
        icon = Icons.pets;
        color = AppColors.secondary;
        break;
      case AnimalType.bird:
        icon = Icons.flutter_dash;
        color = AppColors.accent;
        break;
      case AnimalType.other:
        icon = Icons.cruelty_free;
        color = AppColors.grey500;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildStatusBadge(RescueStatus status) {
    Color color;
    switch (status) {
      case RescueStatus.pending:
        color = AppColors.warning;
        break;
      case RescueStatus.inProgress:
        color = AppColors.info;
        break;
      case RescueStatus.completed:
        color = AppColors.success;
        break;
      case RescueStatus.cancelled:
        color = AppColors.error;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _getStatusText(status),
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _getStatusText(RescueStatus status) {
    switch (status) {
      case RescueStatus.pending:
        return 'Pending';
      case RescueStatus.inProgress:
        return 'Active';
      case RescueStatus.completed:
        return 'Saved';
      case RescueStatus.cancelled:
        return 'Cancelled';
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return DateFormat('MMM d').format(dateTime);
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.volunteer_activism_outlined,
            size: 80,
            color: AppColors.grey400,
          ),
          const SizedBox(height: 16),
          Text(
            'No rescue cases found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.grey600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters',
            style: TextStyle(fontSize: 14, color: AppColors.grey500),
          ),
        ],
      ),
    );
  }
}
