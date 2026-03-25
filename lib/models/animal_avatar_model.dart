import 'package:flutter/material.dart';

enum AnimalType {
  cat,
  dog,
  rabbit,
  panda,
  fox,
  bear,
}

enum HairStyle {
  straight,
  wavy,
  curly,
  spiky,
  mohawk,
}

enum EyeStyle {
  round,
  oval,
  almond,
  closed,
}

class AnimalAvatar {
  final AnimalType animal;
  final double size;
  final HairStyle hairStyle;
  final EyeStyle eyeStyle;
  final Color bodyColor;
  final Color eyeColor;
  final Color hairColor;

  AnimalAvatar({
    this.animal = AnimalType.cat,
    this.size = 1.0,
    this.hairStyle = HairStyle.straight,
    this.eyeStyle = EyeStyle.round,
    this.bodyColor = const Color(0xFFFF9D5C),
    this.eyeColor = const Color(0xFF000000),
    this.hairColor = const Color(0xFF8B4513),
  });

  AnimalAvatar copyWith({
    AnimalType? animal,
    double? size,
    HairStyle? hairStyle,
    EyeStyle? eyeStyle,
    Color? bodyColor,
    Color? eyeColor,
    Color? hairColor,
  }) {
    return AnimalAvatar(
      animal: animal ?? this.animal,
      size: size ?? this.size,
      hairStyle: hairStyle ?? this.hairStyle,
      eyeStyle: eyeStyle ?? this.eyeStyle,
      bodyColor: bodyColor ?? this.bodyColor,
      eyeColor: eyeColor ?? this.eyeColor,
      hairColor: hairColor ?? this.hairColor,
    );
  }
}
