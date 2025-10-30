import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:m_hike/weather/data/datasources/weather_remote_datasource.dart';
import 'package:m_hike/weather/data/datasources/weather_remote_datasource_impl.dart';
import 'package:m_hike/weather/data/repositories/weather_repository_impl.dart';
import 'package:m_hike/weather/domain/repositories/weather_repository.dart';
import 'package:m_hike/weather/domain/usecases/get_weather_by_location.dart';
import 'package:m_hike/weather/presentation/providers/weather_provider.dart';
import 'core/database/database_helper.dart';
import 'core/network/api_client.dart';
import 'core/network/network_info.dart';
import 'features/hike_management/data/datasources/hike_local_datasource.dart';
import 'features/hike_management/data/datasources/hike_local_datasource_impl.dart';
import 'features/hike_management/data/repositories/hike_repository_impl.dart';
import 'features/hike_management/domain/repositories/hike_repository.dart';
import 'features/hike_management/domain/usecases/add_hike.dart';
import 'features/hike_management/domain/usecases/delete_all_hikes.dart';
import 'features/hike_management/domain/usecases/delete_hike.dart';
import 'features/hike_management/domain/usecases/get_all_hikes.dart';
import 'features/hike_management/domain/usecases/get_hike_by_id.dart';
import 'features/hike_management/domain/usecases/search_hikes_by_name.dart';
import 'features/hike_management/domain/usecases/update_hike.dart';
import 'features/hike_management/presentation/providers/hike_form_provider.dart';
import 'features/hike_management/presentation/providers/hike_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  
  
  sl.registerFactory(
        () => HikeProvider(
      getAllHikes: sl(),
      getHikeById: sl(),
      addHike: sl(),
      updateHike: sl(),
      deleteHike: sl(),
      deleteAllHikes: sl(),
      searchHikesByName: sl(),
    ),
  );

  sl.registerFactory(() => HikeFormProvider());

  
  sl.registerLazySingleton(() => GetAllHikes(sl()));
  sl.registerLazySingleton(() => GetHikeById(sl()));
  sl.registerLazySingleton(() => AddHike(sl()));
  sl.registerLazySingleton(() => UpdateHike(sl()));
  sl.registerLazySingleton(() => DeleteHike(sl()));
  sl.registerLazySingleton(() => DeleteAllHikes(sl()));
  sl.registerLazySingleton(() => SearchHikesByName(sl()));

  
  sl.registerLazySingleton<HikeRepository>(
        () => HikeRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  
  sl.registerLazySingleton<HikeLocalDataSource>(
        () => HikeLocalDataSourceImpl(sl()),
  );

  
  
  sl.registerFactory(
        () => WeatherProvider(
      getWeatherByLocation: sl(),
    ),
  );

  
  sl.registerLazySingleton(() => GetWeatherByLocation(sl()));

  
  sl.registerLazySingleton<WeatherRepository>(
        () => WeatherRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  
  sl.registerLazySingleton<WeatherRemoteDataSource>(
        () => WeatherRemoteDataSourceImpl(sl()),
  );

  
  
  sl.registerLazySingleton(() => DatabaseHelper());

  
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton<ApiClient>(() => ApiClientImpl(sl()));

  
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => Connectivity());
}