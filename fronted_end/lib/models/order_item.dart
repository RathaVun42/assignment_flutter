
import 'package:fronted_end/models/product.dart';

class OrderItem {
  final int id;
  final int orderId;
  final int phoneId;
  final int quantity;
  final double price;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Product phone;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.phoneId,
    required this.quantity,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
    required this.phone,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      orderId: json['order_id'],
      phoneId: json['phone_id'],
      quantity: json['quantity'],
      price: double.parse(json['price'].toString()),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      phone: Product.fromJson(json['phone']),
    );
  }

  // Quantity × price
  double get subtotal {
    return quantity * price;
  }

  // Example:
  // "5 × $1200.00"
  String get priceDescription {
    return '$quantity × \$${price.toStringAsFixed(2)}';
  }
}