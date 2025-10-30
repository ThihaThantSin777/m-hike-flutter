import 'package:intl/intl.dart';
import '../../domain/entities/hike.dart';

class HikeModel extends Hike {
  const HikeModel({
    super.id,
    required super.name,
    required super.location,
    required super.date,
    required super.parkingAvailable,
    required super.length,
    required super.difficulty,
    super.description,
    super.estimatedDuration,
    super.elevationGain,
    required super.createdAt,
  });

  
  factory HikeModel.fromEntity(Hike hike) {
    return HikeModel(
      id: hike.id,
      name: hike.name,
      location: hike.location,
      date: hike.date,
      parkingAvailable: hike.parkingAvailable,
      length: hike.length,
      difficulty: hike.difficulty,
      description: hike.description,
      estimatedDuration: hike.estimatedDuration,
      elevationGain: hike.elevationGain,
      createdAt: hike.createdAt,
    );
  }

  
  factory HikeModel.fromJson(Map<String, dynamic> json) {
    return HikeModel(
      id: json['id'] as int?,
      name: json['name'] as String,
      location: json['location'] as String,
      date: DateTime.parse(json['date'] as String),
      parkingAvailable: json['parking_available'] == 1,
      length: (json['length'] as num).toDouble(),
      difficulty: json['difficulty'] as String,
      description: json['description'] as String?,
      estimatedDuration: json['estimated_duration'] as String?,
      elevationGain: json['elevation_gain'] != null
          ? (json['elevation_gain'] as num).toDouble()
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  
  factory HikeModel.fromMap(Map<String, dynamic> map) {
    return HikeModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      location: map['location'] as String,
      date: DateTime.parse(map['date'] as String),
      parkingAvailable: map['parking_available'] == 1,
      length: (map['length'] as num).toDouble(),
      difficulty: map['difficulty'] as String,
      description: map['description'] as String?,
      estimatedDuration: map['estimated_duration'] as String?,
      elevationGain: map['elevation_gain'] != null
          ? (map['elevation_gain'] as num).toDouble()
          : null,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  
  Map<String, dynamic> toJson() {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    final DateFormat dateTimeFormatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    return {
      if (id != null) 'id': id,
      'name': name,
      'location': location,
      'date': formatter.format(date),
      'parking_available': parkingAvailable ? 1 : 0,
      'length': length,
      'difficulty': difficulty,
      'description': description,
      'estimated_duration': estimatedDuration,
      'elevation_gain': elevationGain,
      'created_at': dateTimeFormatter.format(createdAt),
    };
  }

  
  Map<String, dynamic> toMap() {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    final DateFormat dateTimeFormatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    return {
      if (id != null) 'id': id,
      'name': name,
      'location': location,
      'date': formatter.format(date),
      'parking_available': parkingAvailable ? 1 : 0,
      'length': length,
      'difficulty': difficulty,
      'description': description,
      'estimated_duration': estimatedDuration,
      'elevation_gain': elevationGain,
      'created_at': dateTimeFormatter.format(createdAt),
    };
  }
}