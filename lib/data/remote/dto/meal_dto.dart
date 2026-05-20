import '../../../domain/models/meal.dart';

class MealDto {
  final String id;
  final String? meal;
  final String? category;
  final String? area;
  final String? instructions;
  final String? mealThumb;
  final String? tags;
  final String? youtube;
  final String? sourceUrl;
  final List<dynamic>? ingredients;

  MealDto({
    required this.id,
    this.meal,
    this.category,
    this.area,
    this.instructions,
    this.mealThumb,
    this.tags,
    this.youtube,
    this.sourceUrl,
    this.ingredients,
  });

  factory MealDto.fromJson(Map<String, dynamic> json) {
    return MealDto(
      id: json['id']?.toString() ?? '',
      meal: json['meal'],
      category: json['category'],
      area: json['area'],
      instructions: json['instructions'],
      mealThumb: json['meal_thumb'],
      tags: json['tags'],
      youtube: json['youtube'],
      sourceUrl: json['source_url'],
      ingredients: json['ingredients'] as List<dynamic>?,
    );
  }

  Meal toDomain() {
    final ingredientNames = ingredients
            ?.map((e) => e['ingredient']?.toString() ?? '')
            .where((e) => e.isNotEmpty)
            .toList() ??
        [];

    final measures = ingredients
            ?.map((e) => e['measure']?.toString() ?? '')
            .where((e) => e.isNotEmpty)
            .toList() ??
        [];

    return Meal(
      id: id,
      name: meal ?? '',
      category: category ?? '',
      area: area ?? '',
      instructions: instructions ?? '',
      thumbnail: mealThumb ?? '',
      tags: tags,
      youtube: youtube,
      ingredients: ingredientNames,
      measures: measures,
      source: sourceUrl,
    );
  }
}