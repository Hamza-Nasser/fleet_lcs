import 'package:fleetoo_lcs/models/category.dart';

final class Product {
  final int id;
  final String? name;
  final String? description;
  final double? price;
  final String? slug;
  final List<String>? images;
  final Category? category;
  final DateTime? creationAt;
  final DateTime? updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.slug,
    this.images,
    this.category,
    this.creationAt,
    this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      slug: json['slug'],
      category: json['category'] != null
          ? Category.fromJson(json['category'] as Map<String, dynamic>)
          : null,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      creationAt: json['creationAt'] != null
          ? DateTime.parse(json['creationAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }
}
