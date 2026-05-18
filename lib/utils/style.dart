import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Textdecoration {
  static Text main({
    String text = 'Welcome\n      to',
    fonttype = GoogleFonts.rhodiumLibre,
    double size = 42.0,
    Color color = Colors.white,
  }) {
    return Text(
      text,
      style: fonttype(
        fontSize: size,
        color: color,
      ),
    );
  }
}
