class AppConstants {
  static const String databaseName = 'mhike.db';
  static const int databaseVersion = 1;

  static const String hikeTable = 'hikes';

  static const String weatherApiKey = '394dbc95b0a0ff411b957beb76f7eb3e';
  static const String weatherBaseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String weatherLanguage = 'mm';

  static const int minNameLength = 3;
  static const int maxNameLength = 100;
  static const int minLocationLength = 3;

  static const List<String> difficultyLevels = [
    'Easy',
    'Moderate',
    'Hard',
    'Expert',
  ];
}
