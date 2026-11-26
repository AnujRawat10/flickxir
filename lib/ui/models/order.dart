import 'address.dart';

class OrderItem {
  final String productId;
  final String name;
  final int quantity;
  final double price;
  final String imageUrl;

  OrderItem({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.price,
    required this.imageUrl,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] as String,
      name: json['name'] as String,
      quantity: json['quantity'] as int,
      price: double.parse(json['price'].toString()),
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'quantity': quantity,
      'price': price,
      'imageUrl': imageUrl,
    };
  }

  double get total => price * quantity;
}

class Order {
  final String id;
  final String orderId;
  final DateTime date;
  final String dateFormatted;
  final String status;
  final String statusLabel;
  final String statusColor;
  final int itemsCount;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final List<OrderItem> items;
  final Address? deliveryAddress;
  final String? paymentMethod;
  final String? cancellationReason;
  final String? trackingUrl;

  Order({
    required this.id,
    required this.orderId,
    required this.date,
    required this.dateFormatted,
    required this.status,
    required this.statusLabel,
    required this.statusColor,
    required this.itemsCount,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.items,
    this.deliveryAddress,
    this.paymentMethod,
    this.cancellationReason,
    this.trackingUrl,
  });

  // JSON serialization
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      date: DateTime.parse(json['date'] as String),
      dateFormatted: json['dateFormatted'] as String,
      status: json['status'] as String,
      statusLabel: json['statusLabel'] as String,
      statusColor: json['statusColor'] as String,
      itemsCount: json['itemsCount'] as int,
      subtotal: double.parse(json['subtotal'].toString()),
      deliveryFee: double.parse(json['deliveryFee'].toString()),
      total: double.parse(json['total'].toString()),
      items: (json['items'] as List<dynamic>)
          .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      deliveryAddress: json['deliveryAddress'] != null
          ? Address.fromJson(json['deliveryAddress'] as Map<String, dynamic>)
          : null,
      paymentMethod: json['paymentMethod'] as String?,
      cancellationReason: json['cancellationReason'] as String?,
      trackingUrl: json['trackingUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'date': date.toIso8601String(),
      'dateFormatted': dateFormatted,
      'status': status,
      'statusLabel': statusLabel,
      'statusColor': statusColor,
      'itemsCount': itemsCount,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'total': total,
      'items': items.map((item) => item.toJson()).toList(),
      'deliveryAddress': deliveryAddress?.toJson(),
      'paymentMethod': paymentMethod,
      'cancellationReason': cancellationReason,
      'trackingUrl': trackingUrl,
    };
  }
}
