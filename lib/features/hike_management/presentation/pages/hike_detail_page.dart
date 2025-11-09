import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m_hike/weather/presentation/providers/weather_provider.dart';
import 'package:m_hike/weather/presentation/widgets/weather_card.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/hike.dart';
import '../providers/hike_provider.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import 'add_edit_hike_page.dart';

class HikeDetailPage extends StatefulWidget {
  final int hikeId;

  const HikeDetailPage({super.key, required this.hikeId});

  @override
  State<HikeDetailPage> createState() => _HikeDetailPageState();
}

class _HikeDetailPageState extends State<HikeDetailPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  
  static const _darkTop = Color(0xFF0A1929);
  static const _darkMid = Color(0xFF11273A);
  static const _darkBot = Color(0xFF17364B);
  static const _neon = Color(0xFF29B6F6);
  static const _neon2 = Color(0xFF03A9F4);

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

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HikeProvider>().loadHikeById(widget.hikeId);
      context.read<WeatherProvider>().clearWeather();
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _fetchWeather() {
    final hike = context.read<HikeProvider>().selectedHike;
    if (hike == null) return;
    final loc = hike.location.split(',').first.trim();
    context.read<WeatherProvider>().fetchWeather(loc);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_darkTop, _darkMid, _darkBot],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: _buildGradientAppBar(),
        body: Consumer<HikeProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const LoadingWidget(message: 'Loading hike details...');
            }

            if (provider.hasError) {
              return ErrorDisplayWidget(
                message: provider.errorMessage ?? 'Failed to load hike',
                onRetry: () => provider.loadHikeById(widget.hikeId),
              );
            }

            if (provider.selectedHike == null) {
              return const Center(
                child: Text('Hike not found', style: TextStyle(color: Colors.white70)),
              );
            }

            return _buildHikeDetails(provider.selectedHike!);
          },
        ),
        floatingActionButton: _buildWeatherFAB(),
      ),
    );
  }

  PreferredSizeWidget _buildGradientAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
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
          boxShadow: [
            BoxShadow(
              color: _neon.withValues(alpha: 0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      title: const Text(
        'Hike Details',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
          color: Colors.white,
        ),
      ),
      actions: [
        Consumer<HikeProvider>(
          builder: (context, provider, child) {
            if (provider.selectedHike != null) {
              return Row(
                children: [
                  _glassActionIcon(
                    icon: Icons.edit,
                    onTap: () => _navigateToEdit(provider.selectedHike!),
                  ),
                  const SizedBox(width: 6),
                  _glassActionIcon(
                    icon: Icons.delete,
                    onTap: () => _showDeleteDialog(provider.selectedHike!),
                  ),
                  const SizedBox(width: 8),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _glassActionIcon({required IconData icon, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onTap,
      ),
    );
  }

  Widget _buildHikeDetails(Hike hike) {
    final dateFormatter = DateFormat('EEEE, MMM dd, yyyy');
    final createdAtFormatter = DateFormat('MMM dd, yyyy HH:mm');

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroHeader(hike),
              _buildWeatherSection(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionHeader(Icons.info_outline, 'Hike Information'),
                    const SizedBox(height: 16),

                    _buildEnhancedDetailCard(
                      icon: Icons.calendar_today,
                      title: 'Date',
                      value: dateFormatter.format(hike.date),
                      color: _neon,
                      index: 0,
                    ),
                    _buildEnhancedDetailCard(
                      icon: Icons.straighten,
                      title: 'Length',
                      value: '${hike.length} kilometers',
                      color: const Color(0xFF66BB6A),
                      index: 1,
                    ),
                    _buildEnhancedDetailCard(
                      icon: Icons.trending_up,
                      title: 'Difficulty',
                      value: hike.difficulty,
                      color: _getDifficultyColor(hike.difficulty),
                      index: 2,
                    ),
                    _buildEnhancedDetailCard(
                      icon: hike.parkingAvailable
                          ? Icons.local_parking
                          : Icons.no_meeting_room,
                      title: 'Parking',
                      value: hike.parkingAvailable ? 'Available' : 'Not Available',
                      color: hike.parkingAvailable
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFFFB74D),
                      index: 3,
                    ),

                    if (hike.estimatedDuration != null)
                      _buildEnhancedDetailCard(
                        icon: Icons.access_time,
                        title: 'Estimated Duration',
                        value: hike.estimatedDuration!,
                        color: const Color(0xFFAB47BC),
                        index: 4,
                      ),
                    if (hike.elevationGain != null)
                      _buildEnhancedDetailCard(
                        icon: Icons.landscape,
                        title: 'Elevation Gain',
                        value: '${hike.elevationGain} meters',
                        color: const Color(0xFF8D6E63),
                        index: 5,
                      ),

                    if ((hike.description ?? '').isNotEmpty) ...[
                      const SizedBox(height: 24),
                      _sectionHeader(Icons.description, 'Description'),
                      const SizedBox(height: 12),
                      _glassBlock(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          hike.description!,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.10),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.access_time, size: 14, color: Colors.white70),
                            const SizedBox(width: 6),
                            Text(
                              'Created: ${createdAtFormatter.format(hike.createdAt)}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white70,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroHeader(Hike hike) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_darkTop, _darkMid, _darkBot],
        ),
        boxShadow: [
          BoxShadow(
            color: _neon.withValues(alpha: 0.35),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.08), width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 80, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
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
                    child: const Icon(Icons.terrain, color: Colors.white, size: 28),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.10),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.trending_up, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          hike.difficulty.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Text(
                hike.name,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.2,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on, color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        hike.location,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherSection() {
    return Consumer<WeatherProvider>(
      builder: (context, wp, child) {
        if (wp.hasData) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: WeatherCard(
              weather: wp.currentWeather!,
              onRefresh: _fetchWeather,
              isLoading: wp.isLoading,
              errorMessage: wp.hasError ? (wp.errorMessage ?? 'Failed to load weather') : null,
            ),
          );
        }

        if (wp.isLoading) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: _glassBlock(
              padding: const EdgeInsets.all(24),
              child: const Center(
                child: SizedBox(
                  height: 26,
                  width: 26,
                  child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white),
                ),
              ),
            ),
          );
        }

        if (wp.hasError) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: _glassBlock(
              borderColor: Colors.red.withValues(alpha: 0.35),
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.error_outline, color: Colors.redAccent, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      wp.errorMessage ?? 'Failed to load weather',
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: _fetchWeather,
                    icon: const Icon(Icons.refresh, size: 16, color: Colors.white),
                    label: const Text('Retry', style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildEnhancedDetailCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required int index,
  }) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 420 + (index * 90)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - v)),
          child: Opacity(opacity: v, child: child),
        );
      },
      child: _glassBlock(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        borderColor: color.withValues(alpha: 0.45),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [color, color.withValues(alpha: 0.7)]),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(Icons.circle, color: Colors.white, size: 0), 
            ),
            const SizedBox(width: 16),
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.75),
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.10),
                border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.arrow_forward_ios, color: color, size: 14),
            ),
          ],
        ),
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
      padding: padding,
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

  Widget _sectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [_neon, _neon2]),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.info_outline, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildWeatherFAB() {
    return Consumer2<HikeProvider, WeatherProvider>(
      builder: (context, hp, wp, _) {
        if (hp.selectedHike == null) return const SizedBox.shrink();

        final hasData = wp.hasData;
        final isBusy = wp.isLoading;

        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 800),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.elasticOut,
          builder: (context, value, child) => Transform.scale(scale: value, child: child),
          child: Container(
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
                onTap: isBusy ? null : _fetchWeather,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          isBusy
                              ? Icons.hourglass_top
                              : (hasData ? Icons.refresh : Icons.wb_sunny),
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        isBusy ? 'Fetching...' : (hasData ? 'Refresh Weather' : 'Check Weather'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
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
        return Colors.grey;
    }
  }

  void _navigateToEdit(Hike hike) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            AddEditHikePage(hike: hike),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return SlideTransition(position: offsetAnimation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _showDeleteDialog(Hike hike) {
    showDialog(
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
                color: Colors.red.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.redAccent),
            ),
            const SizedBox(width: 12),
            const Text('Delete Hike'),
          ],
        ),
        content: Text('Are you sure you want to delete "${hike.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white70,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await context.read<HikeProvider>().deleteHikeById(hike.id!);

              if (mounted) {
                if (success) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 12),
                          Text('Hike deleted successfully'),
                        ],
                      ),
                      backgroundColor: const Color(0xFF4CAF50),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(
                        children: [
                          Icon(Icons.error, color: Colors.white),
                          SizedBox(width: 12),
                          Text('Failed to delete hike'),
                        ],
                      ),
                      backgroundColor: const Color(0xFFE53935),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
