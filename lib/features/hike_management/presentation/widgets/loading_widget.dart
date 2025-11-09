import 'package:flutter/material.dart';


class LoadingWidget extends StatelessWidget {
  final String? message;
  final String secondaryHint;

  const LoadingWidget({
    super.key,
    this.message,
    this.secondaryHint = "Please wait a moment",
  });

  static const _deepBlue = Color(0xFF1565C0);
  static const _midBlue = Color(0xFF0D47A1);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleColor = theme.brightness == Brightness.dark
        ? Colors.white
        : _midBlue;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _deepBlue.withValues(alpha: 0.06),
                  Colors.white.withValues(
                    alpha: theme.brightness == Brightness.dark ? 0.06 : 0.92,
                  ),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: _deepBlue.withValues(alpha: 0.08),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(color: _deepBlue.withValues(alpha: 0.08)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 38),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _AnimatedLoaderIcon(),
                  const SizedBox(height: 26),
                  Text(
                    message ?? "Loading...",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: titleColor,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    secondaryHint,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedLoaderIcon extends StatefulWidget {
  const _AnimatedLoaderIcon();

  @override
  State<_AnimatedLoaderIcon> createState() => _AnimatedLoaderIconState();
}

class _AnimatedLoaderIconState extends State<_AnimatedLoaderIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac;

  static const _dur = Duration(milliseconds: 1600);

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(vsync: this, duration: _dur)..repeat();
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      value: 'Loading',
      child: AnimatedBuilder(
        animation: _ac,
        builder: (_, _) => SizedBox(
          height: 86,
          width: 86,
          child: Stack(
            alignment: Alignment.center,
            children: [
              
              Container(
                height: 86,
                width: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF29B6F6)
                      .withValues(alpha: 0.15 + (_ac.value * 0.08)),
                ),
              ),
              const CircularProgressIndicator(
                strokeWidth: 5,
                valueColor: AlwaysStoppedAnimation(Color(0xFF1565C0)),
              ),
              const Icon(
                Icons.hiking_rounded,
                size: 38,
                color: Color(0xFF1565C0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
