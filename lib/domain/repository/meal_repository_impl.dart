import 'package:recipeapp/domain/models/meal.dart';
import 'package:recipeapp/domain/models/category.dart';
import 'package:recipeapp/domain/repository/meal_repository.dart';
import 'package:recipeapp/data/remote/api/meal_api_service.dart';
import 'package:recipeapp/data/local/dao/meal_dao.dart';

class MealRepositoryImpl implements MealRepository {
  final MealApiService _api;
  final MealDao _dao;

  MealRepositoryImpl(this._api, this._dao);

  @override
  Future<List<Meal>> getMeals() async {
    final dtos = await _api.getMeals();
    return dtos.map((e) => e.toDomain()).toList();
  }

  @override
  Future<List<Meal>> getMealsByCategory(String category) async {
    final dtos = await _api.getMealsByCategory(category);
    return dtos.map((e) => e.toDomain()).toList();
  }

  @override
  Future<Meal?> getMealById(String id) async {
    final dto = await _api.getMealById(id);
    return dto?.toDomain();
  }

  @override
  Future<List<MealCategory>> getCategories() async {
    final dtos = await _api.getCategories();
    return dtos.map((e) => e.toDomain()).toList();
  }

  @override
  Future<List<Meal>> getFavourites() => _dao.getAllFavourites();

  @override
  Future<void> addFavourite(Meal meal) => _dao.insertFavourite(meal);

  @override
  Future<void> removeFavourite(String id) => _dao.deleteFavourite(id);

  @override
  Future<bool> isFavourite(String id) => _dao.isFavourite(id);
}