import 'package:m_hike/features/hike_management/data/model/hike_model.dart';
import 'package:sqflite/sqflite.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../core/utils/constants.dart';
import 'package:m_hike/core/errors/exceptions.dart' as exc;
import 'hike_local_datasource.dart';

class HikeLocalDataSourceImpl implements HikeLocalDataSource {
  final DatabaseHelper databaseHelper;

  HikeLocalDataSourceImpl(this.databaseHelper);

  @override
  Future<List<HikeModel>> getAllHikes() async {
    try {
      final db = await databaseHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        AppConstants.hikeTable,
        orderBy: 'created_at DESC',
      );

      return List.generate(maps.length, (i) => HikeModel.fromMap(maps[i]));
    } catch (e) {
      throw exc.DatabaseException('Failed to get hikes: ${e.toString()}');
    }
  }

  @override
  Future<HikeModel> getHikeById(int id) async {
    try {
      final db = await databaseHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        AppConstants.hikeTable,
        where: 'id = ?',
        whereArgs: [id],
      );

      if (maps.isEmpty) {
        throw exc.DatabaseException('Hike with id $id not found');
      }

      return HikeModel.fromMap(maps.first);
    } catch (e) {
      throw exc.DatabaseException('Failed to get hike: ${e.toString()}');
    }
  }

  @override
  Future<int> insertHike(HikeModel hike) async {
    try {
      final db = await databaseHelper.database;
      final id = await db.insert(
        AppConstants.hikeTable,
        hike.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      return id;
    } catch (e) {
      throw exc.DatabaseException('Failed to insert hike: ${e.toString()}');
    }
  }

  @override
  Future<void> updateHike(HikeModel hike) async {
    try {
      final db = await databaseHelper.database;
      await db.update(
        AppConstants.hikeTable,
        hike.toMap(),
        where: 'id = ?',
        whereArgs: [hike.id],
      );
    } catch (e) {
      throw exc.DatabaseException('Failed to update hike: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteHike(int id) async {
    try {
      final db = await databaseHelper.database;
      await db.delete(
        AppConstants.hikeTable,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw exc.DatabaseException('Failed to delete hike: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteAllHikes() async {
    try {
      final db = await databaseHelper.database;
      await db.delete(AppConstants.hikeTable);
    } catch (e) {
      throw exc.DatabaseException('Failed to delete all hikes: ${e.toString()}');
    }
  }

  @override
  Future<List<HikeModel>> searchHikesByName(String name) async {
    try {
      final db = await databaseHelper.database;
      final List<Map<String, dynamic>> maps = await db.query(
        AppConstants.hikeTable,
        where: 'name LIKE ?',
        whereArgs: ['%$name%'],
        orderBy: 'created_at DESC',
      );

      return List.generate(maps.length, (i) => HikeModel.fromMap(maps[i]));
    } catch (e) {
      throw exc.DatabaseException('Failed to search hikes: ${e.toString()}');
    }
  }
}