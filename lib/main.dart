import 'package:flutter/material.dart';
import 'screens/avatar_customizer_screen.dart';

void main() {
  runApp(const AnimalAvatarApp());
}

class AnimalAvatarApp extends StatelessWidget {
  const AnimalAvatarApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Animal Avatar Creator',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          useMaterial3: true,
        ),
        home: const AvatarCustomizerScreen(),
        debugShowCheckedModeBanner: false,
      );
}
