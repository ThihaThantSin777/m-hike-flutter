import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/hike.dart';

class HikeCard extends StatelessWidget {
  final Hike hike;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const HikeCard({
    super.key,
    required this.hike,
    required this.onTap,
    this.onDelete,
  });

  
  static const _darkTop = Color(0xFF0A1929);
  static const _darkMid = Color(0xFF1A2F42);
  static const _darkBot = Color(0xFF2A4A5E);
  static const _accentBlue = Color(0xFF29B6F6);
  static const _lightBlue = Color(0xFF81D4FA);

  @override
  Widget build(BuildContext context) {
    final dateFormatter = DateFormat('MMM dd, yyyy');
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          
          boxShadow: [
            BoxShadow(
              color: _accentBlue.withValues(alpha: 0.15),
              blurRadius: 22,
              spreadRadius: 1,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Ink(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_darkTop, _darkMid],
                ),
                border: Border.all(
                  color: _accentBlue.withValues(alpha: 0.18),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Stack(
                    children: [
                      Container(
                        height: 170,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [_accentBlue, _darkBot],
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.landscape_rounded,
                            size: 92,
                            color: Colors.white.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                      
                      Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white.withValues(alpha: 0.10),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      
                      Positioned(
                        left: 12,
                        bottom: 12,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                            boxShadow: [
                              BoxShadow(
                                color: _accentBlue.withValues(alpha: 0.18),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  size: 14,
                                  color: _lightBlue.withValues(alpha: 0.95),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  dateFormatter.format(hike.date),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                    color: Colors.white.withValues(alpha: 0.95),
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (onDelete != null)
                        Positioned(
                          top: 8,
                          right: 8,
                          child: IconButton.filled(
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.redAccent.withValues(alpha: 0.9),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: onDelete,
                            icon: const Icon(Icons.delete_rounded),
                          ),
                        ),
                    ],
                  ),

                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        Text(
                          hike.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                            color: Colors.white.withValues(alpha: 0.98),
                          ),
                        ),
                        const SizedBox(height: 6),

                        
                        Row(
                          children: [
                            Icon(Icons.place_rounded, size: 18, color: Colors.white.withValues(alpha: 0.65)),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                hike.location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.75),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _infoChip(
                              icon: Icons.straighten_rounded,
                              label: '${_formatDistance(hike.length)} km',
                              color: _accentBlue,
                            ),
                            _infoChip(
                              icon: Icons.trending_up_rounded,
                              label: hike.difficulty,
                              color: _difficultyColor(hike.difficulty),
                            ),
                            _infoChip(
                              icon: hike.parkingAvailable
                                  ? Icons.local_parking_rounded
                                  : Icons.block_rounded,
                              label: hike.parkingAvailable ? 'Parking' : 'No Parking',
                              color: hike.parkingAvailable
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFFFF8F00),
                            ),
                          ],
                        ),

                        if ((hike.description ?? '').isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Text(
                            hike.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.70),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: Container(
                      height: 2,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF4FC3F7), _accentBlue, Color(0xFF03A9F4)],
                        ),
                      ),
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

  Widget _infoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.45), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color.withValues(alpha: 0.95)),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.95),
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }

  Color _difficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return const Color(0xFF2E7D32);
      case 'moderate':
        return const Color(0xFFFF8F00);
      case 'hard':
        return const Color(0xFFD32F2F);
      case 'expert':
        return const Color(0xFF6A1B9A);
      default:
        return _lightBlue;
    }
  }

  String _formatDistance(num value) {
    if (value is int || value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(1);
  }
}
