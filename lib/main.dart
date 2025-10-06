import 'package:flutter/material.dart';

import 'models/subject.dart';
import 'pages/home.dart';
import 'pages/login.dart';
import 'pages/splash.dart';
import 'pages/subject_details_screen.dart';
import 'widgets/video_player_screen.dart';


void main() {
  runApp(const AcademyApp());
}

class AcademyApp extends StatelessWidget {
  const AcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Academy Learning Platform',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.black,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/subject': (context) {
          final subject = ModalRoute.of(context)!.settings.arguments as Subject;
          return SubjectDetailsScreen(subject: subject);
        },
        '/video': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map;
          return VideoPlayerScreen(
            video: args['video'],
            subject: args['subject'],
          );
        },
      },
    );
  }
}