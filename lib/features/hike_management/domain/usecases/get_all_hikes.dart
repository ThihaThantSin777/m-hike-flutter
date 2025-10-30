import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hike.dart';
import '../repositories/hike_repository.dart';

class GetAllHikes implements UseCase<List<Hike>, NoParams> {
  final HikeRepository repository;

  GetAllHikes(this.repository);

  @override
  Future<Either<Failure, List<Hike>>> call(NoParams params) async {
    return await repository.getAllHikes();
  }
}