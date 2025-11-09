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
  late AnimationController _ac;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  
  static const _darkTop = Color(0xFF0A1929);
  static const _darkMid = Color(0xFF11273A);
  static const _darkBot = Color(0xFF17364B);
  static const _neon = Color(0xFF29B6F6);
  static const _neon2 = Color(0xFF03A9F4);

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fade = CurvedAnimation(parent: _ac, curve: Curves.easeInOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ac, curve: Curves.easeOutCubic));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final form = context.read<HikeFormProvider>();
      if (widget.hike != null) {
        form.initializeForEdit(widget.hike!);
      } else {
        form.initializeForNew();
      }
      context.read<WeatherProvider>().clearWeather();
      _ac.forward();
    });
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  void _fetchWeatherFromForm() {
    final form = context.read<HikeFormProvider>();
    final raw = form.locationController.text.trim();
    if (raw.isEmpty) {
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    final loc = raw.split(',').first.trim();
    context.read<WeatherProvider>().fetchWeather(loc);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [_darkTop, _darkMid, _darkBot],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: _buildAppBar(),
        body: Consumer<HikeFormProvider>(
          builder: (context, form, _) {
            return FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 100, bottom: 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 24),

                        
                        _animated(index: 0, child: _glassTextField(
                          controller: form.nameController,
                          label: 'Hike Name *',
                          hint: 'e.g., Snowdon Peak',
                          icon: Icons.hiking,
                          errorText: form.nameError,
                          onChanged: (_) => form.validateName(),
                          textCap: TextCapitalization.words,
                          autofocus: true,
                        )),
                        const SizedBox(height: 16),

                        
                        _animated(index: 1, child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _glassTextField(
                              controller: form.locationController,
                              label: 'Location *',
                              hint: 'e.g., Yangon, Myanmar',
                              icon: Icons.location_on,
                              errorText: form.locationError,
                              onChanged: (_) => form.validateLocation(),
                              textCap: TextCapitalization.words,
                            )),
                            const SizedBox(width: 12),
                            _weatherButton(),
                          ],
                        )),
                        const SizedBox(height: 16),
                        _animated(index: 2, child: _weatherSection()),

                        
                        _animated(index: 3, child: _dateField(form)),
                        const SizedBox(height: 16),

                        
                        _animated(index: 4, child: _parkingSwitch(form)),
                        const SizedBox(height: 16),

                        
                        _animated(index: 5, child: _glassTextField(
                          controller: form.lengthController,
                          label: 'Length (km) *',
                          hint: 'e.g., 5.5',
                          icon: Icons.straighten,
                          suffixText: 'km',
                          errorText: form.lengthError,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          onChanged: (_) => form.validateLength(),
                        )),
                        const SizedBox(height: 16),

                        
                        _animated(index: 6, child: _difficultyDropdown(form)),
                        const SizedBox(height: 16),

                        
                        _animated(index: 7, child: _glassTextField(
                          controller: form.estimatedDurationController,
                          label: 'Estimated Duration (Optional)',
                          hint: 'e.g., 3 hours',
                          icon: Icons.access_time,
                          textCap: TextCapitalization.sentences,
                        )),
                        const SizedBox(height: 16),

                        
                        _animated(index: 8, child: _glassTextField(
                          controller: form.elevationGainController,
                          label: 'Elevation Gain (m) (Optional)',
                          hint: 'e.g., 500',
                          icon: Icons.landscape,
                          suffixText: 'meters',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        )),
                        const SizedBox(height: 16),

                        
                        _animated(index: 9, child: _glassTextField(
                          controller: form.descriptionController,
                          label: 'Description (Optional)',
                          hint: 'Add any notes or details about the hike...',
                          icon: Icons.description,
                          maxLines: 4,
                          textCap: TextCapitalization.sentences,
                        )),
                        const SizedBox(height: 32),

                        
                        _animated(index: 10, child: _saveButton(form)),
                        const SizedBox(height: 12),

                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.10),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '* Required fields',
                              style: TextStyle(fontSize: 12, color: Colors.white70, fontStyle: FontStyle.italic),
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

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [_neon.withValues(alpha: 0.25), Colors.transparent],
          ),
        ),
      ),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      title: Text(
        widget.hike != null ? 'Edit Hike' : 'Add New Hike',
        style: const TextStyle(
          color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return _glassBlock(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_neon, _neon2]),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _neon.withValues(alpha: 0.35),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              widget.hike != null ? Icons.edit : Icons.add_circle_outline,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.hike != null ? 'Edit Your Hike' : 'Plan New Adventure',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Fill in the details below',
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _animated({required int index, required Widget child}) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 420 + (index * 70)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => Transform.translate(
        offset: Offset(0, 20 * (1 - v)),
        child: Opacity(opacity: v, child: child),
      ),
    );
  }

  
  Widget _glassTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? errorText,
    String? suffixText,
    TextInputType? keyboardType,
    int maxLines = 1,
    TextCapitalization textCap = TextCapitalization.none,
    void Function(String)? onChanged,
    bool autofocus = false,
  }) {
    final prefixTile = Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [_neon, _neon2]),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.circle, color: Colors.white, size: 0), 
    );

    return _glassBlock(
      padding: EdgeInsets.zero,
      child: TextFormField(
        controller: controller,
        autofocus: autofocus,
        style: const TextStyle(color: Colors.white),
        cursorColor: _neon,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
          prefixIcon: Stack(
            alignment: Alignment.center,
            children: [
              prefixTile,
              const Icon(Icons.circle, color: Colors.transparent, size: 0),
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
          suffixText: suffixText,
          suffixStyle: const TextStyle(color: Colors.white70),
          errorText: errorText,
          errorStyle: const TextStyle(color: Color(0xFFFFCDD2)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          alignLabelWithHint: maxLines > 1,
        ),
        keyboardType: keyboardType,
        maxLines: maxLines,
        textCapitalization: textCap,
        onChanged: onChanged,
      ),
    );
  }

  Widget _weatherButton() {
    return Consumer<WeatherProvider>(
      builder: (_, wp, _) {
        final busy = wp.isLoading;
        return Opacity(
          opacity: busy ? 0.7 : 1,
          child: Container(
            margin: const EdgeInsets.only(top: 0),
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_neon, _neon2]),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _neon.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: busy ? null : _fetchWeatherFromForm,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Icon(
                    busy ? Icons.hourglass_top : Icons.wb_sunny,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _weatherSection() {
    return Consumer<WeatherProvider>(
      builder: (context, wp, _) {
        if (!wp.isLoading && !wp.hasError && !wp.hasData) {
          return const SizedBox.shrink();
        }

        if (wp.currentWeather != null) {
          return WeatherCard(
            weather: wp.currentWeather!,
            isLoading: wp.isLoading,
            errorMessage: wp.hasError ? wp.errorMessage : null,
            onRefresh: _fetchWeatherFromForm,
          );
        }

        if (wp.isLoading) {
          return _glassBlock(
            padding: const EdgeInsets.all(24),
            child: const Center(
              child: SizedBox(
                height: 26, width: 26,
                child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white),
              ),
            ),
          );
        }

        if (wp.hasError) {
          return _glassBlock(
            padding: const EdgeInsets.all(16),
            borderColor: Colors.red.withValues(alpha: 0.35),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.error_outline, color: Colors.redAccent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    wp.errorMessage ?? 'Failed to load weather',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: _fetchWeatherFromForm,
                  icon: const Icon(Icons.refresh, size: 16, color: Colors.white),
                  label: const Text('Retry', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _dateField(HikeFormProvider form) {
    return _glassBlock(
      child: InkWell(
        onTap: () => _selectDate(context, form),
        borderRadius: BorderRadius.circular(16),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Hike Date *',
            labelStyle: const TextStyle(color: Colors.white70),
            prefixIcon: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_neon, _neon2]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.calendar_today, color: Colors.white, size: 20),
            ),
            errorText: form.dateError,
            errorStyle: const TextStyle(color: Color(0xFFFFCDD2)),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            filled: true,
            fillColor: Colors.transparent,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
          child: Text(
            form.selectedDate != null
                ? DateFormat('EEEE, MMM dd, yyyy').format(form.selectedDate!)
                : 'Select Date',
            style: TextStyle(
              color: form.selectedDate != null ? Colors.white : Colors.white54,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _parkingSwitch(HikeFormProvider form) {
    return _glassBlock(
      child: SwitchListTile(
        title: const Text('Parking Available', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
        subtitle: const Text('Is there parking at the location?', style: TextStyle(color: Colors.white70, fontSize: 13)),
        value: form.parkingAvailable,
        onChanged: form.setParkingAvailable,
        secondary: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: form.parkingAvailable
                  ? const [Color(0xFF4CAF50), Color(0xFF388E3C)]
                  : [Colors.grey, Colors.grey],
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

  Widget _difficultyDropdown(HikeFormProvider form) {
    return _glassBlock(
      child: DropdownButtonFormField<String>(
        dropdownColor: const Color(0xFF0E2030),
        iconEnabledColor: Colors.white,
        iconDisabledColor: Colors.white70,
        style: const TextStyle(color: Colors.white),
        initialValue: form.selectedDifficulty,
        decoration: InputDecoration(
          labelText: 'Difficulty Level *',
          labelStyle: const TextStyle(color: Colors.white70),
          prefixIcon: Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _difficultyColor(form.selectedDifficulty),
                  _difficultyColor(form.selectedDifficulty).withValues(alpha: 0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.trending_up, color: Colors.white, size: 20),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          filled: true, fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        items: AppConstants.difficultyLevels.map((d) {
          return DropdownMenuItem(
            value: d,
            child: Row(
              children: [
                Container(width: 12, height: 12, decoration: BoxDecoration(color: _difficultyColor(d), shape: BoxShape.circle)),
                const SizedBox(width: 12),
                Text(d, style: const TextStyle(color: Colors.white)),
              ],
            ),
          );
        }).toList(),
        onChanged: (v) => v != null ? form.setDifficulty(v) : null,
      ),
    );
  }

  Widget _saveButton(HikeFormProvider form) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [_neon, _neon2]),
        boxShadow: [
          BoxShadow(
            color: _neon.withValues(alpha: 0.4),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _saveHike(context, form),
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
                  child: Icon(widget.hike != null ? Icons.check_circle : Icons.save, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.hike != null ? 'Update Hike' : 'Save Hike',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _difficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return const Color(0xFF4CAF50);
      case 'moderate':
        return const Color(0xFFFFB74D);
      case 'hard':
        return const Color(0xFFE53935);
      case 'expert':
        return const Color(0xFF9C27B0);
      default:
        return _neon;
    }
  }

  Future<void> _selectDate(BuildContext context, HikeFormProvider form) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: form.selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF29B6F6),
              onPrimary: Colors.white,
              surface: Color(0xFF0E2030),
              onSurface: Colors.white,
            ), dialogTheme: DialogThemeData(backgroundColor: const Color(0xFF0E2030)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      form.setDate(picked);
    }
  }

  Future<void> _saveHike(BuildContext context, HikeFormProvider form) async {
    if (!form.validateAll()) {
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0E2030),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
        contentTextStyle: const TextStyle(color: Colors.white70, fontSize: 14),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_neon, _neon2]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(widget.hike != null ? Icons.edit : Icons.save, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Text(widget.hike != null ? 'Update Hike' : 'Save Hike'),
          ],
        ),
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _confirmRow(Icons.hiking, 'Name', form.nameController.text),
              _confirmRow(Icons.location_on, 'Location', form.locationController.text),
              _confirmRow(Icons.calendar_today, 'Date', DateFormat('MMM dd, yyyy').format(form.selectedDate!)),
              _confirmRow(Icons.straighten, 'Length', '${form.lengthController.text} km'),
              _confirmRow(Icons.trending_up, 'Difficulty', form.selectedDifficulty),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            style: TextButton.styleFrom(foregroundColor: Colors.white70),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _neon, foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final hike = form.buildHike();
    final hp = context.read<HikeProvider>();
    final success = widget.hike != null
        ? await hp.updateExistingHike(hike)
        : await hp.addNewHike(hike);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 12),
              Text(widget.hike != null ? 'Hike updated successfully' : 'Hike saved successfully'),
            ],
          ),
          backgroundColor: const Color(0xFF4CAF50),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HikeListPage()), (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(child: Text(hp.errorMessage ?? 'Failed to save hike')),
            ],
          ),
          backgroundColor: const Color(0xFFE53935),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  Widget _confirmRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: _neon),
          const SizedBox(width: 8),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          Expanded(child: Text(value, style: const TextStyle(color: Colors.white70))),
        ],
      ),
    );
  }

  

  Widget _glassBlock({
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    required Widget child,
    Color? borderColor,
  }) {
    return Container(
      margin: margin,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: (borderColor ?? Colors.white.withValues(alpha: 0.22)), width: 1),
        boxShadow: [
          BoxShadow(
            color: _neon.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
