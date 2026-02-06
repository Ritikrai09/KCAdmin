import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

/// Central app color palette. Primary theme color: golden (#f2d38d).
class AppColor {
  AppColor._();

  /// Primary theme color (golden).
  static Color get primary => HexColor('#f2d38d');

  /// Darker shade for contrast (e.g. text on light backgrounds, app bar).
  static Color get primaryDark => HexColor('#011754');

  /// Used for loading indicator, links, and secondary actions.
  static Color get accent => HexColor('#036eb7');

  /// Material primary swatch based on [primary].
  static MaterialColor get primarySwatch => MaterialColor(
        primary.toARGB32(),
        const {
          50: Color(0xFFfdf6e8),
          100: Color(0xFFfaedd1),
          200: Color(0xFFf5dba3),
          300: Color(0xFFf0c975),
          400: Color(0xFFebb747),
          500: Color(0xFFf2d38d),
          600: Color(0xFFc2a971),
          700: Color(0xFF927f55),
          800: Color(0xFF615439),
          900: Color(0xFF312a1c),
        },
      );
}
