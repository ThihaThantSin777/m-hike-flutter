import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:m_hike/features/hike_management/presentation/pages/hike_list_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final AnimationController _fadeController;
  late final AnimationController _pulseController;
  late final AnimationController _shimmerController;
  late final AnimationController _pathController;

  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _pulseAnim;
  late final Animation<double> _shimmerAnim;
  late final Animation<double> _pathAnim;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _scaleAnim = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnim = CurvedAnimation(
      parent: _fadeController,
      curve: const Interval(0.25, 1.0, curve: Curves.easeIn),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _pulseAnim = Tween<double>(begin: 0.98, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.fastOutSlowIn),
    );

    _pulseController.repeat(reverse: true);

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _shimmerAnim = Tween<double>(begin: 0, end: 400).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );

    _pathController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _pathAnim = CurvedAnimation(
      parent: _pathController,
      curve: Curves.fastOutSlowIn,
    );

    _scaleController.forward();
    _fadeController.forward();
    _pulseController.repeat(reverse: true);
    _shimmerController.repeat();
    _pathController.repeat(reverse: true);

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => HikeListPage()),
        (_) => false,
      );
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    _pulseController.dispose();
    _shimmerController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const darkTop = Color(0xFF0A1929);
    const darkMid = Color(0xFF1A2F42);
    const darkBot = Color(0xFF2A4A5E);
    const accentBlue = Color(0xFF29B6F6);
    const lightBlue = Color(0xFF81D4FA);

    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _scaleAnim,
          _fadeAnim,
          _pulseAnim,
          _shimmerAnim,
          _pathAnim,
        ]),
        builder: (context, _) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [darkTop, darkMid, darkBot],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _StarsPainter(shimmerShift: _shimmerAnim.value),
                  ),
                ),

                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.scale(
                        scale: _scaleAnim.value * _pulseAnim.value,
                        child: const SizedBox(
                          width: 140,
                          height: 140,
                          child: _MountainMark(),
                        ),
                      ),
                      const SizedBox(height: 32),

                      Opacity(
                        opacity: _fadeAnim.value,
                        child: const Text(
                          'M-Hike',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 56,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),

                      Opacity(
                        opacity: _fadeAnim.value,
                        child: Container(
                          width: 80,
                          height: 4,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF4FC3F7),
                                accentBlue,
                                Color(0xFF03A9F4),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      Opacity(
                        opacity: _fadeAnim.value,
                        child: const Text(
                          'EXPLORE • TRACK • DISCOVER',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: lightBlue,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 56,
                  child: Opacity(
                    opacity: _fadeAnim.value,
                    child: Column(
                      children: [
                        Container(
                          height: 1,
                          width: 60,
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Your Adventure Starts Here',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 380),
                    child: _MovingTagAlongCurve(
                      t: _pathAnim.value,
                      label: 'TRAILBLAZE',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StarsPainter extends CustomPainter {
  _StarsPainter({required this.shimmerShift});

  final double shimmerShift;

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    final stars = <(Offset, double)>[
      (Offset(width * 0.15, height * 0.2), 3),
      (Offset(width * 0.85, height * 0.15), 2.5),
      (Offset(width * 0.25, height * 0.35), 2),
      (Offset(width * 0.75, height * 0.4), 3.5),
      (Offset(width * 0.9, height * 0.6), 2),
      (Offset(width * 0.1, height * 0.7), 2.5),
      (Offset(width * 0.5, height * 0.25), 1.8),
      (Offset(width * 0.65, height * 0.75), 2.2),
    ];

    for (final star in stars) {
      final position = star.$1;
      final baseSize = star.$2;
      final twinkle =
          math.sin(shimmerShift / 100.0 + position.dx + position.dy) * 0.5 +
          0.5;
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: 0.3 + twinkle * 0.4)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(position, baseSize * (0.8 + twinkle * 0.4), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarsPainter oldDelegate) =>
      oldDelegate.shimmerShift != shimmerShift;
}

class _MovingTagAlongCurve extends StatelessWidget {
  const _MovingTagAlongCurve({required this.t, this.label = 'TRAILBLAZE'});

  final double t;
  final String label;

  @override
  Widget build(BuildContext context) {
    const boxW = 280.0;
    const boxH = 120.0;

    final p0 = Offset(boxW * 0.1, boxH * 0.8);
    final p1 = Offset(boxW * 0.5, boxH * 0.1);
    final p2 = Offset(boxW * 0.9, boxH * 0.8);

    final clampedT = t.clamp(0.0, 1.0);
    final pos = _quadBezier(p0, p1, p2, clampedT);

    final depthScale = 0.94 + 0.12 * math.sin(clampedT * math.pi);

    return SizedBox(
      width: boxW,
      height: boxH,
      child: Stack(
        children: [
          Positioned(
            left: pos.dx,
            top: pos.dy,
            child: Transform.scale(
              scale: depthScale,
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0288D1), Color(0xFF0277BD)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Offset _quadBezier(Offset p0, Offset p1, Offset p2, double t) {
    final u = 1 - t;
    final x = u * u * p0.dx + 2 * u * t * p1.dx + t * t * p2.dx;
    final y = u * u * p0.dy + 2 * u * t * p1.dy + t * t * p2.dy;
    return Offset(x, y);
  }
}

class _MountainMark extends StatelessWidget {
  const _MountainMark();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        Positioned.fill(child: _MountainIcon(glowMode: true)),

        Positioned.fill(child: _MountainIcon(glowMode: false)),
      ],
    );
  }
}

class _MountainIcon extends StatelessWidget {
  const _MountainIcon({this.glowMode = false,});
  final bool glowMode;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _MountainPainter(glowMode: glowMode));
  }
}

class _MountainPainter extends CustomPainter {
  const _MountainPainter({required this.glowMode});

  final bool glowMode;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    if (glowMode) {
      final accent = const Color(0xFF29B6F6);
      final glowPaint = Paint()
        ..color = accent.withValues(alpha: 0.65)
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);

      final glowPath = Path()
        ..moveTo(0, h)
        ..lineTo(w * 0.35, h * 0.2)
        ..lineTo(w * 0.6, h)
        ..close()
        ..moveTo(w * 0.25, h)
        ..lineTo(w * 0.5, h * 0.35)
        ..lineTo(w * 0.75, h)
        ..close()
        ..moveTo(w * 0.4, h)
        ..lineTo(w * 0.65, h * 0.25)
        ..lineTo(w, h)
        ..close();

      canvas.drawPath(glowPath, glowPaint);
      return;
    }

    final path1 = Path()
      ..moveTo(0, h)
      ..lineTo(w * 0.35, h * 0.2)
      ..lineTo(w * 0.6, h)
      ..close();
    final path2 = Path()
      ..moveTo(w * 0.25, h)
      ..lineTo(w * 0.5, h * 0.35)
      ..lineTo(w * 0.75, h)
      ..close();
    final path3 = Path()
      ..moveTo(w * 0.4, h)
      ..lineTo(w * 0.65, h * 0.25)
      ..lineTo(w, h)
      ..close();

    final paint1 = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFE1F5FE), Color(0xFFB3E5FC)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    final paint2 = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF81D4FA), Color(0xFF4FC3F7)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    final paint3 = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF29B6F6), Color(0xFF03A9F4)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2);
    canvas.drawPath(path3, paint3);

    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(path2, stroke);

    final sunCenter = Offset(w * 0.5, h * 0.15);
    final sunPaintCore = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFFFF9C4), Color(0xFFFFF59D), Color(0xFFFFF176)],
      ).createShader(Rect.fromCircle(center: sunCenter, radius: w * 0.13));
    canvas.drawCircle(sunCenter, w * 0.13, sunPaintCore);

    final halo = Paint()
      ..color = const Color(0xFFFFF176).withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(sunCenter, w * 0.17, halo);
  }

  @override
  bool shouldRepaint(covariant _MountainPainter oldDelegate) =>
      oldDelegate.glowMode != glowMode;
}
