# Animal Avatar Creator

A fun and interactive Flutter app where players can create and customize their own unique animal avatars!

## Features

### 🐾 Animal Selection
Choose from 6 different animals:
- Cat 🐱
- Dog 🐶
- Rabbit 🐰
- Panda 🐼
- Fox 🦊
- Bear 🐻

### 📏 Size Customization
Adjust your avatar's size from 0.5x to 1.5x using the interactive slider.

### 💇 Hair Style Options
Mix and match 5 different hairstyles:
- Straight - Clean and simple
- Wavy - Smooth waves
- Curly - Bouncy curls
- Spiky - Edgy and bold
- Mohawk - Punk rock style

### 👀 Eye Styles
Choose from 4 unique eye styles:
- Round - Classic circular eyes
- Oval - Elongated eyes
- Almond - Exotic shaped eyes
- Closed - Happy smiling eyes

### 🎨 Color Customization
Customize three main color aspects:
1. **Body Color** - Change your animal's main color
2. **Eye Color** - Personalize the eye appearance
3. **Hair Color** - Style your avatar's hair color

Choose from a palette of 12 colors including:
- Primary colors (Red, Orange, Yellow, Green, Blue, Purple)
- Neutrals (Black, White, Grey, Brown)
- Special colors (Pink, Peach)

### 💾 Save & Reset
- **Save Avatar** - Store your custom avatar
- **Reset** - Return to default settings and start over

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (comes with Flutter)
- Any IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. Clone or download the project:
```bash
cd lexigame
```

2. Get dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

For web:
```bash
flutter run -d chrome
```

For Android:
```bash
flutter run -d android
```

For iOS:
```bash
flutter run -d ios
```

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── screens/
│   └── avatar_customizer_screen.dart  # Main customization UI
├── widgets/
│   └── avatar_display.dart            # Avatar display widget
├── models/
│   └── animal_avatar.dart             # Data model for avatar
└── utils/
    └── avatar_painter.dart            # Custom painting logic

pubspec.yaml                            # Project dependencies
analysis_options.yaml                   # Code analysis configuration
README.md                               # This file
```

## How to Use

1. **Select an Animal**: Tap on any of the animal emojis to choose your base animal
2. **Adjust Size**: Use the slider to make your avatar bigger or smaller
3. **Pick Hair Style**: Choose one of the 5 hair styles by tapping the options
4. **Select Eye Style**: Pick your favorite eye style from the 4 options
5. **Customize Colors**: Select colors for body, eyes, and hair by tapping color squares
6. **Save Your Avatar**: Tap "Save Avatar" to keep your creation
7. **Start Fresh**: Use "Reset" to return to default settings

## Technical Details

### Architecture
- **State Management**: StatefulWidget for managing avatar state
- **Custom Painting**: CustomPaint widget with AvatarPainter for rendering avatars
- **Data Model**: AnimalAvatar class with immutable design using copyWith pattern

### Technologies Used
- Flutter 3.0+
- Dart 3.0+
- Material 3 Design

## Customization Guide

To add new features or customize the app:

### Adding a New Animal
1. Add to `AnimalType` enum in `animal_avatar.dart`
2. Implement `_draw[Animal]()` method in `avatar_painter.dart`
3. Add emoji to `_getAnimalEmoji()` in `avatar_customizer_screen.dart`

### Adding Hair Styles
1. Add to `HairStyle` enum in `animal_avatar.dart`
2. Add case in `_drawHair()` method in `avatar_painter.dart`

### Adding Eye Styles
1. Add to `EyeStyle` enum in `animal_avatar.dart`
2. Add case in `_drawEyes()` method in `avatar_painter.dart`

## Future Enhancements

- Add more animals and customization options
- Implement avatar gallery/collection
- Add animation and effects
- Save avatars to local storage or cloud
- Share avatars with friends
- Add accessories (hats, glasses, etc.)
- Create a multiplayer mode with avatar creation contests
- Add sound effects and background music

## Troubleshooting

### App won't run
- Ensure Flutter is properly installed: `flutter doctor`
- Run `flutter pub get` to fetch dependencies
- Check that you're in the correct project directory

### Avatar doesn't display
- Verify CustomPaint widget is properly configured
- Check canvas size in AvatarDisplay widget
- Ensure AvatarPainter.paint() method is being called

### Colors not updating
- Check that setState() is being called in updateAvatar()
- Verify shouldRepaint() returns true when avatar changes

## License

This project is open source and available for personal and educational use.

## Support

For issues or questions, please check the Flutter documentation:
- [Flutter Docs](https://flutter.dev/docs)
- [Dart Docs](https://dart.dev/guides)

---

**Have fun creating your unique animal avatar! 🎨🐾**
