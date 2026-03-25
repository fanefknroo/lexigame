# Quick Start Guide - Animal Avatar Creator

## Installation & Setup

### 1. Prerequisites
- **Flutter SDK**: 3.0.0 or higher
- **Dart SDK**: 3.0.0 or higher (comes with Flutter)
- **Development Environment**: VS Code, Android Studio, or IntelliJ

### 2. Setup Steps

#### Step 1: Verify Flutter Installation
```bash
flutter doctor
```

#### Step 2: Get Dependencies
```bash
cd lexigame
flutter pub get
```

#### Step 3: Run the App

**For Android:**
```bash
flutter run
```

**For iOS (macOS only):**
```bash
flutter run -d ios
```

**For Web (Chrome):**
```bash
flutter run -d chrome
```

**For macOS Desktop:**
```bash
flutter run -d macos
```

## Project Structure

```
lexigame/
├── lib/
│   ├── main.dart                              # App entry point
│   ├── config/
│   │   └── app_config.dart                    # App configuration & theme
│   ├── models/
│   │   └── animal_avatar_model.dart           # Data model for avatars
│   ├── screens/
│   │   └── avatar_customizer_screen.dart      # Main UI screen
│   ├── widgets/
│   │   └── avatar_display.dart                # Avatar display widget
│   └── utils/
│       ├── avatar_painter.dart                # Custom paint logic
│       └── avatar_utils.dart                  # Helper utilities
├── pubspec.yaml                               # Dependencies
├── analysis_options.yaml                      # Code quality rules
├── README.md                                  # Full documentation
├── QUICKSTART.md                              # This file
└── .gitignore                                 # Git ignore rules
```

## Features Overview

### 🎮 Game Mechanics
- **Select Animal**: Choose from 6 adorable animals
- **Adjust Size**: Scale your avatar from 50% to 150%
- **Hair Styles**: Pick from 5 unique hair styles
- **Eye Styles**: Choose from 4 different eye designs
- **Color Customization**: Personalize body, eyes, and hair colors

### 🐾 Supported Animals
1. **Cat** 🐱 - Playful feline
2. **Dog** 🐶 - Friendly canine
3. **Rabbit** 🐰 - Hopping bunny
4. **Panda** 🐼 - Gentle giant
5. **Fox** 🦊 - Clever fox
6. **Bear** 🐻 - Cozy bear

### 💇 Hair Styles
1. **Straight** - Clean and simple
2. **Wavy** - Smooth waves
3. **Curly** - Bouncy curls
4. **Spiky** - Edgy punk style
5. **Mohawk** - Bold statement

### 👀 Eye Styles
1. **Round** - Classic circular eyes
2. **Oval** - Elegant elongated eyes
3. **Almond** - Exotic shaped eyes
4. **Closed** - Happy smiling eyes

### 🎨 Available Colors
- Primary: Red, Orange, Yellow, Green, Blue, Purple
- Neutrals: Black, White, Grey, Brown
- Special: Pink, Peach

## Basic Usage

1. **Launch** the app
2. **Tap an animal emoji** to select your base animal
3. **Drag the size slider** to adjust the avatar size
4. **Choose a hair style** from the available options
5. **Pick an eye style** that suits your avatar
6. **Select colors** for body, eyes, and hair
7. **Tap "Save Avatar"** to save your creation
8. **Tap "Reset"** anytime to start over with default settings

## Troubleshooting

### Issue: "flutter: command not found"
**Solution:** Make sure Flutter is in your PATH. Add Flutter to PATH:
```bash
export PATH="$PATH:~/flutter/bin"
```

### Issue: "android/ is missing"
**Solution:** Run `flutter create .` in the project directory

### Issue: App crashes on startup
**Solution:** 
- Clean: `flutter clean`
- Get dependencies: `flutter pub get`
- Run: `flutter run`

### Issue: Emulator not found
**Solution:** 
```bash
flutter emulators --launch <emulator_name>
# Or create a new one
flutter emulators --create --name test_device
```

## Development Tips

### Hot Reload
While the app is running, press `r` to hot reload (fast code changes)
Press `R` to hot restart (full app restart)

### Debug Mode
The app runs in debug mode by default. For release:
```bash
flutter run --release
```

### Build APK (Android)
```bash
flutter build apk
```

### Build iOS App
```bash
flutter build ios
```

## Code Examples

### Accessing Avatar State
```dart
// In avatar_customizer_screen.dart
AnimalAvatar avatar = AnimalAvatar(
  animal: AnimalType.cat,
  size: 1.2,
  hairStyle: HairStyle.curly,
  eyeStyle: EyeStyle.almond,
);
```

### Updating Avatar
```dart
avatar = avatar.copyWith(
  size: 1.5,
  hairStyle: HairStyle.spiky,
);
```

### Using Utils
```dart
import 'utils/avatar_utils.dart';

String emoji = AvatarUtils.getAnimalEmoji(AnimalType.panda); // 🐼
String name = AvatarUtils.getHairStyleName(HairStyle.wavy);   // "Wavy"
String summary = avatar.getSummary(); // Full avatar description
```

## Next Steps & Ideas

- Add avatar collection/gallery
- Implement local storage (save/load avatars)
- Add pet names and personalities
- Create multiplayer mode
- Add accessories (hats, glasses, scarves)
- Animate avatar expressions
- Add sound effects
- Export avatar as image
- Share avatars with friends

## Support & Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)
- [Flutter Community](https://flutter.dev/community)

---

**Enjoy creating your unique animal avatars! 🐾✨**
