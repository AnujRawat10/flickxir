# How to Use JSON Data in Your UI Components

This guide shows you how to update your existing UI components to load data from JSON files instead of using hardcoded data.

## Cart Page Example

### Before (Hardcoded Data):
```dart
final List<Map<String, dynamic>> _cartItems = [
  {
    'name': 'Dolo 650 Tablet',
    'weight': '15 tablets',
    'price': 35,
    'quantity': 2,
    'image': '💊',
  },
  // ... more items
];
```

### After (JSON Data):
```dart
import '../../../services/data_service.dart';
import '../../models/cart_item.dart';

class _CartPageState extends State<CartPage> {
  List<CartItem> _cartItems = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  Future<void> _loadCartItems() async {
    try {
      final items = await DataService.loadCartItems();
      setState(() {
        _cartItems = items;
        _loading = false;
      });
    } catch (e) {
      print('Error: $e');
      setState(() => _loading = false);
    }
  }

  double get _subtotal {
    return _cartItems.fold(0, (sum, item) => sum + item.total);
  }

  void _updateQuantity(int index, int delta) {
    setState(() {
      final newQty = _cartItems[index].quantity + delta;
      if (newQty <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: newQty);
      }
    });
  }

  // In your ListView.builder:
  itemBuilder: (context, index) {
    final item = _cartItems[index];
    return Container(
      // ... existing UI code
      child: Text(item.name),  // Access via model properties
      // ... rest of UI
    );
  }
}
```

---

## Orders Page Example

### Before (Hardcoded Data):
```dart
final List<Map<String, dynamic>> _orders = [
  {
    'id': '#ORD-2410-1234',
    'date': '23 Oct, 2025',
    'status': 'Delivered',
    'items': 5,
    'total': 245,
    'statusColor': Colors.green,
  },
  // ... more orders
];
```

### After (JSON Data):
```dart
import '../../../services/data_service.dart';
import '../../models/order.dart';

class _OrdersPageState extends State<OrdersPage> {
  List<Order> _orders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    try {
      final orders = await DataService.loadOrders();
      setState(() {
        _orders = orders;
        _loading = false;
      });
    } catch (e) {
      print('Error: $e');
      setState(() => _loading = false);
    }
  }

  Color _parseColor(String colorHex) {
    final hex = colorHex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  // In your ListView.builder:
  itemBuilder: (context, index) {
    final order = _orders[index];
    return Container(
      // ... existing UI
      child: Text(order.orderId),  // Use model properties
      decoration: BoxDecoration(
        color: _parseColor(order.statusColor).withOpacity(0.1),
      ),
      // ... rest of UI
    );
  }
}
```

---

## Addresses Page Example

### Before (Hardcoded Data):
```dart
final List<Map<String, dynamic>> _addresses = [
  {
    'type': 'Home',
    'name': 'John Doe',
    'phone': '+91 9876543210',
    'address': 'B-123, Sector 10, Ghaziabad, UP - 201001',
    'isDefault': true,
  },
  // ... more addresses
];
```

### After (JSON Data):
```dart
import '../../../services/data_service.dart';
import '../../models/address.dart';

class _AddressPageState extends State<AddressPage> {
  List<Address> _addresses = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  Future<void> _loadAddresses() async {
    try {
      final addresses = await DataService.loadAddresses();
      setState(() {
        _addresses = addresses;
        _loading = false;
      });
    } catch (e) {
      print('Error: $e');
      setState(() => _loading = false);
    }
  }

  // In your ListView.builder:
  itemBuilder: (context, index) {
    final address = _addresses[index];
    return Container(
      // ... existing UI
      border: Border.all(
        color: address.isDefault
            ? const Color(0xFF2E7D7C)
            : Colors.grey[300]!,
      ),
      child: Text(address.name),  // Use model properties
      // ... rest of UI
    );
  }
}
```

---

## Benefits of This Approach

1. **Type Safety**: Use strongly-typed models instead of `Map<String, dynamic>`
2. **Auto-complete**: Get IDE suggestions for model properties
3. **Easy API Migration**: Just update `DataService` methods to call your API
4. **Consistent Data**: All data comes from a single source
5. **Testing**: Easy to mock `DataService` for unit tests

---

## Converting to API Calls

When your backend is ready, update `DataService`:

```dart
// Cart Items API
static Future<List<CartItem>> loadCartItems() async {
  final response = await http.get(
    Uri.parse('YOUR_API_URL/api/cart'),
    headers: {'Authorization': 'Bearer TOKEN'},
  );

  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((json) => CartItem.fromJson(json)).toList();
  }

  throw Exception('Failed to load cart');
}

// Orders API
static Future<List<Order>> loadOrders() async {
  final response = await http.get(
    Uri.parse('YOUR_API_URL/api/orders'),
    headers: {'Authorization': 'Bearer TOKEN'},
  );

  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((json) => Order.fromJson(json)).toList();
  }

  throw Exception('Failed to load orders');
}

// Addresses API
static Future<List<Address>> loadAddresses() async {
  final response = await http.get(
    Uri.parse('YOUR_API_URL/api/addresses'),
    headers: {'Authorization': 'Bearer TOKEN'},
  );

  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((json) => Address.fromJson(json)).toList();
  }

  throw Exception('Failed to load addresses');
}
```

**That's it!** Your UI code doesn't need to change at all. Just update the DataService and everything works.
