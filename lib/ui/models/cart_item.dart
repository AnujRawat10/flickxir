class CartItem {
  final String id;
  final String productId;
  final String name;
  final String weight;
  final double price;
  final int quantity;
  final String imageUrl;
  final String? category;
  final bool inStock;

  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.weight,
    required this.price,
    required this.quantity,
    required this.imageUrl,
    this.category,
    this.inStock = true,
  });

  // JSON serialization
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String,
      productId: json['productId'] as String,
      name: json['name'] as String,
      weight: json['weight'] as String,
      price: double.parse(json['price'].toString()),
      quantity: json['quantity'] as int,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String?,
      inStock: json['inStock'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'name': name,
      'weight': weight,
      'price': price,
      'quantity': quantity,
      'imageUrl': imageUrl,
      'category': category,
      'inStock': inStock,
    };
  }

  // Helper to calculate item total
  double get total => price * quantity;

  // Create a copy with updated quantity
  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      productId: productId,
      name: name,
      weight: weight,
      price: price,
      quantity: quantity ?? this.quantity,
      imageUrl: imageUrl,
      category: category,
      inStock: inStock,
    );
  }
}
