import 'package:flutter/material.dart';

enum ToxicityLevel {
  safe,
  toxic,
  unknown;

  String get label {
    switch (this) {
      case ToxicityLevel.safe:
        return 'Safe';
      case ToxicityLevel.toxic:
        return 'Toxic';
      case ToxicityLevel.unknown:
        return 'Unknown';
    }
  }

  String get summary {
    switch (this) {
      case ToxicityLevel.safe:
        return 'Generally considered non-toxic';
      case ToxicityLevel.toxic:
        return 'Toxic — keep away from pet';
      case ToxicityLevel.unknown:
        return 'Unknown — treat as unsafe until verified';
    }
  }

  Color get color {
    switch (this) {
      case ToxicityLevel.safe:
        return const Color(0xFF2E7D32);
      case ToxicityLevel.toxic:
        return const Color(0xFFC62828);
      case ToxicityLevel.unknown:
        return const Color(0xFFEF6C00);
    }
  }

  Color get backgroundColor {
    switch (this) {
      case ToxicityLevel.safe:
        return const Color(0xFFE8F5E9);
      case ToxicityLevel.toxic:
        return const Color(0xFFFFEBEE);
      case ToxicityLevel.unknown:
        return const Color(0xFFFFF3E0);
    }
  }

  IconData get icon {
    switch (this) {
      case ToxicityLevel.safe:
        return Icons.check_circle_outline;
      case ToxicityLevel.toxic:
        return Icons.dangerous_outlined;
      case ToxicityLevel.unknown:
        return Icons.help_outline;
    }
  }
}
