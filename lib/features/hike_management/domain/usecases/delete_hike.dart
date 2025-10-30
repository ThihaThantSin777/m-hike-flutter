import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/hike_repository.dart';

class DeleteHike implements UseCase<void, DeleteHikeParams> {
  final HikeRepository repository;

  DeleteHike(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteHikeParams params) async {
    return await repository.deleteHike(params.id);
  }
}

class DeleteHikeParams extends Equatable {
  final int id;

  const DeleteHikeParams(this.id);

  @override
  List<Object> get props => [id];
}