import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m_hike/features/hike_management/presentation/pages/hike_list_page.dart';
import 'package:m_hike/weather/presentation/providers/weather_provider.dart';
import 'package:m_hike/weather/presentation/widgets/weather_card.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/constants.dart';
import '../../domain/entities/hike.dart';
import '../providers/hike_form_provider.dart';
import '../providers/hike_provider.dart';

class AddEditHikePage extends StatefulWidget {
  final Hike? hike;

  const AddEditHikePage({super.key, this.hike});

  @override
  State<AddEditHikePage> createState() => _AddEditHikePageState();
}

class _AddEditHikePageState extends State<AddEditHikePage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final formProvider = context.read<HikeFormProvider>();
      if (widget.hike != null) {
        formProvider.initializeForEdit(widget.hike!);
      } else {
        formProvider.initializeForNew();
      }
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildGradientAppBar(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1565C0).withValues(alpha: 0.05),
              Colors.white,
              Colors.white,
            ],
          ),
        ),
        child: Consumer<HikeFormProvider>(
          builder: (context, formProvider, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 100, 
                    bottom: 24,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        
                        _buildHeader(),
                        const SizedBox(height: 24),

                        
                        _buildAnimatedField(
                          child: _buildStyledTextField(
                            controller: formProvider.nameController,
                            label: 'Hike Name',
                            hint: 'e.g., Snowdon Peak',
                            icon: Icons.hiking,
                            errorText: formProvider.nameError,
                            onChanged: (_) => formProvider.validateName(),
                            textCapitalization: TextCapitalization.words,
                          ),
                          index: 0,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _buildStyledTextField(
                                  controller: formProvider.locationController,
                                  label: 'Location',
                                  hint: 'e.g., Yangon, Myanmar',
                                  icon: Icons.location_on,
                                  errorText: formProvider.locationError,
                                  onChanged: (_) =>
                                      formProvider.validateLocation(),
                                  textCapitalization: TextCapitalization.words,
                                ),
                              ),
                              const SizedBox(width: 12),
                              _buildWeatherButton(formProvider),
                            ],
                          ),
                          index: 1,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildWeatherSection(),
                          index: 2,
                        ),

                        
                        _buildAnimatedField(
                          child: _buildDateField(formProvider),
                          index: 3,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildParkingSwitch(formProvider),
                          index: 4,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildStyledTextField(
                            controller: formProvider.lengthController,
                            label: 'Length (km)',
                            hint: 'e.g., 5.5',
                            icon: Icons.straighten,
                            suffixText: 'km',
                            errorText: formProvider.lengthError,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            onChanged: (_) => formProvider.validateLength(),
                          ),
                          index: 5,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildDifficultyDropdown(formProvider),
                          index: 6,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildStyledTextField(
                            controller:
                                formProvider.estimatedDurationController,
                            label: 'Estimated Duration (Optional)',
                            hint: 'e.g., 3 hours',
                            icon: Icons.access_time,
                            textCapitalization: TextCapitalization.sentences,
                          ),
                          index: 7,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildStyledTextField(
                            controller: formProvider.elevationGainController,
                            label: 'Elevation Gain (m) (Optional)',
                            hint: 'e.g., 500',
                            icon: Icons.landscape,
                            suffixText: 'meters',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                          ),
                          index: 8,
                        ),
                        const SizedBox(height: 16),

                        
                        _buildAnimatedField(
                          child: _buildStyledTextField(
                            controller: formProvider.descriptionController,
                            label: 'Description (Optional)',
                            hint: 'Add any notes or details about the hike...',
                            icon: Icons.description,
                            maxLines: 4,
                            textCapitalization: TextCapitalization.sentences,
                          ),
                          index: 9,
                        ),
                        const SizedBox(height: 32),

                        
                        _buildAnimatedField(
                          child: _buildSaveButton(formProvider),
                          index: 10,
                        ),
                        const SizedBox(height: 12),

                        
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF1565C0,
                              ).withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '* Required fields',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF1565C0),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildGradientAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
          ),
        ),
      ),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      title: Text(
        widget.hike != null ? 'Edit Hike' : 'Add New Hike',
        style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1565C0).withValues(alpha: 0.1),
            const Color(0xFF0D47A1).withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF1565C0).withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              widget.hike != null ? Icons.edit : Icons.add_circle_outline,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.hike != null ? 'Edit Your Hike' : 'Plan New Adventure',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D47A1),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.hike != null
                      ? 'Update hike details'
                      : 'Fill in the details below',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedField({required Widget child, required int index}) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 400 + (index * 50)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
    );
  }

  Widget _buildStyledTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? errorText,
    String? suffixText,
    TextInputType? keyboardType,
    int maxLines = 1,
    TextCapitalization textCapitalization = TextCapitalization.none,
    void Function(String)? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400]),
          prefixIcon: Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          suffixText: suffixText,
          errorText: errorText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          alignLabelWithHint: maxLines > 1,
        ),
        keyboardType: keyboardType,
        maxLines: maxLines,
        textCapitalization: textCapitalization,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildWeatherButton(HikeFormProvider formProvider) {
    return Container(
      margin: const EdgeInsets.only(top: 0),
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFFF6F00)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (formProvider.locationController.text.isNotEmpty) {
              context.read<WeatherProvider>().fetchWeather(
                formProvider.locationController.text,
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.white),
                      SizedBox(width: 12),
                      Text('Please enter a location first'),
                    ],
                  ),
                  backgroundColor: const Color(0xFFFF9800),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: const Icon(Icons.wb_sunny, color: Colors.white, size: 24),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherSection() {
    return Consumer<WeatherProvider>(
      builder: (context, weatherProvider, child) {
        if (!weatherProvider.isLoading &&
            !weatherProvider.hasError &&
            !weatherProvider.hasData) {
          return const SizedBox.shrink();
        }

        if (weatherProvider.currentWeather != null) {
          return WeatherCard(
            weather: weatherProvider.currentWeather!,
            isLoading: weatherProvider.isLoading,
            errorMessage: weatherProvider.hasError
                ? weatherProvider.errorMessage
                : null,
            onRefresh: () {
              final formProvider = context.read<HikeFormProvider>();
              if (formProvider.locationController.text.isNotEmpty) {
                weatherProvider.fetchWeather(
                  formProvider.locationController.text,
                );
              }
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildDateField(HikeFormProvider formProvider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _selectDate(context, formProvider),
        borderRadius: BorderRadius.circular(16),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Hike Date',
            prefixIcon: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.calendar_today,
                color: Colors.white,
                size: 20,
              ),
            ),
            errorText: formProvider.dateError,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          child: Text(
            formProvider.selectedDate != null
                ? DateFormat(
                    'EEEE, MMM dd, yyyy',
                  ).format(formProvider.selectedDate!)
                : 'Select Date',
            style: TextStyle(
              color: formProvider.selectedDate != null
                  ? Colors.black87
                  : Colors.grey[400],
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildParkingSwitch(HikeFormProvider formProvider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SwitchListTile(
        title: const Text(
          'Parking Available',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          'Is there parking at the location?',
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
        value: formProvider.parkingAvailable,
        onChanged: (value) => formProvider.setParkingAvailable(value),
        secondary: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: formProvider.parkingAvailable
                  ? const [Color(0xFF4CAF50), Color(0xFF388E3C)]
                  : [Colors.grey[400]!, Colors.grey[500]!],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.local_parking, color: Colors.white, size: 24),
        ),
        activeThumbColor: const Color(0xFF4CAF50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  Widget _buildDifficultyDropdown(HikeFormProvider formProvider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        initialValue: formProvider.selectedDifficulty,
        decoration: InputDecoration(
          labelText: 'Difficulty Level',
          prefixIcon: Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _getDifficultyColor(formProvider.selectedDifficulty),
                  _getDifficultyColor(
                    formProvider.selectedDifficulty,
                  ).withValues(alpha: 0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.trending_up, color: Colors.white, size: 20),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        items: AppConstants.difficultyLevels.map((difficulty) {
          return DropdownMenuItem(
            value: difficulty,
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getDifficultyColor(difficulty),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Text(difficulty),
              ],
            ),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            formProvider.setDifficulty(value);
          }
        },
      ),
    );
  }

  Widget _buildSaveButton(HikeFormProvider formProvider) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _saveHike(context, formProvider),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    widget.hike != null ? Icons.check_circle : Icons.save,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.hike != null ? 'Update Hike' : 'Save Hike',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return const Color(0xFF4CAF50);
      case 'moderate':
        return const Color(0xFFFF9800);
      case 'hard':
        return const Color(0xFFE53935);
      case 'expert':
        return const Color(0xFF9C27B0);
      default:
        return const Color(0xFF1565C0);
    }
  }

  Future<void> _selectDate(
    BuildContext context,
    HikeFormProvider formProvider,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: formProvider.selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1565C0),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      formProvider.setDate(picked);
    }
  }

  Future<void> _saveHike(
    BuildContext context,
    HikeFormProvider formProvider,
  ) async {
    
    if (!formProvider.validateAll()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 12),
              Text('Please fill all required fields correctly'),
            ],
          ),
          backgroundColor: const Color(0xFFE53935),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                widget.hike != null ? Icons.edit : Icons.save,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Text(widget.hike != null ? 'Update Hike' : 'Save Hike'),
          ],
        ),
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1565C0).withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildConfirmRow(
                Icons.hiking,
                'Name',
                formProvider.nameController.text,
              ),
              _buildConfirmRow(
                Icons.location_on,
                'Location',
                formProvider.locationController.text,
              ),
              _buildConfirmRow(
                Icons.calendar_today,
                'Date',
                DateFormat('MMM dd, yyyy').format(formProvider.selectedDate!),
              ),
              _buildConfirmRow(
                Icons.straighten,
                'Length',
                '${formProvider.lengthController.text} km',
              ),
              _buildConfirmRow(
                Icons.trending_up,
                'Difficulty',
                formProvider.selectedDifficulty,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            style: TextButton.styleFrom(
              foregroundColor: Colors.grey[600],
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1565C0),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    
    final hike = formProvider.buildHike();

    
    final hikeProvider = context.read<HikeProvider>();
    final bool success;

    if (widget.hike != null) {
      success = await hikeProvider.updateExistingHike(hike);
    } else {
      success = await hikeProvider.addNewHike(hike);
    }

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Text(
                  widget.hike != null
                      ? 'Hike updated successfully'
                      : 'Hike saved successfully',
                ),
              ],
            ),
            backgroundColor: const Color(0xFF4CAF50),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => HikeListPage()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    hikeProvider.errorMessage ?? 'Failed to save hike',
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFFE53935),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  Widget _buildConfirmRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF1565C0)),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
