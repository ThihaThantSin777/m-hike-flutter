import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hike.dart';
import '../repositories/hike_repository.dart';

class SearchHikesByName implements UseCase<List<Hike>, SearchHikesByNameParams> {
  final HikeRepository repository;

  SearchHikesByName(this.repository);

  @override
  Future<Either<Failure, List<Hike>>> call(SearchHikesByNameParams params) async {
    return await repository.searchHikesByName(params.name);
  }
}

class SearchHikesByNameParams extends Equatable {
  final String name;

  const SearchHikesByNameParams(this.name);

  @override
  List<Object> get props => [name];
}