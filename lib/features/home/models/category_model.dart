class CategoryModel {
  final int id;
  final String name;
  final String slug;
  final String image;
  final DateTime creationAt;
  final DateTime updatedAt;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  // دالة لتحويل اسم القسم (String) القادم من DummyJSON إلى CategoryModel
  factory CategoryModel.fromString(String categorySlug, int index) {
    // تحويل "mens-shirts" إلى "Mens Shirts" للعرض بشكل أنيق
    final formattedName = categorySlug
        .split('-')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1)}'
            : '')
        .join(' ');

    return CategoryModel(
      id: index,
      name: formattedName,
      slug: categorySlug, // مهم جداً للفلترة في DummyJSON
      image: '',
      creationAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      image: json['image'] ?? '',
      creationAt: json['creationAt'] != null
          ? DateTime.parse(json['creationAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'image': image,
      'creationAt': creationAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}