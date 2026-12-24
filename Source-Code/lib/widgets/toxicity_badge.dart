import 'package:flutter/material.dart';
import '../models/toxicity_level.dart';

class ToxicityBadge extends StatelessWidget {
  final ToxicityLevel level;
  final bool compact;

  const ToxicityBadge({
    super.key,
    required this.level,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: level.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: level.color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            level.icon,
            size: compact ? 14 : 16,
            color: level.color,
          ),
          const SizedBox(width: 4),
          Text(
            level.label,
            style: TextStyle(
              color: level.color,
              fontWeight: FontWeight.w700,
              fontSize: compact ? 11 : 12,
            ),
          ),
        ],
      ),
    );
  }
}
