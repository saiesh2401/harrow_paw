import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';
import 'package:harrowpaw/features/adoption/models/pet_model.dart';
import 'package:harrowpaw/features/adoption/data/mock_pet_data.dart';

class AdoptionHome extends StatefulWidget {
  const AdoptionHome({super.key});

  @override
  State<AdoptionHome> createState() => _AdoptionHomeState();
}

class _AdoptionHomeState extends State<AdoptionHome> {
  PetSpecies? _selectedSpecies;
  final List<Pet> _pets = MockPetData.getPets();

  List<Pet> get _filteredPets {
    if (_selectedSpecies == null) return _pets;
    return _pets.where((p) => p.species == _selectedSpecies).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adoption'),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: _filteredPets.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: _filteredPets.length,
                    itemBuilder: (context, index) {
                      return _buildPetCard(_filteredPets[index])
                          .animate()
                          .fadeIn(delay: Duration(milliseconds: 100 * index))
                          .scale(
                            begin: const Offset(0.8, 0.8),
                            end: const Offset(1, 1),
                          );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _buildFilterChip('All', null, Icons.pets),
          const SizedBox(width: 8),
          _buildFilterChip('Dogs', PetSpecies.dog, Icons.pets),
          const SizedBox(width: 8),
          _buildFilterChip('Cats', PetSpecies.cat, Icons.pets),
          const SizedBox(width: 8),
          _buildFilterChip('Birds', PetSpecies.bird, Icons.flutter_dash),
          const SizedBox(width: 8),
          _buildFilterChip('Rabbits', PetSpecies.rabbit, Icons.cruelty_free),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, PetSpecies? species, IconData icon) {
    final isSelected = _selectedSpecies == species;
    return FilterChip(
      avatar: Icon(
        icon,
        size: 18,
        color: isSelected ? AppColors.white : AppColors.grey600,
      ),
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedSpecies = selected ? species : null;
        });
      },
      backgroundColor: AppColors.grey100,
      selectedColor: AppColors.secondary,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.white : AppColors.textPrimaryLight,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildPetCard(Pet pet) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          _showPetDetails(pet);
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pet Image
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  imageUrl: pet.imageUrls.first,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  placeholder: (context, url) => Container(
                    color: AppColors.grey200,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.grey200,
                    child: const Icon(
                      Icons.pets,
                      size: 50,
                      color: AppColors.grey400,
                    ),
                  ),
                ),
              ),
            ),
            // Pet Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pet.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pet.breed,
                      style: TextStyle(fontSize: 13, color: AppColors.grey600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(Icons.cake, size: 14, color: AppColors.grey500),
                        const SizedBox(width: 4),
                        Text(
                          pet.ageText,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.grey600,
                          ),
                        ),
                        const Spacer(),
                        if (pet.vaccinated)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text('💉', style: TextStyle(fontSize: 12)),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPetDetails(Pet pet) {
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
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: pet.imageUrls.first,
                  height: 250,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 250,
                    color: AppColors.grey200,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                pet.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${pet.breed} • ${pet.ageText}',
                style: TextStyle(fontSize: 16, color: AppColors.grey600),
              ),
              const SizedBox(height: 20),
              _buildDetailRow(
                Icons.male,
                'Gender',
                pet.gender == PetGender.male ? 'Male' : 'Female',
              ),
              _buildDetailRow(
                Icons.straighten,
                'Size',
                pet.size.name.toUpperCase(),
              ),
              _buildDetailRow(Icons.location_on, 'Location', pet.location),
              _buildDetailRow(Icons.business, 'NGO', pet.ngoName),
              _buildDetailRow(Icons.phone, 'Contact', pet.contactPhone),
              const SizedBox(height: 20),
              const Text(
                'Health Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildHealthChip('Vaccinated', pet.vaccinated),
                  _buildHealthChip('Neutered', pet.neutered),
                  _buildHealthChip(
                    pet.healthStatus,
                    true,
                    color: AppColors.success,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'About',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                pet.description,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.grey700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Adoption application for ${pet.name} submitted!',
                      ),
                      backgroundColor: AppColors.success,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Apply to Adopt',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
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

  Widget _buildHealthChip(String label, bool value, {Color? color}) {
    return Chip(
      label: Text(label),
      backgroundColor: value
          ? (color ?? AppColors.success).withOpacity(0.1)
          : AppColors.grey200,
      labelStyle: TextStyle(
        color: value ? (color ?? AppColors.success) : AppColors.grey600,
        fontWeight: FontWeight.w600,
      ),
      avatar: value
          ? Icon(
              Icons.check_circle,
              size: 18,
              color: color ?? AppColors.success,
            )
          : null,
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.pets_outlined, size: 80, color: AppColors.grey400),
          const SizedBox(height: 16),
          Text(
            'No pets found',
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
