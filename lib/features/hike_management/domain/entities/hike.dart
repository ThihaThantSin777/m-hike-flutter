import 'package:equatable/equatable.dart';

class Hike extends Equatable {
  final int? id;
  final String name;
  final String location;
  final DateTime date;
  final bool parkingAvailable;
  final double length; 
  final String difficulty;
  final String? description;
  final String? estimatedDuration; 
  final double? elevationGain; 
  final DateTime createdAt;

  const Hike({
    this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.parkingAvailable,
    required this.length,
    required this.difficulty,
    this.description,
    this.estimatedDuration,
    this.elevationGain,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    location,
    date,
    parkingAvailable,
    length,
    difficulty,
    description,
    estimatedDuration,
    elevationGain,
    createdAt,
  ];

  Hike copyWith({
    int? id,
    String? name,
    String? location,
    DateTime? date,
    bool? parkingAvailable,
    double? length,
    String? difficulty,
    String? description,
    String? estimatedDuration,
    double? elevationGain,
    DateTime? createdAt,
  }) {
    return Hike(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      date: date ?? this.date,
      parkingAvailable: parkingAvailable ?? this.parkingAvailable,
      length: length ?? this.length,
      difficulty: difficulty ?? this.difficulty,
      description: description ?? this.description,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      elevationGain: elevationGain ?? this.elevationGain,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}