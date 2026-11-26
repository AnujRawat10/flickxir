import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../ui/models/product.dart';
import '../ui/models/category.dart';
import '../ui/models/banner.dart';
import '../ui/models/cart_item.dart';
import '../ui/models/order.dart';
import '../ui/models/address.dart';

/// Service to load data from JSON files
/// This makes it easy to replace with API calls later
class DataService {
  // Cache to avoid reloading files
  static List<Product>? _cachedProducts;
  static List<Category>? _cachedCategories;
  static List<BannerModel>? _cachedBanners;
  static List<CartItem>? _cachedCartItems;
  static List<Order>? _cachedOrders;
  static List<Address>? _cachedAddresses;

  /// Load products from JSON file
  /// In the future, replace this with: http.get('YOUR_API_URL/products')
  static Future<List<Product>> loadProducts() async {
    if (_cachedProducts != null) return _cachedProducts!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/json/products.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedProducts =
          jsonList.map((json) => Product.fromJson(json)).toList();
      return _cachedProducts!;
    } catch (e) {
      print('Error loading products: $e');
      return [];
    }
  }

  /// Load categories from JSON file
  /// In the future, replace this with: http.get('YOUR_API_URL/categories')
  static Future<List<Category>> loadCategories() async {
    if (_cachedCategories != null) return _cachedCategories!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/json/categories.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedCategories =
          jsonList.map((json) => Category.fromJson(json)).toList();
      return _cachedCategories!;
    } catch (e) {
      print('Error loading categories: $e');
      return [];
    }
  }

  /// Load banners from JSON file
  /// In the future, replace this with: http.get('YOUR_API_URL/banners')
  static Future<List<BannerModel>> loadBanners() async {
    if (_cachedBanners != null) return _cachedBanners!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/json/banners.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedBanners =
          jsonList.map((json) => BannerModel.fromJson(json)).toList();
      return _cachedBanners!;
    } catch (e) {
      print('Error loading banners: $e');
      return [];
    }
  }

  /// Load cart items from JSON file
  /// In the future, replace this with: http.get('YOUR_API_URL/cart')
  static Future<List<CartItem>> loadCartItems() async {
    if (_cachedCartItems != null) return _cachedCartItems!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/json/cart_items.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedCartItems =
          jsonList.map((json) => CartItem.fromJson(json)).toList();
      return _cachedCartItems!;
    } catch (e) {
      print('Error loading cart items: $e');
      return [];
    }
  }

  /// Load orders from JSON file
  /// In the future, replace this with: http.get('YOUR_API_URL/orders')
  static Future<List<Order>> loadOrders() async {
    if (_cachedOrders != null) return _cachedOrders!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/json/orders.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedOrders = jsonList.map((json) => Order.fromJson(json)).toList();
      return _cachedOrders!;
    } catch (e) {
      print('Error loading orders: $e');
      return [];
    }
  }

  /// Load addresses from JSON file
  /// In the future, replace this with: http.get('YOUR_API_URL/addresses')
  static Future<List<Address>> loadAddresses() async {
    if (_cachedAddresses != null) return _cachedAddresses!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/json/addresses.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedAddresses =
          jsonList.map((json) => Address.fromJson(json)).toList();
      return _cachedAddresses!;
    } catch (e) {
      print('Error loading addresses: $e');
      return [];
    }
  }

  /// Clear cache - useful for refreshing data
  static void clearCache() {
    _cachedProducts = null;
    _cachedCategories = null;
    _cachedBanners = null;
    _cachedCartItems = null;
    _cachedOrders = null;
    _cachedAddresses = null;
  }

  /// Example of how to convert to API call:
  ///
  /// ```dart
  /// static Future<List<Product>> loadProducts() async {
  ///   final response = await http.get(Uri.parse('YOUR_API_URL/products'));
  ///   if (response.statusCode == 200) {
  ///     final List<dynamic> jsonList = json.decode(response.body);
  ///     return jsonList.map((json) => Product.fromJson(json)).toList();
  ///   }
  ///   throw Exception('Failed to load products');
  /// }
  /// ```
}
