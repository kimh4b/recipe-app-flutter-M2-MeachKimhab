import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get database async {
    _db ??= await _initDatabase();
    return _db!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'recipe_finder.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favourite_meals (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            category TEXT NOT NULL,
            area TEXT NOT NULL,
            instructions TEXT NOT NULL,
            thumbnail TEXT NOT NULL,
            tags TEXT,
            youtube TEXT,
            ingredients TEXT NOT NULL,
            measures TEXT NOT NULL,
            source TEXT
          )
        ''');
      },
    );
  }
}