import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

class GetWeatherByLocation implements UseCase<Weather, GetWeatherByLocationParams> {
  final WeatherRepository repository;

  GetWeatherByLocation(this.repository);

  @override
  Future<Either<Failure, Weather>> call(GetWeatherByLocationParams params) async {
    return await repository.getWeatherByLocation(params.location);
  }
}

class GetWeatherByLocationParams extends Equatable {
  final String location;

  const GetWeatherByLocationParams(this.location);

  @override
  List<Object> get props => [location];
}