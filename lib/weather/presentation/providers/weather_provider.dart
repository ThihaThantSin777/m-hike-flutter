import 'package:flutter/foundation.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/weather.dart';
import '../../domain/usecases/get_weather_by_location.dart';

enum WeatherStatus { initial, loading, loaded, error }

class WeatherProvider extends ChangeNotifier {
  final GetWeatherByLocation getWeatherByLocation;

  WeatherProvider({required this.getWeatherByLocation});

  
  Weather? _currentWeather;
  WeatherStatus _status = WeatherStatus.initial;
  String? _errorMessage;
  String? _lastSearchedLocation;

  
  Weather? get currentWeather => _currentWeather;
  WeatherStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get lastSearchedLocation => _lastSearchedLocation;
  bool get isLoading => _status == WeatherStatus.loading;
  bool get hasError => _status == WeatherStatus.error;
  bool get hasData => _status == WeatherStatus.loaded && _currentWeather != null;

  
  Future<void> fetchWeather(String location) async {
    if (location.trim().isEmpty) {
      _errorMessage = 'Please enter a location';
      notifyListeners();
      return;
    }

    _status = WeatherStatus.loading;
    _errorMessage = null;
    _lastSearchedLocation = location;
    notifyListeners();

    final result = await getWeatherByLocation(
      GetWeatherByLocationParams(location),
    );

    result.fold(
          (failure) {
        _status = WeatherStatus.error;
        _errorMessage = _mapFailureToMessage(failure);
        _currentWeather = null;
      },
          (weather) {
        _currentWeather = weather;
        _status = WeatherStatus.loaded;
        _errorMessage = null;
      },
    );

    notifyListeners();
  }

  
  void clearWeather() {
    _currentWeather = null;
    _status = WeatherStatus.initial;
    _errorMessage = null;
    _lastSearchedLocation = null;
    notifyListeners();
  }

  
  Future<void> retry() async {
    if (_lastSearchedLocation != null) {
      await fetchWeather(_lastSearchedLocation!);
    }
  }

  
  String _mapFailureToMessage(Failure failure) {
    if (failure is NetworkFailure) {
      return 'No internet connection. Please check your network.';
    } else if (failure is ServerFailure) {
      return failure.message;
    } else {
      return 'Failed to fetch weather data';
    }
  }
}