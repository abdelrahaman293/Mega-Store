import 'category_model.dart';

class ProductModel {
  final int id;
  final String title;
  final String slug;
  final double price;
  final String description;
  final CategoryModel category;
  final List<String> images;
  final DateTime creationAt;
  final DateTime updatedAt;

  const ProductModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
    required this.creationAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // في DummyJSON القسم عبارة عن نص (String) مثل "mens-shirts"
    final String categoryName = json['category']?.toString() ?? 'general';
    final List<String> parsedImages = json['images'] != null
        ? List<String>.from(json['images'])
        : [];
    // إذا كانت قائمة الصور فارغة، نستخدم صورة thumbnail
    if (parsedImages.isEmpty && json['thumbnail'] != null) {
      parsedImages.add(json['thumbnail']);
    }

    return ProductModel(
      id: json['id'],
      title: json['title'] ?? '',
      slug: json['title']?.toString().toLowerCase().replaceAll(' ', '-') ?? '',
      price: (json['price'] as num).toDouble(),
      description: json['description'] ?? '',
      category: CategoryModel.fromString(categoryName, 0),
      images: parsedImages,
      creationAt: json['meta']?['createdAt'] != null
          ? DateTime.parse(json['meta']['createdAt'])
          : DateTime.now(),
      updatedAt: json['meta']?['updatedAt'] != null
          ? DateTime.parse(json['meta']['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'slug': slug,
      'price': price,
      'description': description,
      'category': category.toJson(),
      'images': images,
      'creationAt': creationAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}