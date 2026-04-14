import 'package:counterapp/config/theme/app_theme.dart';
import 'package:counterapp/presentation/screem/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int selectedColor = 0; // 👈 aquí controlas el color

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JG',
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: selectedColor).theme(),
      home: HomeScreen(
        onColorChange: (index) {
          setState(() {
            selectedColor = index; // 👈 cambia el tema en tiempo real
          });
        },
      ),
    );
  }
}
