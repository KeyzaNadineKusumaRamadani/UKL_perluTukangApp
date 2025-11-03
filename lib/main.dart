import 'package:flutter/material.dart';
import 'views/splashScreen.dart';
import 'views/homePage.dart';
import 'views/transaksiPage.dart';
import 'views/akunPage.dart';

void main() {
  runApp(const PerluTukangApp());
}

class PerluTukangApp extends StatelessWidget {
  const PerluTukangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perlu Tukang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Poppins',
      ),
      home: const SplashScreen(),
    );
  }
}
