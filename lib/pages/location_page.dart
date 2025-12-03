import 'package:flutter/material.dart';
import '../widgets/main_layout.dart';

class LocationPage extends StatelessWidget {
  const LocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Center(
        child: Text(
          "Location Page Content",
          style: TextStyle(fontSize: 26, color: Colors.black),
        ),
      ),
    );
  }
}
