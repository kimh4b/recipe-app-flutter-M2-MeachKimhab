import 'package:dio/dio.dart';
import '../dto/meal_dto.dart';
import '../dto/category_dto.dart';
import '../../../core/constants/app_constants.dart';

class MealApiService {
  late final Dio _dio;

  MealApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      headers: {
        'X-DB-NAME': AppConstants.dbName,
        'Content-Type': 'application/json',
      },
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  Future<List<MealDto>> getMeals() async {
    final response = await _dio.get('/meals');
    return (response.data as List)
        .map((json) => MealDto.fromJson(json))
        .toList();
  }

  Future<List<MealDto>> getMealsByCategory(String category) async {
    final response = await _dio.get(
      '/meals',
      queryParameters: {'category': category},
    );
    return (response.data as List)
        .map((json) => MealDto.fromJson(json))
        .toList();
  }

  Future<List<MealDto>> getMealsByArea(String area) async {
    final response = await _dio.get(
      '/meals',
      queryParameters: {'area': area},
    );
    return (response.data as List)
        .map((json) => MealDto.fromJson(json))
        .toList();
  }

  Future<MealDto?> getMealById(String id) async {
    final response = await _dio.get(
      '/meals',
      queryParameters: {'id': id},
    );
    final list = response.data as List;
    if (list.isEmpty) return null;
    return MealDto.fromJson(list.first);
  }

  Future<List<CategoryDto>> getCategories() async {
    final response = await _dio.get('/categories');
    return (response.data as List)
        .map((json) => CategoryDto.fromJson(json))
        .toList();
  }
}