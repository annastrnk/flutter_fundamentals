import 'package:flutter/material.dart';

class ChartBar extends StatelessWidget {
  final String label;
  final int count;
  final double value;
  final Color color;
  final AnimationController controller;

  const ChartBar({
    super.key,
    required this.label,
    required this.count,
    required this.value,
    required this.color,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final heightAnimation = Tween<double>(
      begin: 0.0,
      end: value,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    final colorAnimation =
        ColorTween(begin: color.withValues(alpha: 0.2), end: color).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.0, 0.7, curve: Curves.easeIn),
          ),
        );
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              child: Text(
                '$count',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 45,
              height: (650 * heightAnimation.value).clamp(0.0, 700.0),
              decoration: BoxDecoration(
                color: colorAnimation.value,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
