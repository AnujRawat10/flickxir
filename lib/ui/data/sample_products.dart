import '../models/product.dart';

/// Temporary sample product data for UI display only.
/// Replace this with API integration later.
final List<Product> sampleProducts = [
  Product(
    id: '1',
    title: 'Paracetamol 500mg',
    description: 'Effective for fever and mild pain relief. 10 tablets.',
    price: 39.0,
    category: 'OTC',
    imageUrl: 'https://images.unsplash.com/photo-1582719478178-ff2c6cf3dad0',
    prescriptionRequired: false,
  ),
  Product(
    id: '2',
    title: 'Amoxicillin 250mg',
    description: 'Antibiotic used to treat bacterial infections. 14 capsules.',
    price: 199.0,
    category: 'Prescription',
    imageUrl: 'https://images.unsplash.com/photo-1580281657523-1f4f9b38ef54',
    prescriptionRequired: true,
  ),
  Product(
    id: '3',
    title: 'Vitamin D3 Drops',
    description: 'Boosts bone and immune health. 30ml bottle.',
    price: 299.0,
    category: 'Supplements',
    imageUrl: 'https://images.unsplash.com/photo-1606813902734-4b50d3d6ca2b',
    prescriptionRequired: false,
  ),
  Product(
    id: '4',
    title: 'Cough Syrup (120ml)',
    description: 'Relieves dry and wet cough. Sugar-free formula.',
    price: 149.0,
    category: 'OTC',
    imageUrl: 'https://images.unsplash.com/photo-1580281657523-1f4f9b38ef54',
    prescriptionRequired: false,
  ),
  Product(
    id: '5',
    title: 'Insulin Pen 100IU/ml',
    description: 'Fast-acting insulin for diabetes management.',
    price: 999.0,
    category: 'Prescription',
    imageUrl: 'https://images.unsplash.com/photo-1606149051416-3c37cdeb16a1',
    prescriptionRequired: true,
  ),
];
