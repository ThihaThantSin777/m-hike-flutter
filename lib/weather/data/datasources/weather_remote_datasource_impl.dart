import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/utils/constants.dart';
import '../models/weather_model.dart';
import 'weather_remote_datasource.dart';

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final ApiClient apiClient;

  WeatherRemoteDataSourceImpl(this.apiClient);

  @override
  Future<WeatherModel> getWeatherByLocation(String location) async {
    try {
      
      final url = '${AppConstants.weatherBaseUrl}/weather'
          '?appid=${AppConstants.weatherApiKey}'
          '&lang=${AppConstants.weatherLanguage}'
          '&q=$location'
          '&units=metric'; 

      final response = await apiClient.get(url);

      
      if (response['cod'] != null && response['cod'] != 200) {
        final errorMessage = response['message'] ?? 'Unknown error';
        throw ServerException(errorMessage);
      }

      return WeatherModel.fromJson(response);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to fetch weather: ${e.toString()}');
    }
  }
}