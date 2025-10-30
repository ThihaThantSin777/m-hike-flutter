import 'package:m_hike/features/hike_management/data/model/hike_model.dart';

abstract class HikeLocalDataSource {
  
  Future<List<HikeModel>> getAllHikes();

  
  Future<HikeModel> getHikeById(int id);

  
  Future<int> insertHike(HikeModel hike);

  
  Future<void> updateHike(HikeModel hike);

  
  Future<void> deleteHike(int id);

  
  Future<void> deleteAllHikes();

  
  Future<List<HikeModel>> searchHikesByName(String name);
}