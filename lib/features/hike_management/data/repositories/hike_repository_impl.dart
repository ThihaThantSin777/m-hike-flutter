import 'package:dartz/dartz.dart';
import 'package:m_hike/features/hike_management/data/model/hike_model.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/hike.dart';
import '../../domain/repositories/hike_repository.dart';
import '../datasources/hike_local_datasource.dart';

class HikeRepositoryImpl implements HikeRepository {
  final HikeLocalDataSource localDataSource;

  HikeRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Hike>>> getAllHikes() async {
    try {
      final hikes = await localDataSource.getAllHikes();
      return Right(hikes);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Hike>> getHikeById(int id) async {
    try {
      final hike = await localDataSource.getHikeById(id);
      return Right(hike);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, int>> addHike(Hike hike) async {
    try {
      final hikeModel = HikeModel.fromEntity(hike);
      final id = await localDataSource.insertHike(hikeModel);
      return Right(id);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateHike(Hike hike) async {
    try {
      final hikeModel = HikeModel.fromEntity(hike);
      await localDataSource.updateHike(hikeModel);
      return const Right(null);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteHike(int id) async {
    try {
      await localDataSource.deleteHike(id);
      return const Right(null);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAllHikes() async {
    try {
      await localDataSource.deleteAllHikes();
      return const Right(null);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Hike>>> searchHikesByName(String name) async {
    try {
      final hikes = await localDataSource.searchHikesByName(name);
      return Right(hikes);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure('Unexpected error: ${e.toString()}'));
    }
  }
}