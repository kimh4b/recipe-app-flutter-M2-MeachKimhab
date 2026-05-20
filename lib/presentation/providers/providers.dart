import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/remote/api/meal_api_service.dart';
import '../../data/local/dao/meal_dao.dart';
import '../../data/repository/meal_repository_impl.dart';
import '../../domain/repository/meal_repository.dart';
import '../../domain/models/meal.dart';
import '../../domain/models/category.dart';

final mealApiServiceProvider = Provider<MealApiService>((ref) {
  return MealApiService();
});

final mealDaoProvider = Provider<MealDao>((ref) {
  return MealDao();
});

final mealRepositoryProvider = Provider<MealRepository>((ref) {
  return MealRepositoryImpl(
    ref.read(mealApiServiceProvider),
    ref.read(mealDaoProvider),
  );
});

final mealsProvider = FutureProvider<List<Meal>>((ref) async {
  return ref.read(mealRepositoryProvider).getMeals();
});

final categoriesProvider = FutureProvider<List<MealCategory>>((ref) async {
  return ref.read(mealRepositoryProvider).getCategories();
});

final randomMealProvider = FutureProvider<Meal?>((ref) async {
  final meals = await ref.watch(mealsProvider.future);
  if (meals.isEmpty) return null;
  meals.shuffle();
  return meals.first;
});

final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final filteredMealsProvider = FutureProvider<List<Meal>>((ref) async {
  final category = ref.watch(selectedCategoryProvider);
  if (category == null) return [];
  return ref.read(mealRepositoryProvider).getMealsByCategory(category);
});

final mealDetailProvider = FutureProvider.family<Meal?, String>((ref, id) async {
  return ref.read(mealRepositoryProvider).getMealById(id);
});

final favouritesProvider = FutureProvider<List<Meal>>((ref) async {
  return ref.read(mealRepositoryProvider).getFavourites();
});

final isFavouriteProvider = FutureProvider.family<bool, String>((ref, id) async {
  return ref.read(mealRepositoryProvider).isFavourite(id);
});