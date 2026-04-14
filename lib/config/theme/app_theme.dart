import 'package:flutter/material.dart';

const Color _customcolor = Color(0xff49199f);
const List<Color> _colorThemes = [
  _customcolor, // 👈 ahora sí se usa
  Color.fromARGB(255, 91, 1, 105),
  Color.fromARGB(255, 9, 83, 143),
  Color.fromARGB(255, 13, 191, 105),
  Color.fromARGB(255, 212, 204, 132),
  Color.fromARGB(255, 255, 75, 135),
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0 && selectedColor < _colorThemes.length,
        'El color debe ser desde 0 hasta ${_colorThemes.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(
      brightness: Brightness.light,
      colorSchemeSeed: _colorThemes[selectedColor],
    );
  }
}
