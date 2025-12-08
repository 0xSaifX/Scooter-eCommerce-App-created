import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'pages/home_page.dart';
import 'pages/about_page.dart';
import 'pages/location_page.dart';
import 'pages/career_page.dart';

void main() {
  runApp(const ScootApp());
}

class ScootApp extends StatelessWidget {
  const ScootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scooter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFF2A800),
        // textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => HomePage(),
        '/about': (_) => AboutPage(),
        '/location': (_) => LocationPage(),
        '/careers': (_) => CareersPage(),
      },
      // home: const HomePage(),
    );
  }
}
