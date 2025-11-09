import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  final String message;
  final String? subtitle;
  final IconData icon;

  final Widget? action;

  final VoidCallback? onActionPressed;
  final String? actionLabel;
  final IconData? actionIcon;
  final String? actionTooltip;

  final bool dense;

  const EmptyStateWidget({
    super.key,
    required this.message,
    this.subtitle,
    this.icon = Icons.inbox_outlined,
    this.action,
    this.onActionPressed,
    this.actionLabel,
    this.actionIcon,
    this.actionTooltip,
    this.dense = false,
  });

  static const _darkTop = Color(0xFF0A1929);
  static const _darkMid = Color(0xFF1A2F42);
  static const _accentBlue = Color(0xFF29B6F6);
  static const _deepBlue = Color(0xFF1565C0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isNarrow = MediaQuery.sizeOf(context).width < 360;
    final titleColor = theme.brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF0D47A1);

    final verticalPad = dense ? 16.0 : 24.0;
    final cardRadius = BorderRadius.circular(24);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(verticalPad),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _darkTop.withValues(alpha: 0.04),
                  _darkMid.withValues(alpha: 0.04),
                  Colors.white.withValues(
                    alpha: theme.brightness == Brightness.dark ? 0.06 : 0.90,
                  ),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
              borderRadius: cardRadius,
              boxShadow: [
                BoxShadow(
                  color: _deepBlue.withValues(alpha: 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(color: _accentBlue.withValues(alpha: 0.10)),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                0,
                dense ? 20 : 28,
                0,
                dense ? 16 : 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.85, end: 1.0),
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.easeOutBack,
                    builder: (_, scale, child) =>
                        Transform.scale(scale: scale, child: child),
                    child: Semantics(
                      label: 'Empty state',
                      hint: subtitle ?? 'No content available',
                      child: Container(
                        margin: EdgeInsets.only(top: dense ? 8 : 12),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF4FC3F7), _accentBlue],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _accentBlue.withValues(alpha: 0.30),
                              blurRadius: 26,
                              spreadRadius: 2,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Icon(
                          icon,
                          size: isNarrow ? 56 : 72,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: dense ? 14 : 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                        height: 1.25,
                      ),
                    ),
                  ),

                  if (subtitle != null) ...[
                    SizedBox(height: dense ? 6 : 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28.0),
                      child: Text(
                        subtitle!,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],

                  SizedBox(height: dense ? 12 : 20),

                  if (action != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: action!,
                    )
                  else if (onActionPressed != null && actionLabel != null)
                    _GradientActionButton(
                      label: actionLabel!,
                      onPressed: onActionPressed!,
                      icon: actionIcon ?? Icons.add_rounded,
                      tooltip: actionTooltip,
                    ),

                  SizedBox(height: dense ? 16 : 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GradientActionButton extends StatelessWidget {
  const _GradientActionButton({
    required this.label,
    required this.onPressed,
    this.icon = Icons.add_rounded,
    this.tooltip,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData icon;
  final String? tooltip;

  static const _accentBlue = Color(0xFF29B6F6);
  static const _deepBlue = Color(0xFF1565C0);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);

    final btn = DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_accentBlue, _deepBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: _deepBlue.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: tooltip == null ? btn : Tooltip(message: tooltip!, child: btn),
    );
  }
}
