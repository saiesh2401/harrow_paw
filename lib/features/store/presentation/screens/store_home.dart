import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:harrowpaw/core/theme/app_colors.dart';

class StoreHome extends StatefulWidget {
  const StoreHome({super.key});

  @override
  State<StoreHome> createState() => _StoreHomeState();
}

class _StoreHomeState extends State<StoreHome> {
  int _cartCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cart has $_cartCount items'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              if (_cartCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$_cartCount',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Shop for Your Pets',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Quality products at great prices',
            style: TextStyle(fontSize: 14, color: AppColors.grey600),
          ),
          const SizedBox(height: 24),
          _buildCategorySection('Food & Treats', [
            _ProductItem('Premium Dog Food', '₹1,299', Icons.restaurant),
            _ProductItem('Cat Treats', '₹299', Icons.cookie),
            _ProductItem('Bird Seeds', '₹199', Icons.grass),
          ]),
          const SizedBox(height: 24),
          _buildCategorySection('Toys & Accessories', [
            _ProductItem('Chew Toys Set', '₹499', Icons.toys),
            _ProductItem('Cat Scratching Post', '₹899', Icons.chair),
            _ProductItem('Pet Collar', '₹349', Icons.watch),
          ]),
          const SizedBox(height: 24),
          _buildCategorySection('Health & Wellness', [
            _ProductItem('Multivitamins', '₹599', Icons.medication),
            _ProductItem('Flea & Tick Treatment', '₹799', Icons.healing),
            _ProductItem('Dental Care Kit', '₹449', Icons.clean_hands),
          ]),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title, List<_ProductItem> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...products.asMap().entries.map((entry) {
          final index = entry.key;
          final product = entry.value;
          return _buildProductCard(product)
              .animate()
              .fadeIn(delay: Duration(milliseconds: 100 * index))
              .slideX(begin: -0.1, end: 0);
        }).toList(),
      ],
    );
  }

  Widget _buildProductCard(_ProductItem product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(product.icon, color: AppColors.primary),
        ),
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          product.price,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.add_shopping_cart),
          color: AppColors.secondary,
          onPressed: () {
            setState(() => _cartCount++);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${product.name} added to cart'),
                duration: const Duration(seconds: 1),
                backgroundColor: AppColors.success,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProductItem {
  final String name;
  final String price;
  final IconData icon;

  _ProductItem(this.name, this.price, this.icon);
}
