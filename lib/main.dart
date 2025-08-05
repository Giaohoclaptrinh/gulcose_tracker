import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:glucose_tracker/pages/home_page.dart';
import 'package:glucose_tracker/pages/login_page.dart';
import 'package:glucose_tracker/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      routes: {'/login': (context) => const LoginPage(),
        '/home': (context) => const GlucoseHomePage(),
      },
      home: StreamBuilder<User?>(
        stream: AuthServices.userChanges,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.hasData) {
            return const GlucoseHomePage();
          } else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}
