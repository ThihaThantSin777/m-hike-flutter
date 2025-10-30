import 'package:flutter/cupertino.dart';
import 'package:m_hike/features/hike_management/data/model/hike_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../utils/constants.dart';
import 'database_tables.dart';
import 'database_seeder.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, AppConstants.databaseName);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(DatabaseTables.createHikeTable);
  }

  Future<void> resetDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, AppConstants.databaseName);

    await deleteDatabase(path);
    _database = null;
  }

  
  Future<void> seedDatabase() async {
    final db = await database;

    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM ${AppConstants.hikeTable}'),
    );

    if (count != null && count > 0) {
      debugPrint('Database already contains $count hikes. Skipping seed.');
      return;
    }

    debugPrint('Seeding database with sample hikes...');

    final sampleHikes = DatabaseSeeder.getSampleHikes();

    for (final hike in sampleHikes) {
      final hikeModel = HikeModel.fromEntity(hike);
      await db.insert(
        AppConstants.hikeTable,
        hikeModel.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    debugPrint('Successfully seeded ${sampleHikes.length} hikes!');
  }

  
  Future<void> reseedDatabase() async {
    final db = await database;

    debugPrint('Clearing existing data...');
    await db.delete(AppConstants.hikeTable);

    debugPrint('Reseeding database...');
    await seedDatabase();
  }
}
