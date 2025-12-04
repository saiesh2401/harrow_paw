import 'package:flutter/material.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/features/rescue/presentation/screens/rescue_dashboard.dart';
import 'package:harrowpaw/features/adoption/presentation/screens/adoption_home.dart';
import 'package:harrowpaw/features/services/presentation/screens/services_home.dart';
import 'package:harrowpaw/features/store/presentation/screens/store_home.dart';
import 'package:harrowpaw/features/community/presentation/screens/community_feed.dart';
import 'package:harrowpaw/features/party/presentation/screens/party_planner_home.dart';
import 'package:harrowpaw/features/places/presentation/screens/pet_friendly_places_home.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const RescueDashboard(),
    const AdoptionHome(),
    const ServicesHome(),
    const StoreHome(),
    const CommunityFeed(),
    const PartyPlannerHome(),
    const PetFriendlyPlacesHome(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.grey500,
          selectedFontSize: 11,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.volunteer_activism),
              label: 'Rescue',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.pets), label: 'Adoption'),
            BottomNavigationBarItem(
              icon: Icon(Icons.medical_services),
              label: 'Services',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Store'),
            BottomNavigationBarItem(
              icon: Icon(Icons.people),
              label: 'Community',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.celebration),
              label: 'Parties',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_on),
              label: 'Places',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to AI Chat
          // context.push(AppRoutes.aiChat);
        },
        child: const Icon(Icons.smart_toy),
      ),
    );
  }
}
