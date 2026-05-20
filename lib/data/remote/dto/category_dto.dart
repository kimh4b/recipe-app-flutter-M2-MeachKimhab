import '../../../domain/models/category.dart';

class CategoryDto {
  final String id;
  final String? category;
  final String? categoryThumb;
  final String? categoryDescription;

  CategoryDto({
    required this.id,
    this.category,
    this.categoryThumb,
    this.categoryDescription,
  });

  factory CategoryDto.fromJson(Map<String, dynamic> json) {
    return CategoryDto(
      id: json['id']?.toString() ?? '',
      category: json['category'],
      categoryThumb: json['category_thumb'],
      categoryDescription: json['category_description'],
    );
  }

  MealCategory toDomain() => MealCategory(
        id: id,
        name: category ?? '',
        thumbnail: categoryThumb ?? '',
        description: categoryDescription ?? '',
      );
}