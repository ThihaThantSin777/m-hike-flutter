import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hike.dart';
import '../repositories/hike_repository.dart';

class AddHike implements UseCase<int, AddHikeParams> {
  final HikeRepository repository;

  AddHike(this.repository);

  @override
  Future<Either<Failure, int>> call(AddHikeParams params) async {
    return await repository.addHike(params.hike);
  }
}

class AddHikeParams extends Equatable {
  final Hike hike;

  const AddHikeParams(this.hike);

  @override
  List<Object> get props => [hike];
}