import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, Weather>> getWeatherByLocation(String location) async {
    
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }

    try {
      final weather = await remoteDataSource.getWeatherByLocation(location);
      return Right(weather);
    } on ServerException catch (e) {
      
      String errorMessage = e.message;

      if (errorMessage.toLowerCase().contains('city not found')) {
        errorMessage = 'City not found. Please check the location name.';
      } else if (errorMessage.toLowerCase().contains('invalid api key')) {
        errorMessage = 'Weather service configuration error.';
      } else if (errorMessage.toLowerCase().contains('api key')) {
        errorMessage = 'Weather service authentication failed.';
      }

      return Left(ServerFailure(errorMessage));
    } catch (e) {
      return Left(ServerFailure('Failed to fetch weather data: ${e.toString()}'));
    }
  }
}