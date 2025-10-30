import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  final String cityName;
  final String country;
  final double latitude;
  final double longitude;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int humidity;
  final String weatherMain;
  final String weatherDescription;
  final String weatherIcon;
  final double windSpeed;
  final int windDegree;
  final int cloudiness;
  final int visibility;
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime dateTime;

  const Weather({
    required this.cityName,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
    required this.weatherMain,
    required this.weatherDescription,
    required this.weatherIcon,
    required this.windSpeed,
    required this.windDegree,
    required this.cloudiness,
    required this.visibility,
    required this.sunrise,
    required this.sunset,
    required this.dateTime,
  });

  String get temperatureFormatted => '${temperature.toStringAsFixed(1)}°C';

  @override
  List<Object?> get props => [
    cityName,
    country,
    latitude,
    longitude,
    temperature,
    feelsLike,
    tempMin,
    tempMax,
    pressure,
    humidity,
    weatherMain,
    weatherDescription,
    weatherIcon,
    windSpeed,
    windDegree,
    cloudiness,
    visibility,
    sunrise,
    sunset,
    dateTime,
  ];
}
