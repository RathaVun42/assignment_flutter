
import 'package:fronted_end/models/brand.dart';
import 'package:fronted_end/models/category.dart';



class Product {
  final int id;
  final int brandId;
  final int categoryId;
  final String name;
  final String model;
  final double price;
  final int stock;
  final String ram;
  final String storage;
  final String color;
  final String? batteryCapacity;
  final String image;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Brand brand;
  final PhoneCategory  category;

  Product({
    required this.id,
    required this.brandId,
    required this.categoryId,
    required this.name,
    required this.model,
    required this.price,
    required this.stock,
    required this.ram,
    required this.storage,
    required this.color,
    this.batteryCapacity,
    required this.image,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.brand,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      brandId: json['brand_id'],
      categoryId: json['category_id'],
      name: json['name'],
      model: json['model'],
      price: double.parse(json['price'].toString()),
      stock: json['stock'],
      ram: json['ram'].toString(),
      storage: json['storage'].toString(),
      color: json['color'],
      batteryCapacity: json['battery_capacity'],
      image: json['image'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      brand: Brand.fromJson(json['brand']),
      category: PhoneCategory.fromJson(json['category']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "brand_id": brandId,
      "category_id": categoryId,
      "name": name,
      "model": model,
      "price": price,
      "stock": stock,
      "ram": ram,
      "storage": storage,
      "color": color,
      "battery_capacity": batteryCapacity,
      "image": image,
      "description": description,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
      "brand": brand.toJson(),
      "category": category.toJson(),
    };
  }
}