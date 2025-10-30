import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/hike.dart';

abstract class HikeRepository {
  Future<Either<Failure, List<Hike>>> getAllHikes();
  Future<Either<Failure, Hike>> getHikeById(int id);
  Future<Either<Failure, int>> addHike(Hike hike);
  Future<Either<Failure, void>> updateHike(Hike hike);
  Future<Either<Failure, void>> deleteHike(int id);
  Future<Either<Failure, void>> deleteAllHikes();
  Future<Either<Failure, List<Hike>>> searchHikesByName(String name);
}