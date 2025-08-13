import 'package:flutter/material.dart';

ElevatedButtonThemeData elevatedButtonTheme(double size) {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      minimumSize: Size(double.infinity, size * 0.067),
      backgroundColor: Colors.grey.shade300,
    ),
  );
}
