import 'package:fronted_end/models/order_item.dart';

class Order {
  final int id;
  final int userId;
  final double total;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.userId,
    required this.total,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      userId: json['user_id'],
      total: double.parse(json['total'].toString()),
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      items: (json['items'] as List)
          .map(
            (item) => OrderItem.fromJson(item),
          )
          .toList(),
    );
  }

  // -----------------------------
  // Helper functions
  // -----------------------------

  bool get isPending {
    return status == 'pending';
  }

  bool get isCompleted {
    return status == 'completed';
  }

  bool get isCancelled {
    return status == 'cancelled';
  }

  bool get hasItems {
    return items.isNotEmpty;
  }

  int get totalItems {
    return items.fold(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  int get productCount {
    return items.length;
  }

  // Calculate total from items
  double get calculatedTotal {
    return items.fold(
      0,
      (sum, item) => sum + item.subtotal,
    );
  }

  // Example:
  // "2 products • 7 items"
  String get itemSummary {
    return '$productCount '
        '${productCount == 1 ? 'product' : 'products'}'
        ' • $totalItems '
        '${totalItems == 1 ? 'item' : 'items'}';
  }

  // Example:
  // "07/08/2026"
  String get formattedDate {
    return '${createdAt.day.toString().padLeft(2, '0')}/'
        '${createdAt.month.toString().padLeft(2, '0')}/'
        '${createdAt.year}';
  }

  // Example:
  // "07/08/2026 17:56"
  String get formattedDateTime {
    return '${createdAt.day.toString().padLeft(2, '0')}/'
        '${createdAt.month.toString().padLeft(2, '0')}/'
        '${createdAt.year} '
        '${createdAt.hour.toString().padLeft(2, '0')}:'
        '${createdAt.minute.toString().padLeft(2, '0')}';
  }

  String get formattedTotal {
    return '\$${total.toStringAsFixed(2)}';
  }
}