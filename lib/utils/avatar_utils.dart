import 'package:flutter/material.dart';
import '../models/animal_avatar_model.dart';

/// Helper utilities for the Animal Avatar Creator app
class AvatarUtils {
  /// Get the emoji representation of an animal type
  static String getAnimalEmoji(AnimalType animal) {
    switch (animal) {
      case AnimalType.cat:
        return '🐱';
      case AnimalType.dog:
        return '🐶';
      case AnimalType.rabbit:
        return '🐰';
      case AnimalType.panda:
        return '🐼';
      case AnimalType.fox:
        return '🦊';
      case AnimalType.bear:
        return '🐻';
    }
  }

  /// Get the display name for a hair style
  static String getHairStyleName(HairStyle style) {
    switch (style) {
      case HairStyle.straight:
        return 'Straight';
      case HairStyle.wavy:
        return 'Wavy';
      case HairStyle.curly:
        return 'Curly';
      case HairStyle.spiky:
        return 'Spiky';
      case HairStyle.mohawk:
        return 'Mohawk';
    }
  }

  /// Get the display name for an eye style
  static String getEyeStyleName(EyeStyle style) {
    switch (style) {
      case EyeStyle.round:
        return 'Round';
      case EyeStyle.oval:
        return 'Oval';
      case EyeStyle.almond:
        return 'Almond';
      case EyeStyle.closed:
        return 'Closed';
    }
  }

  /// Get the display name for an animal type
  static String getAnimalName(AnimalType animal) {
    switch (animal) {
      case AnimalType.cat:
        return 'Cat';
      case AnimalType.dog:
        return 'Dog';
      case AnimalType.rabbit:
        return 'Rabbit';
      case AnimalType.panda:
        return 'Panda';
      case AnimalType.fox:
        return 'Fox';
      case AnimalType.bear:
        return 'Bear';
    }
  }

  /// Get color name from a Color object
  static String getColorName(Color color) {
    if (color == Colors.red) return 'Red';
    if (color == Colors.orange) return 'Orange';
    if (color == Colors.yellow) return 'Yellow';
    if (color == Colors.green) return 'Green';
    if (color == Colors.blue) return 'Blue';
    if (color == Colors.purple) return 'Purple';
    if (color == Colors.pink) return 'Pink';
    if (color == Colors.brown) return 'Brown';
    if (color == Colors.grey) return 'Grey';
    if (color == Colors.black) return 'Black';
    if (color == Colors.white) return 'White';
    if (color == const Color(0xFFFF9D5C)) return 'Peach';
    return 'Custom Color';
  }

  /// Create a summary string of the current avatar configuration
  static String createAvatarSummary(AnimalAvatar avatar) {
    return '''Animal Avatar Summary:
Animal: ${getAnimalName(avatar.animal)}
Size: ${avatar.size.toStringAsFixed(1)}x
Hair: ${getHairStyleName(avatar.hairStyle)}
Eyes: ${getEyeStyleName(avatar.eyeStyle)}
Body Color: ${getColorName(avatar.bodyColor)}
Eye Color: ${getColorName(avatar.eyeColor)}
Hair Color: ${getColorName(avatar.hairColor)}''';
  }
}

/// Extensions for Color class
extension ColorExtensions on Color {
  /// Convert Color to hex string representation
  String toHexString() {
    return '#${value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
  }

  /// Get the display name for this color
  String getDisplayName() {
    return AvatarUtils.getColorName(this);
  }
}

/// Extensions for AnimalAvatar class
extension AvatarExtensions on AnimalAvatar {
  /// Get a summary description of this avatar
  String getSummary() {
    return AvatarUtils.createAvatarSummary(this);
  }

  /// Check if avatar has default values
  bool isDefault() {
    return this == AnimalAvatar();
  }
}
