import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/features/party/models/party_event_model.dart';
import 'package:harrowpaw/features/party/data/mock_party_data.dart';
import 'package:intl/intl.dart';

class PartyPlannerHome extends StatefulWidget {
  const PartyPlannerHome({super.key});

  @override
  State<PartyPlannerHome> createState() => _PartyPlannerHomeState();
}

class _PartyPlannerHomeState extends State<PartyPlannerHome> {
  final List<PartyEvent> _parties = MockPartyData.getPartyEvents();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Party Planner'),
        actions: [
          IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Plan Pet Parties',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Organize memorable celebrations for your pets',
            style: TextStyle(fontSize: 14, color: AppColors.grey600),
          ),
          const SizedBox(height: 24),
          ..._parties.asMap().entries.map((entry) {
            final index = entry.key;
            final party = entry.value;
            return _buildPartyCard(party)
                .animate()
                .fadeIn(delay: Duration(milliseconds: 100 * index))
                .slideX(begin: -0.1, end: 0);
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showCreatePartyDialog();
        },
        icon: const Icon(Icons.add),
        label: const Text('New Party'),
        backgroundColor: AppColors.secondary,
      ),
    );
  }

  Widget _buildPartyCard(PartyEvent party) {
    final daysUntil = party.date.difference(DateTime.now()).inDays;
    final isUpcoming = daysUntil >= 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => _showPartyDetails(party),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildThemeIcon(party.theme),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          party.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          party.themeText,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isUpcoming)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$daysUntil days',
                        style: const TextStyle(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: AppColors.grey500,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    DateFormat('MMM d, yyyy').format(party.date),
                    style: TextStyle(fontSize: 14, color: AppColors.grey700),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time, size: 16, color: AppColors.grey500),
                  const SizedBox(width: 6),
                  Text(
                    party.time,
                    style: TextStyle(fontSize: 14, color: AppColors.grey700),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: AppColors.grey500),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      party.venue,
                      style: TextStyle(fontSize: 14, color: AppColors.grey700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildInfoChip(
                    Icons.people,
                    '${party.confirmedGuests}/${party.guests.length} RSVP',
                    AppColors.info,
                  ),
                  const SizedBox(width: 8),
                  _buildInfoChip(
                    Icons.currency_rupee,
                    '₹${party.budget}',
                    AppColors.success,
                  ),
                  const SizedBox(width: 8),
                  _buildInfoChip(
                    Icons.checklist,
                    '${party.checklist.length} tasks',
                    AppColors.accent,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeIcon(PartyTheme theme) {
    IconData icon;
    Color color;
    switch (theme) {
      case PartyTheme.birthday:
        icon = Icons.cake;
        color = AppColors.secondary;
        break;
      case PartyTheme.adoption:
        icon = Icons.favorite;
        color = AppColors.error;
        break;
      case PartyTheme.halloween:
        icon = Icons.celebration;
        color = AppColors.warning;
        break;
      case PartyTheme.christmas:
        icon = Icons.card_giftcard;
        color = AppColors.success;
        break;
      case PartyTheme.custom:
        icon = Icons.party_mode;
        color = AppColors.primary;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 28),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _showPartyDetails(PartyEvent party) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: controller,
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.grey300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                party.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                party.themeText,
                style: TextStyle(fontSize: 16, color: AppColors.grey600),
              ),
              const SizedBox(height: 20),
              _buildDetailRow(Icons.pets, 'Pet', party.petName),
              _buildDetailRow(
                Icons.calendar_today,
                'Date',
                DateFormat('MMMM d, yyyy').format(party.date),
              ),
              _buildDetailRow(Icons.access_time, 'Time', party.time),
              _buildDetailRow(Icons.location_on, 'Venue', party.venue),
              _buildDetailRow(
                Icons.currency_rupee,
                'Budget',
                '₹${party.budget}',
              ),
              const SizedBox(height: 20),
              const Text(
                'Description',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                party.description,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.grey700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Guest List',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...party.guests.map((guest) => _buildGuestTile(guest)),
              const SizedBox(height: 20),
              const Text(
                'Checklist',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...party.checklist.map((item) => _buildChecklistItem(item)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.grey600),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: TextStyle(fontSize: 15, color: AppColors.grey600),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestTile(PartyGuest guest) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: guest.rsvp ? AppColors.success : AppColors.grey300,
          child: Icon(
            Icons.pets,
            color: guest.rsvp ? AppColors.white : AppColors.grey600,
          ),
        ),
        title: Text(guest.name),
        subtitle: Text('${guest.petName} (${guest.petType})'),
        trailing: Chip(
          label: Text(guest.rsvp ? 'Confirmed' : 'Pending'),
          backgroundColor: guest.rsvp
              ? AppColors.success.withOpacity(0.1)
              : AppColors.grey200,
          labelStyle: TextStyle(
            color: guest.rsvp ? AppColors.success : AppColors.grey600,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildChecklistItem(String item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(
          Icons.check_circle_outline,
          color: AppColors.grey400,
        ),
        title: Text(item),
      ),
    );
  }

  void _showCreatePartyDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Create party form coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
