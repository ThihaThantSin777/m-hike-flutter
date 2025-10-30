import 'dart:math';
import 'package:flutter/material.dart';
import 'package:m_hike/weather/domain/entities/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  final VoidCallback? onRefresh;
  final bool isLoading;
  final String? errorMessage;

  const WeatherCard({
    super.key,
    required this.weather,
    this.onRefresh,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withValues(alpha: 0.1),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF64B5F6).withValues(alpha: 0.15),
                    const Color(0xFF64B5F6).withValues(alpha: 0.05),
                  ],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.cloud,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Current Weather',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D47A1),
                    ),
                  ),
                  const Spacer(),
                  if (onRefresh != null)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1565C0).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.refresh,
                          color: isLoading
                              ? Colors.grey
                              : const Color(0xFF1565C0),
                        ),
                        onPressed: isLoading ? null : onRefresh,
                      ),
                    ),
                ],
              ),
            ),

            
            Container(height: 1, color: Colors.grey[200]),

            
            if (isLoading)
              _buildLoadingState()
            else if (errorMessage != null)
              _buildErrorState(errorMessage!)
            else
              _buildWeatherContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 800),
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, value, child) {
              return Transform.scale(
                scale: 0.8 + (0.2 * value),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: const CircularProgressIndicator(
              color: Color(0xFF1565C0),
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading weather...',
            style: TextStyle(fontSize: 15, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.error_outline, size: 48, color: Colors.red),
          ),
          const SizedBox(height: 16),
          const Text(
            'Unable to load weather',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherContent() {
    final description = (weather.weatherDescription).toLowerCase();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          
          SizedBox(
            height: 200,
            child: Stack(
              children: [
                
                if (description.contains('rain'))
                  const RainAnimation()
                else if (description.contains('snow'))
                  const SnowAnimation()
                else if (description.contains('cloud'))
                  const CloudAnimation()
                else if (description.contains('clear') ||
                    description.contains('sun'))
                  const SunAnimation()
                else if (description.contains('thunder') ||
                    description.contains('storm'))
                  const ThunderAnimation()
                else
                  const CloudAnimation(),

                
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    weather.temperature.toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontSize: 56,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1565C0),
                                      height: 1,
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(top: 8),
                                    child: Text(
                                      '°C',
                                      style: TextStyle(
                                        fontSize: 28,
                                        color: Color(0xFF1565C0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Icon(
                                    _getWeatherIcon(description),
                                    color: const Color(0xFF1976D2),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      _capitalize(weather.weatherDescription),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF424242),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(
                              0xFF64B5F6,
                            ).withValues(alpha: 0.2),
                          ),
                          child: Center(
                            child: AnimatedWeatherIcon(
                              description: description,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          
          Row(
            children: [
              Expanded(
                child: WeatherDetailCard(
                  icon: Icons.thermostat,
                  label: 'Feels Like',
                  value: '${weather.feelsLike.toStringAsFixed(1)}°C',
                  color: const Color(0xFFFF7043),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: WeatherDetailCard(
                  icon: Icons.water_drop,
                  label: 'Humidity',
                  value: '${weather.humidity}%',
                  color: const Color(0xFF42A5F5),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          
          Row(
            children: [
              Expanded(
                child: WeatherDetailCard(
                  icon: Icons.air,
                  label: 'Wind Speed',
                  value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                  color: const Color(0xFF66BB6A),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: WeatherDetailCard(
                  icon: Icons.thermostat,
                  label: 'Min / Max',
                  value:
                      '${weather.tempMin.toStringAsFixed(0)}° / ${weather.tempMax.toStringAsFixed(0)}°',
                  color: const Color(0xFF9575CD),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF1565C0).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  size: 16,
                  color: Color(0xFF1565C0),
                ),
                const SizedBox(width: 6),
                Text(
                  '${weather.cityName}, ${weather.country}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1565C0),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String description) {
    if (description.contains('rain')) return Icons.umbrella;
    if (description.contains('snow')) return Icons.ac_unit;
    if (description.contains('cloud')) return Icons.cloud;
    if (description.contains('clear') || description.contains('sun')) {
      return Icons.wb_sunny;
    }
    if (description.contains('thunder') || description.contains('storm')) {
      return Icons.flash_on;
    }
    return Icons.cloud;
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}

class WeatherDetailCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const WeatherDetailCard({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (0.2 * value),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withValues(alpha: 0.15),
              color.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withValues(alpha: 0.7)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF424242),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class AnimatedWeatherIcon extends StatefulWidget {
  final String description;

  const AnimatedWeatherIcon({Key? key, required this.description})
    : super(key: key);

  @override
  State<AnimatedWeatherIcon> createState() => _AnimatedWeatherIconState();
}

class _AnimatedWeatherIconState extends State<AnimatedWeatherIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.description.contains('clear') ||
        widget.description.contains('sun')) {
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            size: const Size(60, 60),
            painter: SunIconPainter(rotation: _controller.value * 2 * pi),
          );
        },
      );
    }

    return Icon(
      _getWeatherIcon(widget.description),
      size: 60,
      color: const Color(0xFF1976D2),
    );
  }

  IconData _getWeatherIcon(String description) {
    if (description.contains('rain')) return Icons.umbrella;
    if (description.contains('snow')) return Icons.ac_unit;
    if (description.contains('cloud')) return Icons.cloud;
    if (description.contains('thunder') || description.contains('storm')) {
      return Icons.flash_on;
    }
    return Icons.cloud;
  }
}


class SunIconPainter extends CustomPainter {
  final double rotation;

  SunIconPainter({required this.rotation});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFFFA726);
    final center = Offset(size.width / 2, size.height / 2);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);

    
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * (pi / 180);
      final startX = cos(angle) * 15;
      final startY = sin(angle) * 15;
      final endX = cos(angle) * 25;
      final endY = sin(angle) * 25;

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        paint..strokeWidth = 4,
      );
    }

    canvas.restore();

    
    canvas.drawCircle(center, 12, paint);
  }

  @override
  bool shouldRepaint(covariant SunIconPainter oldDelegate) {
    return oldDelegate.rotation != rotation;
  }
}


class RainAnimation extends StatefulWidget {
  const RainAnimation({Key? key}) : super(key: key);

  @override
  State<RainAnimation> createState() => _RainAnimationState();
}

class _RainAnimationState extends State<RainAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<RainDrop> rainDrops;

  @override
  void initState() {
    super.initState();
    final random = Random();
    rainDrops = List.generate(
      30,
      (index) => RainDrop(
        x: random.nextDouble(),
        speed: random.nextDouble() * 0.5 + 0.5,
        length: random.nextDouble() * 20 + 15,
      ),
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: RainPainter(
            rainDrops: rainDrops,
            progress: _controller.value,
          ),
        );
      },
    );
  }
}

class RainPainter extends CustomPainter {
  final List<RainDrop> rainDrops;
  final double progress;

  RainPainter({required this.rainDrops, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (final drop in rainDrops) {
      final startY = -50 + (size.height + 50) * ((progress * drop.speed) % 1);
      final x = drop.x * size.width;

      paint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF64B5F6).withValues(alpha: 0.6),
          const Color(0xFF64B5F6).withValues(alpha: 0.2),
        ],
      ).createShader(Rect.fromLTWH(x, startY, 0, drop.length));

      canvas.drawLine(
        Offset(x, startY),
        Offset(x, startY + drop.length),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RainPainter oldDelegate) => true;
}


class SnowAnimation extends StatefulWidget {
  const SnowAnimation({Key? key}) : super(key: key);

  @override
  State<SnowAnimation> createState() => _SnowAnimationState();
}

class _SnowAnimationState extends State<SnowAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<SnowFlake> snowFlakes;

  @override
  void initState() {
    super.initState();
    final random = Random();
    snowFlakes = List.generate(
      25,
      (index) => SnowFlake(
        x: random.nextDouble(),
        speed: random.nextDouble() * 0.3 + 0.2,
        size: random.nextDouble() * 6 + 3,
        swing: random.nextDouble() * 0.02 + 0.01,
      ),
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: SnowPainter(
            snowFlakes: snowFlakes,
            progress: _controller.value,
          ),
        );
      },
    );
  }
}

class SnowPainter extends CustomPainter {
  final List<SnowFlake> snowFlakes;
  final double progress;

  SnowPainter({required this.snowFlakes, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..style = PaintingStyle.fill;

    for (final flake in snowFlakes) {
      final flakeProgress = (progress * flake.speed) % 1;
      final y = -20 + (size.height + 20) * flakeProgress;
      final x = (flake.x + sin(flakeProgress * 10) * flake.swing) * size.width;

      canvas.drawCircle(Offset(x, y), flake.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SnowPainter oldDelegate) => true;
}


class CloudAnimation extends StatefulWidget {
  const CloudAnimation({Key? key}) : super(key: key);

  @override
  State<CloudAnimation> createState() => _CloudAnimationState();
}

class _CloudAnimationState extends State<CloudAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<CloudData> clouds;

  @override
  void initState() {
    super.initState();
    clouds = [
      CloudData(y: 0.3, speed: 0.3, size: 80),
      CloudData(y: 0.5, speed: 0.4, size: 100),
      CloudData(y: 0.7, speed: 0.25, size: 70),
    ];

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 15000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: CloudPainter(clouds: clouds, progress: _controller.value),
        );
      },
    );
  }
}

class CloudPainter extends CustomPainter {
  final List<CloudData> clouds;
  final double progress;

  CloudPainter({required this.clouds, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB0BEC5).withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;

    for (final cloud in clouds) {
      final cloudProgress = (progress * cloud.speed) % 1;
      final x =
          -cloud.size - 50 + (size.width + cloud.size + 100) * cloudProgress;
      final y = size.height * cloud.y;

      
      canvas.drawCircle(Offset(x, y), cloud.size * 0.5, paint);
      canvas.drawCircle(
        Offset(x + cloud.size * 0.4, y - cloud.size * 0.2),
        cloud.size * 0.6,
        paint,
      );
      canvas.drawCircle(
        Offset(x + cloud.size * 0.8, y),
        cloud.size * 0.55,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CloudPainter oldDelegate) => true;
}


class SunAnimation extends StatefulWidget {
  const SunAnimation({Key? key}) : super(key: key);

  @override
  State<SunAnimation> createState() => _SunAnimationState();
}

class _SunAnimationState extends State<SunAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: SunBackgroundPainter(scale: _scaleAnimation.value),
        );
      },
    );
  }
}

class SunBackgroundPainter extends CustomPainter {
  final double scale;

  SunBackgroundPainter({required this.scale});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width * 0.75;
    final centerY = size.height * 0.3;

    
    final glowPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFFFA726).withValues(alpha: 0.3),
              const Color(0xFFFFA726).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(centerX, centerY),
              radius: 60 * scale,
            ),
          );

    canvas.drawCircle(Offset(centerX, centerY), 60 * scale, glowPaint);

    
    final sunPaint = Paint()
      ..color = const Color(0xFFFFA726).withValues(alpha: 0.8);
    canvas.drawCircle(Offset(centerX, centerY), 35 * scale, sunPaint);
  }

  @override
  bool shouldRepaint(covariant SunBackgroundPainter oldDelegate) {
    return oldDelegate.scale != scale;
  }
}


class ThunderAnimation extends StatefulWidget {
  const ThunderAnimation({Key? key}) : super(key: key);

  @override
  State<ThunderAnimation> createState() => _ThunderAnimationState();
}

class _ThunderAnimationState extends State<ThunderAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const CloudAnimation(),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              size: Size.infinite,
              painter: ThunderPainter(progress: _controller.value),
            );
          },
        ),
      ],
    );
  }
}

class ThunderPainter extends CustomPainter {
  final double progress;

  ThunderPainter({required this.progress});

  double _getFlashAlpha() {
    if (progress < 0.1) return progress * 6;
    if (progress < 0.13) return 0.6;
    if (progress < 0.2) return 0.0;
    if (progress < 0.3) return (progress - 0.2) * 8;
    if (progress < 0.4) return 0.0;
    return 0.0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final flashAlpha = _getFlashAlpha();

    
    if (flashAlpha > 0) {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = Colors.white.withValues(alpha: flashAlpha * 0.3),
      );
    }

    
    if (flashAlpha > 0.3) {
      final path = Path();
      final centerX = size.width * 0.6;
      path.moveTo(centerX, 0);
      path.lineTo(centerX - 20, size.height * 0.3);
      path.lineTo(centerX + 10, size.height * 0.3);
      path.lineTo(centerX - 15, size.height * 0.7);
      path.lineTo(centerX + 5, size.height * 0.45);
      path.lineTo(centerX + 20, size.height * 0.45);
      path.close();

      canvas.drawPath(
        path,
        Paint()..color = Color(0xFFFFEB3B).withValues(alpha: flashAlpha),
      );
    }
  }

  @override
  bool shouldRepaint(covariant ThunderPainter oldDelegate) => true;
}


class RainDrop {
  final double x;
  final double speed;
  final double length;

  RainDrop({required this.x, required this.speed, required this.length});
}

class SnowFlake {
  final double x;
  final double speed;
  final double size;
  final double swing;

  SnowFlake({
    required this.x,
    required this.speed,
    required this.size,
    required this.swing,
  });
}

class CloudData {
  final double y;
  final double speed;
  final double size;

  CloudData({required this.y, required this.speed, required this.size});
}
