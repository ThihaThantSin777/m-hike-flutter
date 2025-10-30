import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hike.dart';
import '../repositories/hike_repository.dart';

class GetHikeById implements UseCase<Hike, GetHikeByIdParams> {
  final HikeRepository repository;

  GetHikeById(this.repository);

  @override
  Future<Either<Failure, Hike>> call(GetHikeByIdParams params) async {
    return await repository.getHikeById(params.id);
  }
}

class GetHikeByIdParams extends Equatable {
  final int id;

  const GetHikeByIdParams(this.id);

  @override
  List<Object> get props => [id];
}