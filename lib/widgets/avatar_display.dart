import 'package:flutter/material.dart';
import '../models/animal_avatar_model.dart';
import '../utils/avatar_painter.dart';

class AvatarDisplay extends StatelessWidget {
  const AvatarDisplay({
    Key? key,
    required this.avatar,
  }) : super(key: key);
  final AnimalAvatar avatar;

  @override
  Widget build(BuildContext context) => Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: Colors.lightBlue.shade100,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: CustomPaint(
          painter: AvatarPainter(avatar),
        ),
      );
}
