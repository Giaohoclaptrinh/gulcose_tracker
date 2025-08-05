import 'package:flutter/material.dart';
import 'package:glucose_tracker/pages/home_page.dart';

void main() {
  runApp(const GlucoseTrackerApp());
}

class GlucoseTrackerApp extends StatelessWidget {
  const GlucoseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Glucose Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF5A9BF6),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Helvetica',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5A9BF6),
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}