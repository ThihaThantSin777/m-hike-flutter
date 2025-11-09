import 'dart:math';
import 'package:flutter/material.dart';
import 'package:m_hike/weather/domain/entities/weather.dart';

// Splash palette
const _darkTop = Color(0xFF0A1929);
const _darkMid = Color(0xFF1A2F42);
const _darkBot = Color(0xFF2A4A5E);
const _accent = Color(0xFF29B6F6);
const _accent2 = Color(0xFF03A9F4);
const _lightBlue = Color(0xFF81D4FA);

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
    final hasError = (errorMessage != null && errorMessage!.trim().isNotEmpty);

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        // neon glow like the splash
        boxShadow: [
          BoxShadow(
            color: _accent.withValues(alpha: 0.18),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            // glass + cosmic gradient
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_darkTop, _darkMid, _darkBot],
            ),
            border: Border.all(
              color: _accent.withValues(alpha: 0.22),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              // HEADER
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _accent.withValues(alpha: 0.20),
                      _accent.withValues(alpha: 0.06),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [_accent, _accent2],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: _accent.withValues(alpha: 0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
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
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const Spacer(),
                    if (onRefresh != null)
                      _RefreshButton(
                        onTap: isLoading ? null : onRefresh!,
                        spinning: isLoading,
                      ),
                  ],
                ),
              ),

              Container(height: 1, color: Colors.white.withValues(alpha: 0.06)),

              // BODY STATES
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: isLoading
                    ? const _LoadingState(key: ValueKey('loading'))
                    : hasError
                    ? _ErrorState(
                        key: const ValueKey('error'),
                        message: errorMessage!,
                        onRetry: onRefresh,
                      )
                    : _WeatherContent(
                        key: const ValueKey('content'),
                        weather: weather,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RefreshButton extends StatelessWidget {
  const _RefreshButton({required this.onTap, required this.spinning});

  final VoidCallback? onTap;
  final bool spinning;

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      duration: const Duration(milliseconds: 600),
      turns: spinning ? 1 : 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
          ),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.refresh, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      alignment: Alignment.center,
      child: Column(
        children: [
          TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 800),
            tween: Tween(begin: 0.0, end: 1.0),
            curve: Curves.easeOutBack,
            builder: (context, v, child) => Transform.scale(
              scale: 0.85 + (0.15 * v),
              child: Opacity(opacity: v, child: child),
            ),
            child: const SizedBox(
              height: 64,
              width: 64,
              child: CircularProgressIndicator(color: _accent, strokeWidth: 4),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Loading weather...',
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      alignment: Alignment.center,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.red.withValues(alpha: 0.35)),
            ),
            child: const Icon(
              Icons.error_outline,
              size: 40,
              color: Colors.redAccent,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Unable to load weather',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _accent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent({super.key, required this.weather});

  final Weather weather;

  IconData _icon(String d) {
    if (d.contains('rain')) return Icons.umbrella;
    if (d.contains('snow')) return Icons.ac_unit;
    if (d.contains('cloud')) return Icons.cloud;
    if (d.contains('clear') || d.contains('sun')) return Icons.wb_sunny;
    if (d.contains('thunder') || d.contains('storm')) return Icons.flash_on;
    return Icons.cloud;
  }

  @override
  Widget build(BuildContext context) {
    final desc = weather.weatherDescription.toLowerCase();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // ANIM AREA
          SizedBox(
            height: 200,
            child: Stack(
              children: [
                if (desc.contains('rain'))
                  const RainAnimation()
                else if (desc.contains('snow'))
                  const SnowAnimation()
                else if (desc.contains('cloud'))
                  const CloudAnimation()
                else if (desc.contains('clear') || desc.contains('sun'))
                  const SunAnimation()
                else if (desc.contains('thunder') || desc.contains('storm'))
                  const ThunderAnimation()
                else
                  const CloudAnimation(),

                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // TEMP + DESC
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
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                      height: 1,
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(top: 8),
                                    child: Text(
                                      '°C',
                                      style: TextStyle(
                                        fontSize: 28,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(
                                    _icon(desc),
                                    color: _lightBlue,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      '${weather.weatherDescription[0].toUpperCase()}${weather.weatherDescription.substring(1)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white.withValues(
                                          alpha: 0.9,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // ROUND ICON
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _accent.withValues(alpha: 0.15),
                            border: Border.all(
                              color: _accent.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Center(
                            child: AnimatedWeatherIcon(description: desc),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // DETAILS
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

          const SizedBox(height: 18),

          // LOCATION PILL (glass)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.white),
                const SizedBox(width: 6),
                Text(
                  '${weather.cityName}, ${weather.country}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WeatherDetailCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const WeatherDetailCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.9 + (0.1 * value),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.40), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.18),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withValues(alpha: 0.75)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.circle,
                color: Colors.white,
                size: 0,
              ), // spacer icon bg
            ),
            Icon(icon, color: Colors.white, size: 0), // (hidden; visible below)
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.75),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======= Animations & helpers from your original (kept intact, minor color tweaks where needed) =======

class AnimatedWeatherIcon extends StatefulWidget {
  final String description;

  const AnimatedWeatherIcon({super.key, required this.description});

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

  IconData _icon(String d) {
    if (d.contains('rain')) return Icons.umbrella;
    if (d.contains('snow')) return Icons.ac_unit;
    if (d.contains('cloud')) return Icons.cloud;
    if (d.contains('thunder') || d.contains('storm')) return Icons.flash_on;
    return Icons.cloud;
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.description;
    if (d.contains('clear') || d.contains('sun')) {
      return AnimatedBuilder(
        animation: _controller,
        builder: (_, _) => CustomPaint(
          size: const Size(60, 60),
          painter: SunIconPainter(rotation: _controller.value * 2 * pi),
        ),
      );
    }
    return Icon(_icon(d), size: 56, color: _lightBlue);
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
      final start = Offset(cos(angle) * 15, sin(angle) * 15);
      final end = Offset(cos(angle) * 25, sin(angle) * 25);
      canvas.drawLine(start, end, paint..strokeWidth = 4);
    }
    canvas.restore();

    canvas.drawCircle(center, 12, paint);
  }

  @override
  bool shouldRepaint(covariant SunIconPainter oldDelegate) =>
      oldDelegate.rotation != rotation;
}

// --- Rain
class RainAnimation extends StatefulWidget {
  const RainAnimation({super.key});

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
      builder: (_, _) => CustomPaint(
        size: Size.infinite,
        painter: RainPainter(rainDrops: rainDrops, progress: _controller.value),
      ),
    );
  }
}

class RainPainter extends CustomPainter {
  final List<RainDrop> rainDrops;
  final double progress;

  RainPainter({required this.rainDrops, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..strokeCap = StrokeCap.round;
    for (final drop in rainDrops) {
      final startY = -50 + (size.height + 50) * ((progress * drop.speed) % 1);
      final x = drop.x * size.width;

      paint
        ..strokeWidth = 2
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _accent.withValues(alpha: 0.6),
            _accent.withValues(alpha: 0.2),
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

// --- Snow
class SnowAnimation extends StatefulWidget {
  const SnowAnimation({super.key});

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
      builder: (_, _) => CustomPaint(
        size: Size.infinite,
        painter: SnowPainter(
          snowFlakes: snowFlakes,
          progress: _controller.value,
        ),
      ),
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
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.fill;
    for (final flake in snowFlakes) {
      final p = (progress * flake.speed) % 1;
      final y = -20 + (size.height + 20) * p;
      final x = (flake.x + sin(p * 10) * flake.swing) * size.width;
      canvas.drawCircle(Offset(x, y), flake.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SnowPainter oldDelegate) => true;
}

// --- Clouds
class CloudAnimation extends StatefulWidget {
  const CloudAnimation({super.key});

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
      builder: (_, _) => CustomPaint(
        size: Size.infinite,
        painter: CloudPainter(clouds: clouds, progress: _controller.value),
      ),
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
      final p = (progress * cloud.speed) % 1;
      final x = -cloud.size - 50 + (size.width + cloud.size + 100) * p;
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

// --- Sun bg
class SunAnimation extends StatefulWidget {
  const SunAnimation({super.key});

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
      builder: (_, _) => CustomPaint(
        size: Size.infinite,
        painter: SunBackgroundPainter(scale: _scaleAnimation.value),
      ),
    );
  }
}

class SunBackgroundPainter extends CustomPainter {
  final double scale;

  SunBackgroundPainter({required this.scale});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.75;
    final cy = size.height * 0.3;

    final glowPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFFFA726).withValues(alpha: 0.3),
              const Color(0xFFFFA726).withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(center: Offset(cx, cy), radius: 60 * scale),
          );

    canvas.drawCircle(Offset(cx, cy), 60 * scale, glowPaint);

    final sunPaint = Paint()
      ..color = const Color(0xFFFFA726).withValues(alpha: 0.85);
    canvas.drawCircle(Offset(cx, cy), 35 * scale, sunPaint);
  }

  @override
  bool shouldRepaint(covariant SunBackgroundPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

// --- Thunder
class ThunderAnimation extends StatefulWidget {
  const ThunderAnimation({super.key});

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
          builder: (_, _) => CustomPaint(
            size: Size.infinite,
            painter: ThunderPainter(progress: _controller.value),
          ),
        ),
      ],
    );
  }
}

class ThunderPainter extends CustomPainter {
  final double progress;

  ThunderPainter({required this.progress});

  double _flashAlpha() {
    if (progress < 0.1) return progress * 6;
    if (progress < 0.13) return 0.6;
    if (progress < 0.2) return 0.0;
    if (progress < 0.3) return (progress - 0.2) * 8;
    return 0.0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final a = _flashAlpha();

    if (a > 0) {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = Colors.white.withValues(alpha: a * 0.3),
      );
    }

    if (a > 0.3) {
      final path = Path();
      final cx = size.width * 0.6;
      path.moveTo(cx, 0);
      path.lineTo(cx - 20, size.height * 0.3);
      path.lineTo(cx + 10, size.height * 0.3);
      path.lineTo(cx - 15, size.height * 0.7);
      path.lineTo(cx + 5, size.height * 0.45);
      path.lineTo(cx + 20, size.height * 0.45);
      path.close();

      canvas.drawPath(
        path,
        Paint()..color = const Color(0xFFFFEB3B).withValues(alpha: a),
      );
    }
  }

  @override
  bool shouldRepaint(covariant ThunderPainter oldDelegate) => true;
}

// ======= Data holders =======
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
