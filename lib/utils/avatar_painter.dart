import 'dart:math';

import 'package:flutter/material.dart';

import '../models/animal_avatar_model.dart';

class AvatarPainter extends CustomPainter {
  AvatarPainter(this.avatar);
  final AnimalAvatar avatar;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final scale = avatar.size;

    // Draw different animals based on selection
    switch (avatar.animal) {
      case AnimalType.cat:
        _drawCat(canvas, centerX, centerY, scale);
        break;
      case AnimalType.dog:
        _drawDog(canvas, centerX, centerY, scale);
        break;
      case AnimalType.rabbit:
        _drawRabbit(canvas, centerX, centerY, scale);
        break;
      case AnimalType.panda:
        _drawPanda(canvas, centerX, centerY, scale);
        break;
      case AnimalType.fox:
        _drawFox(canvas, centerX, centerY, scale);
        break;
      case AnimalType.bear:
        _drawBear(canvas, centerX, centerY, scale);
        break;
    }
  }

  void _drawCat(Canvas canvas, double centerX, double centerY, double scale) {
    final paint = Paint()..color = avatar.bodyColor;
    final eyePaint = Paint()..color = avatar.eyeColor;
    final hairPaint = Paint()..color = avatar.hairColor;

    // Body
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 35 * scale,
          centerY + 35 * scale,
          centerX + 35 * scale,
          centerY + 90 * scale,
          Radius.circular(20 * scale)),
      paint,
    );

    // Left arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 50 * scale,
          centerY + 50 * scale,
          centerX - 35 * scale,
          centerY + 85 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 35 * scale,
          centerY + 50 * scale,
          centerX + 50 * scale,
          centerY + 85 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Left leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 25 * scale,
          centerY + 90 * scale,
          centerX - 12 * scale,
          centerY + 130 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 12 * scale,
          centerY + 90 * scale,
          centerX + 25 * scale,
          centerY + 130 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Head
    canvas.drawCircle(Offset(centerX, centerY), 50 * scale, paint);

    // Ears
    final earPaint = Paint()..color = avatar.bodyColor;
    canvas.drawCircle(Offset(centerX - 40 * scale, centerY - 50 * scale),
        20 * scale, earPaint);
    canvas.drawCircle(Offset(centerX + 40 * scale, centerY - 50 * scale),
        20 * scale, earPaint);

    // Inner ears
    final innerEarPaint = Paint()..color = Colors.pink;
    canvas.drawCircle(Offset(centerX - 40 * scale, centerY - 50 * scale),
        10 * scale, innerEarPaint);
    canvas.drawCircle(Offset(centerX + 40 * scale, centerY - 50 * scale),
        10 * scale, innerEarPaint);

    // Draw hair based on style
    _drawHair(canvas, centerX, centerY, scale, hairPaint);

    // Eyes
    _drawEyes(canvas, centerX, centerY - 15 * scale, scale, eyePaint);

    // Nose
    final nosePaint = Paint()..color = Colors.pink;
    canvas.drawCircle(
        Offset(centerX, centerY + 10 * scale), 8 * scale, nosePaint);

    // Mouth
    final mouthPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;
    final mouth = Path();
    mouth.moveTo(centerX, centerY + 10 * scale);
    mouth.quadraticBezierTo(centerX - 15 * scale, centerY + 25 * scale,
        centerX - 20 * scale, centerY + 20 * scale);
    mouth.moveTo(centerX, centerY + 10 * scale);
    mouth.quadraticBezierTo(centerX + 15 * scale, centerY + 25 * scale,
        centerX + 20 * scale, centerY + 20 * scale);
    canvas.drawPath(mouth, mouthPaint);
  }

  void _drawDog(Canvas canvas, double centerX, double centerY, double scale) {
    final paint = Paint()..color = avatar.bodyColor;
    final eyePaint = Paint()..color = avatar.eyeColor;
    final hairPaint = Paint()..color = avatar.hairColor;

    // Body
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 40 * scale,
          centerY + 40 * scale,
          centerX + 40 * scale,
          centerY + 95 * scale,
          Radius.circular(20 * scale)),
      paint,
    );

    // Left arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 55 * scale,
          centerY + 55 * scale,
          centerX - 40 * scale,
          centerY + 90 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 40 * scale,
          centerY + 55 * scale,
          centerX + 55 * scale,
          centerY + 90 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Left leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 28 * scale,
          centerY + 95 * scale,
          centerX - 14 * scale,
          centerY + 135 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 14 * scale,
          centerY + 95 * scale,
          centerX + 28 * scale,
          centerY + 135 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Head
    canvas.drawCircle(Offset(centerX, centerY), 50 * scale, paint);

    // Ears (longer for dog)
    final earPaint = Paint()..color = avatar.bodyColor;
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 45 * scale,
          centerY - 60 * scale,
          centerX - 30 * scale,
          centerY - 10 * scale,
          Radius.circular(10 * scale)),
      earPaint,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 30 * scale,
          centerY - 60 * scale,
          centerX + 45 * scale,
          centerY - 10 * scale,
          Radius.circular(10 * scale)),
      earPaint,
    );

    // Draw hair
    _drawHair(canvas, centerX, centerY, scale, hairPaint);

    // Eyes
    _drawEyes(canvas, centerX, centerY - 15 * scale, scale, eyePaint);

    // Snout
    final snoutPaint = Paint()..color = Colors.brown.shade200;
    canvas.drawCircle(
        Offset(centerX, centerY + 20 * scale), 20 * scale, snoutPaint);

    // Nose
    final nosePaint = Paint()..color = Colors.black;
    canvas.drawCircle(
        Offset(centerX, centerY + 25 * scale), 8 * scale, nosePaint);

    // Tongue
    final tonguePaint = Paint()..color = Colors.pink;
    canvas.drawCircle(
        Offset(centerX, centerY + 38 * scale), 6 * scale, tonguePaint);
  }

  void _drawRabbit(
      Canvas canvas, double centerX, double centerY, double scale) {
    final paint = Paint()..color = avatar.bodyColor;
    final eyePaint = Paint()..color = avatar.eyeColor;
    final hairPaint = Paint()..color = avatar.hairColor;

    // Body
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 35 * scale,
          centerY + 35 * scale,
          centerX + 35 * scale,
          centerY + 90 * scale,
          Radius.circular(18 * scale)),
      paint,
    );

    // Left arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 50 * scale,
          centerY + 50 * scale,
          centerX - 35 * scale,
          centerY + 85 * scale,
          Radius.circular(7 * scale)),
      paint,
    );

    // Right arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 35 * scale,
          centerY + 50 * scale,
          centerX + 50 * scale,
          centerY + 85 * scale,
          Radius.circular(7 * scale)),
      paint,
    );

    // Left leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 25 * scale,
          centerY + 90 * scale,
          centerX - 10 * scale,
          centerY + 130 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 10 * scale,
          centerY + 90 * scale,
          centerX + 25 * scale,
          centerY + 130 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Head
    canvas.drawCircle(Offset(centerX, centerY), 50 * scale, paint);

    // Long ears
    final earPaint = Paint()..color = avatar.bodyColor;
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 35 * scale,
          centerY - 100 * scale,
          centerX - 15 * scale,
          centerY - 10 * scale,
          Radius.circular(15 * scale)),
      earPaint,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 15 * scale,
          centerY - 100 * scale,
          centerX + 35 * scale,
          centerY - 10 * scale,
          Radius.circular(15 * scale)),
      earPaint,
    );

    // Inner ears
    final innerEarPaint = Paint()..color = Colors.pink;
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 32 * scale,
          centerY - 90 * scale,
          centerX - 18 * scale,
          centerY - 15 * scale,
          Radius.circular(7 * scale)),
      innerEarPaint,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 18 * scale,
          centerY - 90 * scale,
          centerX + 32 * scale,
          centerY - 15 * scale,
          Radius.circular(7 * scale)),
      innerEarPaint,
    );

    // Draw hair
    _drawHair(canvas, centerX, centerY, scale, hairPaint);

    // Eyes
    _drawEyes(canvas, centerX, centerY - 15 * scale, scale, eyePaint);

    // Nose
    final nosePaint = Paint()..color = Colors.pink;
    canvas.drawCircle(
        Offset(centerX, centerY + 10 * scale), 8 * scale, nosePaint);
  }

  void _drawPanda(Canvas canvas, double centerX, double centerY, double scale) {
    final bodyPaint = Paint()..color = Colors.white;
    final blackPaint = Paint()..color = Colors.black;

    // Body (white)
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 38 * scale,
          centerY + 38 * scale,
          centerX + 38 * scale,
          centerY + 95 * scale,
          Radius.circular(20 * scale)),
      bodyPaint,
    );

    // Left arm (black)
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 55 * scale,
          centerY + 55 * scale,
          centerX - 38 * scale,
          centerY + 90 * scale,
          Radius.circular(9 * scale)),
      blackPaint,
    );

    // Right arm (black)
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 38 * scale,
          centerY + 55 * scale,
          centerX + 55 * scale,
          centerY + 90 * scale,
          Radius.circular(9 * scale)),
      blackPaint,
    );

    // Left leg (black)
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 28 * scale,
          centerY + 95 * scale,
          centerX - 12 * scale,
          centerY + 135 * scale,
          Radius.circular(9 * scale)),
      blackPaint,
    );

    // Right leg (black)
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 12 * scale,
          centerY + 95 * scale,
          centerX + 28 * scale,
          centerY + 135 * scale,
          Radius.circular(9 * scale)),
      blackPaint,
    );

    // Head (white)
    canvas.drawCircle(Offset(centerX, centerY), 50 * scale, bodyPaint);

    // Ears
    canvas.drawCircle(Offset(centerX - 40 * scale, centerY - 50 * scale),
        20 * scale, blackPaint);
    canvas.drawCircle(Offset(centerX + 40 * scale, centerY - 50 * scale),
        20 * scale, blackPaint);

    // Eye patches
    canvas.drawCircle(Offset(centerX - 25 * scale, centerY - 15 * scale),
        18 * scale, blackPaint);
    canvas.drawCircle(Offset(centerX + 25 * scale, centerY - 15 * scale),
        18 * scale, blackPaint);

    // Eyes (white)
    canvas.drawCircle(Offset(centerX - 25 * scale, centerY - 15 * scale),
        10 * scale, bodyPaint);
    canvas.drawCircle(Offset(centerX + 25 * scale, centerY - 15 * scale),
        10 * scale, bodyPaint);

    // Pupils
    canvas.drawCircle(Offset(centerX - 25 * scale, centerY - 15 * scale),
        6 * scale, blackPaint);
    canvas.drawCircle(Offset(centerX + 25 * scale, centerY - 15 * scale),
        6 * scale, blackPaint);

    // Nose
    canvas.drawCircle(
        Offset(centerX, centerY + 10 * scale), 8 * scale, blackPaint);

    // Mouth
    final mouthPaint = Paint()..color = Colors.black;
    final mouth = Path();
    mouth.moveTo(centerX, centerY + 10 * scale);
    mouth.quadraticBezierTo(centerX - 15 * scale, centerY + 25 * scale,
        centerX - 20 * scale, centerY + 20 * scale);
    mouth.moveTo(centerX, centerY + 10 * scale);
    mouth.quadraticBezierTo(centerX + 15 * scale, centerY + 25 * scale,
        centerX + 20 * scale, centerY + 20 * scale);
    canvas.drawPath(mouth, mouthPaint);
  }

  void _drawFox(Canvas canvas, double centerX, double centerY, double scale) {
    final paint = Paint()..color = Colors.orange;
    final eyePaint = Paint()..color = avatar.eyeColor;
    final hairPaint = Paint()..color = avatar.hairColor;
    final whitePaint = Paint()..color = Colors.white;

    // Body
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 37 * scale,
          centerY + 37 * scale,
          centerX + 37 * scale,
          centerY + 93 * scale,
          Radius.circular(19 * scale)),
      paint,
    );

    // Left arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 52 * scale,
          centerY + 52 * scale,
          centerX - 37 * scale,
          centerY + 88 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 37 * scale,
          centerY + 52 * scale,
          centerX + 52 * scale,
          centerY + 88 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Left leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 26 * scale,
          centerY + 93 * scale,
          centerX - 11 * scale,
          centerY + 133 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Right leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 11 * scale,
          centerY + 93 * scale,
          centerX + 26 * scale,
          centerY + 133 * scale,
          Radius.circular(8 * scale)),
      paint,
    );

    // Head
    canvas.drawCircle(Offset(centerX, centerY), 50 * scale, paint);

    // Pointed ears
    final path = Path();
    path.moveTo(centerX - 45 * scale, centerY - 55 * scale);
    path.lineTo(centerX - 30 * scale, centerY - 75 * scale);
    path.lineTo(centerX - 30 * scale, centerY - 35 * scale);
    path.close();
    canvas.drawPath(path, paint);

    path.moveTo(centerX + 45 * scale, centerY - 55 * scale);
    path.lineTo(centerX + 30 * scale, centerY - 75 * scale);
    path.lineTo(centerX + 30 * scale, centerY - 35 * scale);
    path.close();
    canvas.drawPath(path, paint);

    // Inner ears (white)
    final innerPath = Path();
    innerPath.moveTo(centerX - 42 * scale, centerY - 50 * scale);
    innerPath.lineTo(centerX - 33 * scale, centerY - 65 * scale);
    innerPath.lineTo(centerX - 32 * scale, centerY - 40 * scale);
    innerPath.close();
    canvas.drawPath(innerPath, whitePaint);

    innerPath.moveTo(centerX + 42 * scale, centerY - 50 * scale);
    innerPath.lineTo(centerX + 33 * scale, centerY - 65 * scale);
    innerPath.lineTo(centerX + 32 * scale, centerY - 40 * scale);
    innerPath.close();
    canvas.drawPath(innerPath, whitePaint);

    // Draw hair
    _drawHair(canvas, centerX, centerY, scale, hairPaint);

    // Eyes
    _drawEyes(canvas, centerX, centerY - 15 * scale, scale, eyePaint);

    // Snout (white)
    canvas.drawCircle(
        Offset(centerX, centerY + 15 * scale), 22 * scale, whitePaint);

    // Nose
    final nosePaint = Paint()..color = Colors.black;
    canvas.drawCircle(
        Offset(centerX, centerY + 20 * scale), 8 * scale, nosePaint);
  }

  void _drawBear(Canvas canvas, double centerX, double centerY, double scale) {
    final paint = Paint()..color = avatar.bodyColor;
    final eyePaint = Paint()..color = avatar.eyeColor;
    final hairPaint = Paint()..color = avatar.hairColor;

    // Body
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 42 * scale,
          centerY + 40 * scale,
          centerX + 42 * scale,
          centerY + 100 * scale,
          Radius.circular(22 * scale)),
      paint,
    );

    // Left arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 58 * scale,
          centerY + 58 * scale,
          centerX - 42 * scale,
          centerY + 93 * scale,
          Radius.circular(10 * scale)),
      paint,
    );

    // Right arm
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 42 * scale,
          centerY + 58 * scale,
          centerX + 58 * scale,
          centerY + 93 * scale,
          Radius.circular(10 * scale)),
      paint,
    );

    // Left leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX - 30 * scale,
          centerY + 100 * scale,
          centerX - 14 * scale,
          centerY + 140 * scale,
          Radius.circular(10 * scale)),
      paint,
    );

    // Right leg
    canvas.drawRRect(
      RRect.fromLTRBR(
          centerX + 14 * scale,
          centerY + 100 * scale,
          centerX + 30 * scale,
          centerY + 140 * scale,
          Radius.circular(10 * scale)),
      paint,
    );

    // Head
    canvas.drawCircle(Offset(centerX, centerY), 55 * scale, paint);

    // Ears (round and fluffy)
    canvas.drawCircle(
        Offset(centerX - 50 * scale, centerY - 50 * scale), 25 * scale, paint);
    canvas.drawCircle(
        Offset(centerX + 50 * scale, centerY - 50 * scale), 25 * scale, paint);

    // Draw hair
    _drawHair(canvas, centerX, centerY, scale, hairPaint);

    // Eyes
    _drawEyes(canvas, centerX, centerY - 20 * scale, scale, eyePaint);

    // Snout (lighter color)
    final snoutPaint = Paint()..color = Colors.brown.shade200;
    canvas.drawCircle(
        Offset(centerX, centerY + 15 * scale), 25 * scale, snoutPaint);

    // Nose
    final nosePaint = Paint()..color = Colors.black;
    canvas.drawCircle(
        Offset(centerX, centerY + 20 * scale), 8 * scale, nosePaint);

    // Mouth
    final mouthPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;
    final mouth = Path();
    mouth.moveTo(centerX, centerY + 20 * scale);
    mouth.lineTo(centerX, centerY + 35 * scale);
    mouth.moveTo(centerX - 10 * scale, centerY + 30 * scale);
    mouth.lineTo(centerX - 20 * scale, centerY + 25 * scale);
    mouth.moveTo(centerX + 10 * scale, centerY + 30 * scale);
    mouth.lineTo(centerX + 20 * scale, centerY + 25 * scale);
    canvas.drawPath(mouth, mouthPaint);
  }

  void _drawHair(Canvas canvas, double centerX, double centerY, double scale,
      Paint hairPaint) {
    switch (avatar.hairStyle) {
      case HairStyle.straight:
        // Simple hair on top
        canvas.drawRRect(
          RRect.fromLTRBR(
              centerX - 50 * scale,
              centerY - 52 * scale,
              centerX + 50 * scale,
              centerY - 45 * scale,
              Radius.circular(5 * scale)),
          hairPaint,
        );
        break;
      case HairStyle.wavy:
        // Wavy pattern
        for (var i = 0; i < 5; i++) {
          final x = centerX - 50 * scale + (i * 20 * scale);
          canvas.drawCircle(
              Offset(x, centerY - 50 * scale), 8 * scale, hairPaint);
        }
        break;
      case HairStyle.curly:
        // Curly pattern around head
        for (var i = 0; i < 8; i++) {
          final angle = (i * 45) * pi / 180;
          final x = centerX + 55 * scale * cos(angle);
          final y = centerY + 55 * scale * sin(angle) - 20 * scale;
          canvas.drawCircle(Offset(x, y), 12 * scale, hairPaint);
        }
        break;
      case HairStyle.spiky:
        // Spiky hair (triangles)
        for (var i = 0; i < 6; i++) {
          final x = centerX - 40 * scale + (i * 16 * scale);
          final path = Path();
          path.moveTo(x, centerY - 50 * scale);
          path.lineTo(x - 8 * scale, centerY - 65 * scale);
          path.lineTo(x + 8 * scale, centerY - 50 * scale);
          path.close();
          canvas.drawPath(path, hairPaint);
        }
        break;
      case HairStyle.mohawk:
        // Mohawk in the middle
        for (var i = 0; i < 4; i++) {
          final x = centerX - 20 * scale + (i * 13 * scale);
          final path = Path();
          path.moveTo(x, centerY - 50 * scale);
          path.lineTo(x - 8 * scale, centerY - 80 * scale);
          path.lineTo(x + 8 * scale, centerY - 80 * scale);
          path.close();
          canvas.drawPath(path, hairPaint);
        }
        break;
    }
  }

  void _drawEyes(Canvas canvas, double centerX, double centerY, double scale,
      Paint eyePaint) {
    const eyeSpacing = 25.0;

    switch (avatar.eyeStyle) {
      case EyeStyle.round:
        // Round eyes
        canvas.drawCircle(
            Offset(centerX - eyeSpacing * scale, centerY), 8 * scale, eyePaint);
        canvas.drawCircle(
            Offset(centerX + eyeSpacing * scale, centerY), 8 * scale, eyePaint);
        // Pupils
        final pupilPaint = Paint()..color = Colors.black;
        canvas.drawCircle(Offset(centerX - eyeSpacing * scale, centerY),
            4 * scale, pupilPaint);
        canvas.drawCircle(Offset(centerX + eyeSpacing * scale, centerY),
            4 * scale, pupilPaint);
        break;
      case EyeStyle.oval:
        // Oval eyes
        canvas.drawOval(
          Rect.fromCenter(
              center: Offset(centerX - eyeSpacing * scale, centerY),
              width: 12 * scale,
              height: 6 * scale),
          eyePaint,
        );
        canvas.drawOval(
          Rect.fromCenter(
              center: Offset(centerX + eyeSpacing * scale, centerY),
              width: 12 * scale,
              height: 6 * scale),
          eyePaint,
        );
        break;
      case EyeStyle.almond:
        // Almond eyes (rotated ovals)
        final path = Path();
        path.moveTo(centerX - eyeSpacing * scale - 8 * scale, centerY);
        path.quadraticBezierTo(
            centerX - eyeSpacing * scale,
            centerY - 6 * scale,
            centerX - eyeSpacing * scale + 8 * scale,
            centerY);
        path.quadraticBezierTo(
            centerX - eyeSpacing * scale,
            centerY + 4 * scale,
            centerX - eyeSpacing * scale - 8 * scale,
            centerY);
        path.close();
        canvas.drawPath(path, eyePaint);

        path.moveTo(centerX + eyeSpacing * scale - 8 * scale, centerY);
        path.quadraticBezierTo(
            centerX + eyeSpacing * scale,
            centerY - 6 * scale,
            centerX + eyeSpacing * scale + 8 * scale,
            centerY);
        path.quadraticBezierTo(
            centerX + eyeSpacing * scale,
            centerY + 4 * scale,
            centerX + eyeSpacing * scale - 8 * scale,
            centerY);
        path.close();
        canvas.drawPath(path, eyePaint);
        break;
      case EyeStyle.closed:
        // Closed/happy eyes
        final paint = Paint()
          ..color = avatar.eyeColor
          ..strokeWidth = 2;
        canvas.drawArc(
          Rect.fromCenter(
              center: Offset(centerX - eyeSpacing * scale, centerY),
              width: 12 * scale,
              height: 8 * scale),
          3.14159,
          3.14159,
          false,
          paint,
        );
        canvas.drawArc(
          Rect.fromCenter(
              center: Offset(centerX + eyeSpacing * scale, centerY),
              width: 12 * scale,
              height: 8 * scale),
          3.14159,
          3.14159,
          false,
          paint,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(AvatarPainter oldDelegate) => oldDelegate.avatar != avatar;
}
