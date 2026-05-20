import '../../domain/models/meal.dart';
import '../../domain/models/category.dart';

abstract class MealRepository {
  Future<List<Meal>> getMeals();
  Future<List<Meal>> getMealsByCategory(String category);
  Future<Meal?> getMealById(String id);
  Future<List<MealCategory>> getCategories();
  Future<List<Meal>> getFavourites();
  Future<void> addFavourite(Meal meal);
  Future<void> removeFavourite(String id);
  Future<bool> isFavourite(String id);
}