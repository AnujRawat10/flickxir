import 'package:flutter/material.dart';
import '../../widgets/product_card.dart';

class CategoryProductsPage extends StatefulWidget {
  final String categoryName;
  const CategoryProductsPage({super.key, required this.categoryName});

  @override
  State<CategoryProductsPage> createState() => _CategoryProductsPageState();
}

class _CategoryProductsPageState extends State<CategoryProductsPage> {
  // Dummy products
  final List<Map<String, String>> _products = [
    {'name': 'Amul Gold Milk', 'weight': '500 ml', 'price': '₹31', 'image': '🥛'},
    {'name': 'Mother Dairy Curd', 'weight': '400 g', 'price': '₹38', 'image': '🥣'},
    {'name': 'Amul Butter', 'weight': '100 g', 'price': '₹56', 'image': '🧈'},
    {'name': 'Britannia Bread', 'weight': '400 g', 'price': '₹35', 'image': '🍞'},
    {'name': 'Nestle Milk', 'weight': '1 L', 'price': '₹62', 'image': '🥛'},
    {'name': 'Amul Cheese', 'weight': '200 g', 'price': '₹125', 'image': '🧀'},
    {'name': 'Mother Dairy Paneer', 'weight': '200 g', 'price': '₹85', 'image': '🧈'},
    {'name': 'Harvest Gold Bread', 'weight': '400 g', 'price': '₹35', 'image': '🍞'},
  ];

  String _sortBy = 'Popular';
  final List<String> _sortOptions = ['Popular', 'Price: Low to High', 'Price: High to Low', 'Name'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.categoryName),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter & Sort Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey[200]!),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // TODO: Show filter bottom sheet
                    },
                    icon: const Icon(Icons.filter_list, size: 18),
                    label: const Text('Filter'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black87,
                      side: BorderSide(color: Colors.grey[300]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        builder: (context) => Container(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Sort by',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              ..._sortOptions.map((option) {
                                return RadioListTile<String>(
                                  title: Text(option),
                                  value: option,
                                  groupValue: _sortBy,
                                  activeColor: const Color(0xFF7DD3C0),
                                  onChanged: (val) {
                                    setState(() => _sortBy = val!);
                                    Navigator.pop(context);
                                  },
                                );
                              }),
                            ],
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.sort, size: 18),
                    label: const Text('Sort'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black87,
                      side: BorderSide(color: Colors.grey[300]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Products Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.65,
              ),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                return ProductCard(
                  name: product['name']!,
                  weight: product['weight']!,
                  price: product['price']!,
                  imageUrl: product['image']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}