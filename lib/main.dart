import 'package:flutter/material.dart';
import 'package:test/core/constant/theme.dart';
import 'package:test/screen_splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // title: 'فوري',
      theme: arabicTheme,
      home: const ScreenSplash(),
      debugShowCheckedModeBanner: false,
    );
  }
}
