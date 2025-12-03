import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scoot_app/widgets/main_layout.dart';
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
      title: 'Scoot Landing',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFF2A800),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => HomePage(),
        '/about': (_) => AboutPage(),
        '/location': (_) => const MainLayout(child: LocationPage()),
        '/careers': (_) => const MainLayout(child: CareersPage()),
      },
      // home: const HomePage(),
    );
  }
}
