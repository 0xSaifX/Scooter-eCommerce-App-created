import 'package:flutter/material.dart';
import '../widgets/main_layout.dart';

class CareersPage extends StatelessWidget {
  const CareersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Center(
        child: Text(
          "Careers Page Content",
          style: TextStyle(fontSize: 26, color: Colors.black),
        ),
      ),
    );
  }
}
