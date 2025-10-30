import '../../domain/entities/weather.dart';

class WeatherModel extends Weather {
  const WeatherModel({
    required super.cityName,
    required super.country,
    required super.latitude,
    required super.longitude,
    required super.temperature,
    required super.feelsLike,
    required super.tempMin,
    required super.tempMax,
    required super.pressure,
    required super.humidity,
    required super.weatherMain,
    required super.weatherDescription,
    required super.weatherIcon,
    required super.windSpeed,
    required super.windDegree,
    required super.cloudiness,
    required super.visibility,
    required super.sunrise,
    required super.sunset,
    required super.dateTime,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    
    final weatherData = json['weather'][0];

    
    final temp = (json['main']['temp'] as num).toDouble();
    final feelsLike = (json['main']['feels_like'] as num).toDouble();
    final tempMin = (json['main']['temp_min'] as num).toDouble();
    final tempMax = (json['main']['temp_max'] as num).toDouble();

    return WeatherModel(
      cityName: json['name'] as String,
      country: json['sys']['country'] as String,
      latitude: (json['coord']['lat'] as num).toDouble(),
      longitude: (json['coord']['lon'] as num).toDouble(),
      temperature: temp,
      feelsLike: feelsLike,
      tempMin: tempMin,
      tempMax: tempMax,
      pressure: json['main']['pressure'] as int,
      humidity: json['main']['humidity'] as int,
      weatherMain: weatherData['main'] as String,
      weatherDescription: weatherData['description'] as String,
      weatherIcon: weatherData['icon'] as String,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      windDegree: json['wind']['deg'] as int,
      cloudiness: json['clouds']['all'] as int,
      visibility: json['visibility'] as int,
      sunrise: DateTime.fromMillisecondsSinceEpoch(
        (json['sys']['sunrise'] as int) * 1000,
      ),
      sunset: DateTime.fromMillisecondsSinceEpoch(
        (json['sys']['sunset'] as int) * 1000,
      ),
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] as int) * 1000,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coord': {
        'lon': longitude,
        'lat': latitude,
      },
      'weather': [
        {
          'main': weatherMain,
          'description': weatherDescription,
          'icon': weatherIcon,
        }
      ],
      'main': {
        'temp': temperature,
        'feels_like': feelsLike,
        'temp_min': tempMin,
        'temp_max': tempMax,
        'pressure': pressure,
        'humidity': humidity,
      },
      'wind': {
        'speed': windSpeed,
        'deg': windDegree,
      },
      'clouds': {
        'all': cloudiness,
      },
      'visibility': visibility,
      'sys': {
        'country': country,
        'sunrise': sunrise.millisecondsSinceEpoch ~/ 1000,
        'sunset': sunset.millisecondsSinceEpoch ~/ 1000,
      },
      'dt': dateTime.millisecondsSinceEpoch ~/ 1000,
      'name': cityName,
    };
  }
}