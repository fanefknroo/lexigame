# Architecture & Extension Guide

## Project Architecture

### Design Pattern: MVVM-Lite
The app uses a simplified Model-View-ViewModel pattern:
- **Models** (`animal_avatar_model.dart`): Data layer with immutable `AnimalAvatar` class
- **Views** (`avatar_customizer_screen.dart`): UI layer with `StatefulWidget`
- **Painters** (`avatar_painter.dart`): Custom rendering logic

### State Management
Using simple `setState()` approach:
```dart
void updateAvatar(AnimalAvatar newAvatar) {
  setState(() {
    avatar = newAvatar;
  });
}
```

### Data Flow
```
User Interaction (Slider, Button, Chip)
            ↓
updateAvatar() method called with new AnimalAvatar
            ↓
setState() triggers rebuild
            ↓
AvatarDisplay widget rebuilds with new avatar
            ↓
AvatarPainter repaints with updated data
```

## File Breakdown

### `lib/main.dart`
**Purpose**: App entry point  
**Contains**: `AnimalAvatarApp` widget defining theme and routing  
**Key Methods**: `main()`, `build()`

### `lib/models/animal_avatar_model.dart`
**Purpose**: Data model layer  
**Contains**: 
- `AnimalType` enum (cat, dog, rabbit, panda, fox, bear)
- `HairStyle` enum (straight, wavy, curly, spiky, mohawk)
- `EyeStyle` enum (round, oval, almond, closed)
- `AnimalAvatar` class with immutable pattern

**Key Features**:
- Immutable design using `final` fields
- `copyWith()` method for creating modified copies
- Centralized avatar configuration

### `lib/screens/avatar_customizer_screen.dart`
**Purpose**: Main UI screen  
**Contains**: 
- `AvatarCustomizerScreen` StatefulWidget
- `_AvatarCustomizerScreenState` with UI logic

**Key Widgets**:
- `AvatarDisplay` - Shows the avatar
- `Slider` - Size adjustment
- `ChoiceChip` - Hair/Eye style selection
- `GestureDetector` - Animal selection
- Color selector with horizontal scroll

### `lib/widgets/avatar_display.dart`
**Purpose**: Reusable avatar display component  
**Contains**: `AvatarDisplay` widget with custom paint

### `lib/utils/avatar_painter.dart`
**Purpose**: Custom painting for avatars  
**Contains**: 
- `AvatarPainter` class extending `CustomPainter`
- Individual `_draw[Animal]()` methods (6 methods)
- `_drawHair()` method for different hair styles
- `_drawEyes()` method for different eye styles

**Drawing Strategy**:
- Uses Canvas to draw shapes
- Applies transformations based on avatar size
- Combines Paint objects for different visual elements

### `lib/utils/avatar_utils.dart`
**Purpose**: Helper functions and extensions  
**Contains**:
- `AvatarUtils` class with static helper methods
- `ColorExtensions` for Color utilities
- `AvatarExtensions` for AnimalAvatar utilities

### `lib/config/app_config.dart`
**Purpose**: Centralized configuration  
**Contains**:
- `AppTheme` class with Material 3 theming
- `AppConfig` class with constants

## How to Extend the App

### 1. Add a New Animal Type

#### Step 1: Add to Enum
In `lib/models/animal_avatar_model.dart`:
```dart
enum AnimalType {
  cat,
  dog,
  rabbit,
  panda,
  fox,
  bear,
  lion,  // New animal
}
```

#### Step 2: Add Drawing Method
In `lib/utils/avatar_painter.dart`:
```dart
void _drawLion(Canvas canvas, double centerX, double centerY, double scale) {
  // Lion head with mane
  final paint = Paint()..color = avatar.bodyColor;
  
  // Draw mane (circular pattern)
  for (int i = 0; i < 12; i++) {
    final angle = (i * 30) * 3.14159 / 180;
    final x = centerX + 60 * scale * (angle.cos());
    final y = centerY + 60 * scale * (angle.sin());
    canvas.drawCircle(Offset(x, y), 20 * scale, paint);
  }
  
  // Draw face and features similar to other animals
  // ... rest of implementation
}
```

#### Step 3: Add Case to Switch
In `lib/utils/avatar_painter.dart` `paint()` method:
```dart
case AnimalType.lion:
  _drawLion(canvas, centerX, centerY, scale);
  break;
```

#### Step 4: Add to Utils
In `lib/utils/avatar_utils.dart`:
```dart
case AnimalType.lion:
  return '🦁';
```

#### Step 5: Rebuild
The UI will automatically show the new animal option!

### 2. Add a New Hair Style

#### Step 1: Add to Enum
In `lib/models/animal_avatar_model.dart`:
```dart
enum HairStyle {
  straight,
  wavy,
  curly,
  spiky,
  mohawk,
  afro,  // New style
}
```

#### Step 2: Add to Paint Logic
In `lib/utils/avatar_painter.dart` `_drawHair()` method:
```dart
case HairStyle.afro:
  // Draw circular afro pattern
  for (int i = 0; i < 16; i++) {
    final angle = (i * 22.5) * 3.14159 / 180;
    final x = centerX + 50 * scale * (angle.cos());
    final y = centerY + 50 * scale * (angle.sin());
    canvas.drawCircle(Offset(x, y), 12 * scale, hairPaint);
  }
  break;
```

#### Step 3: Update Utils
In `lib/utils/avatar_utils.dart`:
```dart
case HairStyle.afro:
  return 'Afro';
```

### 3. Add a New Eye Style

#### Step 1: Add to Enum
In `lib/models/animal_avatar_model.dart`:
```dart
enum EyeStyle {
  round,
  oval,
  almond,
  closed,
  star,  // New style
}
```

#### Step 2: Add Drawing Logic
In `lib/utils/avatar_painter.dart` `_drawEyes()` method:
```dart
case EyeStyle.star:
  // Draw star-shaped eyes
  for (int eye = 0; eye < 2; eye++) {
    double x = centerX + (eye == 0 ? -eyeSpacing * scale : eyeSpacing * scale);
    _drawStar(canvas, x, centerY, 8 * scale, eyePaint);
  }
  break;
```

### 4. Add Color Picker Option

In `lib/screens/avatar_customizer_screen.dart`, modify `_buildColorOption()`:
```dart
final List<Color> colorOptions = [
  // ... existing colors
  Colors.cyan,  // New color
  Colors.lime,  // New color
];
```

### 5. Add More Customization Options

#### Create New Feature
1. Add field to `AnimalAvatar` class
2. Create selection UI in `avatar_customizer_screen.dart`
3. Update `AvatarPainter` to use the new field

**Example: Add Accessories**
```dart
// In animal_avatar_model.dart
enum Accessory { none, hat, glasses, scarf }

class AnimalAvatar {
  final Accessory accessory;
  // ... other fields
}
```

## Performance Optimization

### Current Performance
- Efficient canvas drawing without animation
- Uses `shouldRepaint()` to prevent unnecessary repaints
- Immutable data model reduces state issues

### Optimization Tips
1. **Memoization**: Cache frequently drawn shapes
2. **Lazy Loading**: Load resources on demand
3. **Batching**: Group drawing operations
4. **Custom Paint Optimization**: Use `shouldRasterize` for complex paths

### Future Improvements
```dart
// Add to AvatarPainter
@override
bool shouldRepaint(AvatarPainter oldDelegate) {
  // More granular comparison
  return oldDelegate.avatar.animal != avatar.animal ||
         oldDelegate.avatar.size != avatar.size ||
         oldDelegate.avatar.hairStyle != avatar.hairStyle;
}
```

## Testing Strategy

### Unit Tests Example
```dart
// test/models/animal_avatar_test.dart
void main() {
  test('Avatar creation with defaults', () {
    final avatar = AnimalAvatar();
    expect(avatar.animal, AnimalType.cat);
    expect(avatar.size, 1.0);
  });

  test('copyWith creates new instance', () {
    final avatar1 = AnimalAvatar();
    final avatar2 = avatar1.copyWith(size: 1.5);
    expect(avatar1.size, 1.0);
    expect(avatar2.size, 1.5);
  });
}
```

### Widget Tests Example
```dart
// test/widgets/avatar_display_test.dart
void main() {
  testWidgets('AvatarDisplay renders with avatar', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AvatarDisplay(avatar: AnimalAvatar()),
        ),
      ),
    );
    
    expect(find.byType(CustomPaint), findsOneWidget);
  });
}
```

## Common Patterns

### Immutable Updates
```dart
// DON'T: Modify directly
avatar.size = 1.5;

// DO: Use copyWith
avatar = avatar.copyWith(size: 1.5);
```

### Enum Iteration
```dart
// Get all animals
for (var animal in AnimalType.values) {
  print(AvatarUtils.getAnimalName(animal));
}
```

### State Management
```dart
// Simple state update
updateAvatar(avatar.copyWith(hairStyle: HairStyle.curly));

// Or inline
setState(() {
  avatar = avatar.copyWith(size: 1.2);
});
```

## Debugging Tips

### Enable Debug Logging
```dart
import 'dart:developer' as developer;

void debugAvatar() {
  developer.log('Current Avatar: ${avatar.getSummary()}');
}
```

### Use CustomPaint Debug
```dart
@override
void paint(Canvas canvas, Size size) {
  // Draw debug grid
  final paint = Paint()
    ..color = Colors.red
    ..strokeWidth = 1;
  
  for (int i = 0; i < size.width; i += 50) {
    canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
  }
}
```

### Handle Errors
```dart
try {
  updateAvatar(newAvatar);
} catch (e) {
  print('Error updating avatar: $e');
  // Show error to user
}
```

## Resources for Further Learning

- [Flutter Canvas Tutorial](https://api.flutter.dev/flutter/dart-ui/Canvas-class.html)
- [State Management in Flutter](https://flutter.dev/docs/development/data-and-backend/state-mgmt/intro)
- [Material Design 3](https://m3.material.io/)
- [Dart Enums](https://dart.dev/guides/language/language-tour#enums)
- [CustomPaint Documentation](https://api.flutter.dev/flutter/widgets/CustomPaint-class.html)

---

**Happy extending! 🚀**
