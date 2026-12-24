import 'package:flutter/material.dart';

enum PetType {
  dog,
  cat,
  bird;

  String get label {
    switch (this) {
      case PetType.dog:
        return 'Dogs';
      case PetType.cat:
        return 'Cats';
      case PetType.bird:
        return 'Birds';
    }
  }

  String get singularLabel {
    switch (this) {
      case PetType.dog:
        return 'Dog';
      case PetType.cat:
        return 'Cat';
      case PetType.bird:
        return 'Bird';
    }
  }

  IconData get icon {
    switch (this) {
      case PetType.dog:
        return Icons.pets;
      case PetType.cat:
        return Icons.cruelty_free;
      case PetType.bird:
        return Icons.flutter_dash;
    }
  }

  static PetType fromKey(String key) {
    switch (key.toLowerCase()) {
      case 'cat':
      case 'cats':
        return PetType.cat;
      case 'bird':
      case 'birds':
        return PetType.bird;
      case 'dog':
      case 'dogs':
      default:
        return PetType.dog;
    }
  }
}
