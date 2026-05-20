import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import '../database/app_database.dart';
import '../../../domain/models/meal.dart';

class MealDao {
  Future<Database> get _db async => AppDatabase.database;

  Future<List<Meal>> getAllFavourites() async {
    final db = await _db;
    final maps = await db.query('favourite_meals');
    return maps.map(_fromMap).toList();
  }

  Future<void> insertFavourite(Meal meal) async {
    final db = await _db;
    await db.insert(
      'favourite_meals',
      _toMap(meal),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavourite(String id) async {
    final db = await _db;
    await db.delete('favourite_meals', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isFavourite(String id) async {
    final db = await _db;
    final result = await db.query(
      'favourite_meals',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }

  Map<String, dynamic> _toMap(Meal meal) => {
        'id': meal.id,
        'name': meal.name,
        'category': meal.category,
        'area': meal.area,
        'instructions': meal.instructions,
        'thumbnail': meal.thumbnail,
        'tags': meal.tags,
        'youtube': meal.youtube,
        'ingredients': jsonEncode(meal.ingredients),
        'measures': jsonEncode(meal.measures),
        'source': meal.source,
      };

  Meal _fromMap(Map<String, dynamic> map) => Meal(
        id: map['id'],
        name: map['name'],
        category: map['category'],
        area: map['area'],
        instructions: map['instructions'],
        thumbnail: map['thumbnail'],
        tags: map['tags'],
        youtube: map['youtube'],
        ingredients: List<String>.from(jsonDecode(map['ingredients'])),
        measures: List<String>.from(jsonDecode(map['measures'])),
        source: map['source'],
      );
}