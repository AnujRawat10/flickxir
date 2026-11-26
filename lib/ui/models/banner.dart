class BannerModel {
  final String id;
  final String title;
  final String subtitle;
  final String color;
  final String? imageUrl;
  final String? link;
  final bool active;

  BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.color,
    this.imageUrl,
    this.link,
    this.active = true,
  });

  // JSON serialization
  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      color: json['color'] as String,
      imageUrl: json['imageUrl'] as String?,
      link: json['link'] as String?,
      active: json['active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'color': color,
      'imageUrl': imageUrl,
      'link': link,
      'active': active,
    };
  }
}
