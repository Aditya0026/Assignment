import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme textTheme(double size) {
  return TextTheme(
    titleLarge: TextStyle(
      fontSize: size * 0.0350,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    titleMedium: TextStyle(
      fontSize: size * 0.0280,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    titleSmall: TextStyle(
      fontSize: size * 0.0240,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    bodyLarge: GoogleFonts.montserrat(
      fontWeight: FontWeight.w600,
      color: Colors.black,
      fontSize: size * 0.0230,
    ),
    bodyMedium: GoogleFonts.montserrat(
      fontWeight: FontWeight.w400,
      color: Colors.grey.shade700,
      fontSize: size * 0.0190,
    ),
  );
}
