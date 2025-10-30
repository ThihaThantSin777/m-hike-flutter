import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/hike.dart';

class HikeFormProvider extends ChangeNotifier {
  
  final TextEditingController nameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController lengthController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController estimatedDurationController = TextEditingController();
  final TextEditingController elevationGainController = TextEditingController();

  
  DateTime? _selectedDate;
  bool _parkingAvailable = false;
  String _selectedDifficulty = 'Easy';
  bool _isEditMode = false;
  Hike? _editingHike;

  
  String? _nameError;
  String? _locationError;
  String? _dateError;
  String? _lengthError;

  
  DateTime? get selectedDate => _selectedDate;
  bool get parkingAvailable => _parkingAvailable;
  String get selectedDifficulty => _selectedDifficulty;
  bool get isEditMode => _isEditMode;
  Hike? get editingHike => _editingHike;

  String? get nameError => _nameError;
  String? get locationError => _locationError;
  String? get dateError => _dateError;
  String? get lengthError => _lengthError;

  bool get isFormValid =>
      _nameError == null &&
          _locationError == null &&
          _dateError == null &&
          _lengthError == null &&
          nameController.text.isNotEmpty &&
          locationController.text.isNotEmpty &&
          lengthController.text.isNotEmpty &&
          _selectedDate != null;

  
  void initializeForEdit(Hike hike) {
    _isEditMode = true;
    _editingHike = hike;

    nameController.text = hike.name;
    locationController.text = hike.location;
    lengthController.text = hike.length.toString();
    descriptionController.text = hike.description ?? '';
    estimatedDurationController.text = hike.estimatedDuration ?? '';
    elevationGainController.text = hike.elevationGain?.toString() ?? '';

    _selectedDate = hike.date;
    _parkingAvailable = hike.parkingAvailable;
    _selectedDifficulty = hike.difficulty;

    notifyListeners();
  }

  
  void initializeForNew() {
    _isEditMode = false;
    _editingHike = null;
    clearForm();
  }

  
  void setDate(DateTime date) {
    _selectedDate = date;
    _dateError = Validators.validateDate(date);
    notifyListeners();
  }

  
  void setParkingAvailable(bool value) {
    _parkingAvailable = value;
    notifyListeners();
  }

  
  void setDifficulty(String difficulty) {
    _selectedDifficulty = difficulty;
    notifyListeners();
  }

  
  void validateName() {
    _nameError = Validators.validateName(nameController.text);
    notifyListeners();
  }

  
  void validateLocation() {
    _locationError = Validators.validateLocation(locationController.text);
    notifyListeners();
  }

  
  void validateLength() {
    _lengthError = Validators.validateLength(lengthController.text);
    notifyListeners();
  }

  
  bool validateAll() {
    _nameError = Validators.validateName(nameController.text);
    _locationError = Validators.validateLocation(locationController.text);
    _dateError = Validators.validateDate(_selectedDate);
    _lengthError = Validators.validateLength(lengthController.text);

    notifyListeners();

    return isFormValid;
  }

  
  Hike buildHike() {
    final now = DateTime.now();

    return Hike(
      id: _editingHike?.id,
      name: nameController.text.trim(),
      location: locationController.text.trim(),
      date: _selectedDate!,
      parkingAvailable: _parkingAvailable,
      length: double.parse(lengthController.text.trim()),
      difficulty: _selectedDifficulty,
      description: descriptionController.text.trim().isEmpty
          ? null
          : descriptionController.text.trim(),
      estimatedDuration: estimatedDurationController.text.trim().isEmpty
          ? null
          : estimatedDurationController.text.trim(),
      elevationGain: elevationGainController.text.trim().isEmpty
          ? null
          : double.tryParse(elevationGainController.text.trim()),
      createdAt: _editingHike?.createdAt ?? now,
    );
  }

  
  void clearForm() {
    nameController.clear();
    locationController.clear();
    lengthController.clear();
    descriptionController.clear();
    estimatedDurationController.clear();
    elevationGainController.clear();

    _selectedDate = null;
    _parkingAvailable = false;
    _selectedDifficulty = 'Easy';

    _nameError = null;
    _locationError = null;
    _dateError = null;
    _lengthError = null;

    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    locationController.dispose();
    lengthController.dispose();
    descriptionController.dispose();
    estimatedDurationController.dispose();
    elevationGainController.dispose();
    super.dispose();
  }
}