import 'package:flutter/material.dart';
import '../models/animal_avatar_model.dart';
import '../widgets/avatar_display.dart';

class AvatarCustomizerScreen extends StatefulWidget {
  const AvatarCustomizerScreen({Key? key}) : super(key: key);

  @override
  State<AvatarCustomizerScreen> createState() => _AvatarCustomizerScreenState();
}

class _AvatarCustomizerScreenState extends State<AvatarCustomizerScreen> {
  late AnimalAvatar avatar;

  @override
  void initState() {
    super.initState();
    avatar = AnimalAvatar();
  }

  void updateAvatar(AnimalAvatar newAvatar) {
    setState(() {
      avatar = newAvatar;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Animal Avatar Creator'),
          backgroundColor: Colors.teal,
          centerTitle: true,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Avatar Display
                Center(
                  child: AvatarDisplay(avatar: avatar),
                ),
                const SizedBox(height: 30),

                // Animal Type Selection
                _buildSectionTitle('Select Animal'),
                _buildAnimalSelector(),
                const SizedBox(height: 20),

                // Size Slider
                _buildSectionTitle('Size'),
                _buildSizeSlider(),
                const SizedBox(height: 20),

                // Hair Style Selection
                _buildSectionTitle('Hair Style'),
                _buildHairStyleSelector(),
                const SizedBox(height: 20),

                // Eye Style Selection
                _buildSectionTitle('Eye Style'),
                _buildEyeStyleSelector(),
                const SizedBox(height: 20),

                // Color Customization
                _buildSectionTitle('Colors'),
                _buildColorCustomization(),
                const SizedBox(height: 30),

                // Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _resetAvatar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                      ),
                      child: const Text('Reset'),
                    ),
                    ElevatedButton(
                      onPressed: _saveAvatar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                      ),
                      child: const Text('Save Avatar'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      );

  Widget _buildSectionTitle(String title) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
      );

  Widget _buildAnimalSelector() => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: AnimalType.values.map((animal) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GestureDetector(
                onTap: () {
                  updateAvatar(avatar.copyWith(animal: animal));
                },
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: avatar.animal == animal
                        ? Colors.teal.shade200
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: avatar.animal == animal
                          ? Colors.teal
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      _getAnimalEmoji(animal),
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      );

  String _getAnimalEmoji(AnimalType animal) {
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

  Widget _buildSizeSlider() => Column(
        children: [
          Slider(
            value: avatar.size,
            min: 0.5,
            max: 1.5,
            divisions: 10,
            label: avatar.size.toStringAsFixed(1),
            onChanged: (value) {
              updateAvatar(avatar.copyWith(size: value));
            },
          ),
          Text(
            'Current Size: ${avatar.size.toStringAsFixed(1)}x',
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      );

  Widget _buildHairStyleSelector() => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: HairStyle.values.map((hair) {
          return ChoiceChip(
            label: Text(_getHairStyleName(hair)),
            selected: avatar.hairStyle == hair,
            onSelected: (selected) {
              updateAvatar(avatar.copyWith(hairStyle: hair));
            },
            selectedColor: Colors.teal,
            backgroundColor: Colors.grey.shade200,
            labelStyle: TextStyle(
              color: avatar.hairStyle == hair ? Colors.white : Colors.black,
            ),
          );
        }).toList(),
      );

  String _getHairStyleName(HairStyle style) {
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

  Widget _buildEyeStyleSelector() => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: EyeStyle.values.map((eye) {
          return ChoiceChip(
            label: Text(_getEyeStyleName(eye)),
            selected: avatar.eyeStyle == eye,
            onSelected: (selected) {
              updateAvatar(avatar.copyWith(eyeStyle: eye));
            },
            selectedColor: Colors.teal,
            backgroundColor: Colors.grey.shade200,
            labelStyle: TextStyle(
              color: avatar.eyeStyle == eye ? Colors.white : Colors.black,
            ),
          );
        }).toList(),
      );

  String _getEyeStyleName(EyeStyle style) {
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

  Widget _buildColorCustomization() => Column(
        children: [
          _buildColorOption('Body Color', avatar.bodyColor, (color) {
            updateAvatar(avatar.copyWith(bodyColor: color));
          }),
          const SizedBox(height: 12),
          _buildColorOption('Eye Color', avatar.eyeColor, (color) {
            updateAvatar(avatar.copyWith(eyeColor: color));
          }),
          const SizedBox(height: 12),
          _buildColorOption('Hair Color', avatar.hairColor, (color) {
            updateAvatar(avatar.copyWith(hairColor: color));
          }),
        ],
      );

  Widget _buildColorOption(
      String label, Color currentColor, Function(Color) onColorChanged) {
    final colorOptions = <Color>[
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue,
      Colors.purple,
      Colors.pink,
      Colors.brown,
      Colors.grey,
      Colors.black,
      Colors.white,
      const Color(0xFFFF9D5C),
    ];

    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: colorOptions
                .map((color) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: GestureDetector(
                        onTap: () {
                          onColorChanged(color);
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: color,
                            border: Border.all(
                              color: currentColor == color
                                  ? Colors.black
                                  : Colors.grey,
                              width: currentColor == color ? 3 : 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  void _resetAvatar() {
    updateAvatar(AnimalAvatar());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Avatar reset to default'),
        duration: Duration(milliseconds: 1500),
      ),
    );
  }

  void _saveAvatar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Avatar saved! ${_getAnimalEmoji(avatar.animal)}'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }
}
