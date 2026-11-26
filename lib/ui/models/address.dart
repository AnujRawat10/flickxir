class Address {
  final String id;
  final String type;
  final String name;
  final String phone;
  final String address;
  final String? landmark;
  final String? city;
  final String? state;
  final String? pincode;
  final bool isDefault;
  final double? lat;
  final double? lng;

  Address({
    required this.id,
    required this.type,
    required this.name,
    required this.phone,
    required this.address,
    this.landmark,
    this.city,
    this.state,
    this.pincode,
    this.isDefault = false,
    this.lat,
    this.lng,
  });

  // JSON serialization
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
      landmark: json['landmark'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      pincode: json['pincode'] as String?,
      isDefault: json['isDefault'] as bool? ?? false,
      lat: json['lat'] as double?,
      lng: json['lng'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'phone': phone,
      'address': address,
      'landmark': landmark,
      'city': city,
      'state': state,
      'pincode': pincode,
      'isDefault': isDefault,
      'lat': lat,
      'lng': lng,
    };
  }
}
