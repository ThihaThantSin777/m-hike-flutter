import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hike.dart';
import '../repositories/hike_repository.dart';

class UpdateHike implements UseCase<void, UpdateHikeParams> {
  final HikeRepository repository;

  UpdateHike(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateHikeParams params) async {
    return await repository.updateHike(params.hike);
  }
}

class UpdateHikeParams extends Equatable {
  final Hike hike;

  const UpdateHikeParams(this.hike);

  @override
  List<Object> get props => [hike];
}