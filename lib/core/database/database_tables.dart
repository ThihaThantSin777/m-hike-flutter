import '../utils/constants.dart';

class DatabaseTables {
  static const String createHikeTable = '''
    CREATE TABLE ${AppConstants.hikeTable} (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      location TEXT NOT NULL,
      date TEXT NOT NULL,
      parking_available INTEGER NOT NULL,
      length REAL NOT NULL,
      difficulty TEXT NOT NULL,
      description TEXT,
      estimated_duration TEXT,
      elevation_gain REAL,
      created_at TEXT NOT NULL
    )
  ''';
}