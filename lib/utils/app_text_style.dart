import 'package:flutter/material.dart';

class AppTextStyle {
  static TextStyle bold({
    required double fontSize,
    Color color = Colors.white,
  }) {
    return TextStyle(
      fontFamily: 'gotham_bold',
      fontWeight: FontWeight.w600,
      fontSize: fontSize,
      color: color,
    );
  }

  static TextStyle medium({required double fontSize}) {
    return TextStyle(
      fontFamily: 'gotham_medium',
      fontWeight: FontWeight.w400,
      fontSize: fontSize,
      color: Colors.black,
    );
  }

  static TextStyle book({
    required double fontSize,
    Color color = Colors.white,
  }) {
    return TextStyle(
      fontFamily: 'gotham_book',
      fontSize: fontSize,
      color: color,
    );
  }
}
