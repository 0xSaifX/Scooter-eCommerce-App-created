import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

class ScootWorldMap extends StatelessWidget {
  const ScootWorldMap({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Center(
      child: SizedBox(
        width: w * 0.85,
        height: 450,
        child: Stack(
          children: [
            // WORLD MAP IMAGE
            Positioned.fill(
              child: Image.asset(
                "assets/images/world.jpg",
                fit: BoxFit.contain,
              ),
            ),

            // NEW YORK
            Positioned(left: w * 0.22, top: 170, child: cityDot("New York")),

            // LONDON
            Positioned(left: w * 0.42, top: 120, child: cityDot("London")),

            // YOKOHAMA
            Positioned(left: w * 0.68, top: 165, child: cityDot("Yokohama")),

            // JAKARTA
            Positioned(left: w * 0.62, top: 240, child: cityDot("Jakarta")),
          ],
        ),
      ),
    );
  }

  Widget cityDot(String name) {
    return Column(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: const BoxDecoration(
            color: Color(0xFFF2A800),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
