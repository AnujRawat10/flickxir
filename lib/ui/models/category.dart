class Category {
  final String id;
  final String name;
  final String imageUrl;
  final String color;
  final String? description;

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.color,
    this.description,
  });

  // JSON serialization
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      color: json['color'] as String,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'color': color,
      'description': description,
    };
  }
}
