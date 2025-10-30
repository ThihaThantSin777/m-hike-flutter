import 'package:flutter/foundation.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/hike.dart';
import '../../domain/usecases/add_hike.dart';
import '../../domain/usecases/delete_all_hikes.dart';
import '../../domain/usecases/delete_hike.dart';
import '../../domain/usecases/get_all_hikes.dart';
import '../../domain/usecases/get_hike_by_id.dart';
import '../../domain/usecases/search_hikes_by_name.dart';
import '../../domain/usecases/update_hike.dart';

enum HikeStatus { initial, loading, loaded, error, empty }

class HikeProvider extends ChangeNotifier {
  final GetAllHikes getAllHikes;
  final GetHikeById getHikeById;
  final AddHike addHike;
  final UpdateHike updateHike;
  final DeleteHike deleteHike;
  final DeleteAllHikes deleteAllHikes;
  final SearchHikesByName searchHikesByName;

  HikeProvider({
    required this.getAllHikes,
    required this.getHikeById,
    required this.addHike,
    required this.updateHike,
    required this.deleteHike,
    required this.deleteAllHikes,
    required this.searchHikesByName,
  });

  
  List<Hike> _hikes = [];
  Hike? _selectedHike;
  HikeStatus _status = HikeStatus.initial;
  String? _errorMessage;
  bool _isSearching = false;

  
  List<Hike> get hikes => _hikes;
  Hike? get selectedHike => _selectedHike;
  HikeStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == HikeStatus.loading;
  bool get isSearching => _isSearching;
  bool get hasError => _status == HikeStatus.error;
  bool get isEmpty => _status == HikeStatus.empty;

  
  Future<void> loadHikes() async {
    _status = HikeStatus.loading;
    _errorMessage = null;
    notifyListeners();

    final result = await getAllHikes(NoParams());

    result.fold(
          (failure) {
        _status = HikeStatus.error;
        _errorMessage = _mapFailureToMessage(failure);
      },
          (hikes) {
        _hikes = hikes;
        _status = hikes.isEmpty ? HikeStatus.empty : HikeStatus.loaded;
      },
    );

    notifyListeners();
  }

  
  Future<void> loadHikeById(int id) async {
    _status = HikeStatus.loading;
    _errorMessage = null;
    notifyListeners();

    final result = await getHikeById(GetHikeByIdParams(id));

    result.fold(
          (failure) {
        _status = HikeStatus.error;
        _errorMessage = _mapFailureToMessage(failure);
        _selectedHike = null;
      },
          (hike) {
        _selectedHike = hike;
        _status = HikeStatus.loaded;
      },
    );

    notifyListeners();
  }

  
  Future<bool> addNewHike(Hike hike) async {
    _errorMessage = null;

    final result = await addHike(AddHikeParams(hike));

    return result.fold(
          (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        notifyListeners();
        return false;
      },
          (id) {
        
        loadHikes();
        return true;
      },
    );
  }

  
  Future<bool> updateExistingHike(Hike hike) async {
    _errorMessage = null;

    final result = await updateHike(UpdateHikeParams(hike));

    return result.fold(
          (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        notifyListeners();
        return false;
      },
          (_) {
        
        loadHikes();
        return true;
      },
    );
  }

  
  Future<bool> deleteHikeById(int id) async {
    _errorMessage = null;

    final result = await deleteHike(DeleteHikeParams(id));

    return result.fold(
          (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        notifyListeners();
        return false;
      },
          (_) {
        
        loadHikes();
        return true;
      },
    );
  }

  
  Future<bool> deleteAllHikesData() async {
    _errorMessage = null;

    final result = await deleteAllHikes(NoParams());

    return result.fold(
          (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        notifyListeners();
        return false;
      },
          (_) {
        _hikes = [];
        _status = HikeStatus.empty;
        notifyListeners();
        return true;
      },
    );
  }

  
  Future<void> searchHikes(String name) async {
    if (name.trim().isEmpty) {
      loadHikes();
      return;
    }

    _isSearching = true;
    _status = HikeStatus.loading;
    _errorMessage = null;
    notifyListeners();

    final result = await searchHikesByName(SearchHikesByNameParams(name));

    result.fold(
          (failure) {
        _status = HikeStatus.error;
        _errorMessage = _mapFailureToMessage(failure);
      },
          (hikes) {
        _hikes = hikes;
        _status = hikes.isEmpty ? HikeStatus.empty : HikeStatus.loaded;
      },
    );

    _isSearching = false;
    notifyListeners();
  }

  
  void clearSearch() {
    _isSearching = false;
    loadHikes();
  }

  
  void clearSelectedHike() {
    _selectedHike = null;
    notifyListeners();
  }

  
  String _mapFailureToMessage(Failure failure) {
    if (failure is DatabaseFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return 'No internet connection';
    } else if (failure is ServerFailure) {
      return failure.message;
    } else {
      return 'Unexpected error occurred';
    }
  }
}