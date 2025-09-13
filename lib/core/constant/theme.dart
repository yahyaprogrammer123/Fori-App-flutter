import 'package:flutter/material.dart';

ThemeData arabicTheme = ThemeData(
  fontFamily: "Cairo",
  appBarTheme: AppBarTheme(
    centerTitle: true,
    //color: Colors.white,
  ),

  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 26,
    ), //displayLargeبديل عن headline
    displayMedium: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    bodyLarge: TextStyle(
      //bodyLargeبديل عن bodytext
      height: 2,
      fontWeight: FontWeight.bold,
      fontSize: 17,
    ),
    bodyMedium: TextStyle(
      //bodyLargeبديل عن bodytext
      height: 2,

      fontWeight: FontWeight.bold,
      fontSize: 14,
    ),
  ),
);
