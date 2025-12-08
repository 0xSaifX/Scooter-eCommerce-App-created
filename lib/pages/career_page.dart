import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:google_fonts/google_fonts.dart';

import 'responsive_scaffold.dart';

class CareersPage extends StatelessWidget {
  const CareersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Careers',
      body: Column(
        children: [
          // HERO SECTION
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final isMobile = w < 600;

              return Stack(
                children: [
                  Container(
                    width: w,
                    height: isMobile ? 180 : 250,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/heroAbout.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: isMobile ? 60 : 90,
                    left: isMobile ? 16 : 30,
                    child: Text(
                      "Careers",
                      style: TextStyle(
                        fontSize: isMobile ? 28 : 42,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  Positioned(
                    top: isMobile ? 70 : 80,
                    right: isMobile ? 16 : 30,
                    child: Row(
                      children: [
                        _dot(false),
                        const SizedBox(width: 8),
                        _dot(false),
                        const SizedBox(width: 8),
                        _dot(true),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 40),

          // JOIN OUR MISSION
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final isMobile = w < 800;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.center,
                  children: [
                    SizedBox(
                      width: isMobile ? w * 0.95 : w * 0.4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Care to join our\nmission?",
                            style: TextStyle(
                              fontSize: isMobile ? 24 : 34,
                              fontWeight: FontWeight.w800,
                              decoration: TextDecoration.none,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "We're always looking for ambitious individuals to help us on our journey. "
                            "If you're passionate about our mission to provide clean, accessible "
                            "transport to improve urban living we want to hear from you!",
                            style: TextStyle(
                              fontSize: isMobile ? 12 : 14,
                              color: Colors.black54,
                              decoration: TextDecoration.none,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 26),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFFF2A800)),
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 28,
                              ),
                            ),
                            child: Text(
                              "Say Hello",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFFF2A800),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Right image + arrow
                    SizedBox(
                      width: isMobile ? w * 0.8 : w * 0.45,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipOval(
                            child: Image.asset(
                              "assets/images/about1.jpg",
                              width: isMobile ? 200 : 330,
                              height: isMobile ? 200 : 330,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            left: isMobile ? 40 : 60,
                            top: isMobile ? 80 : 140,
                            child: CustomPaint(
                              painter: YellowArrowPainter(),
                              size: Size(
                                isMobile ? 120 : 180,
                                isMobile ? 40 : 60,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 60),

          // WHY JOIN US
          Text(
            "Why join us?",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              decoration: TextDecoration.none,
            ),
          ),

          const SizedBox(height: 40),

          // VALUES
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final _ = w < 800;

              return Wrap(
                spacing: 20,
                runSpacing: 30,
                alignment: WrapAlignment.center,
                children: [
                  valueItem(
                    "01",
                    "Our tech",
                    "We're using cutting edge technology to drive accessible urban transportation forward. Our fully electric scooters are a joy to ride.",
                  ),
                  valueItem(
                    "02",
                    "Our integrity",
                    "We are fully committed to deliver a safe, sustainable experience in every city we serve.",
                  ),
                  valueItem(
                    "03",
                    "Our community",
                    "We support every community we serve. All workers are paid a living wage based on location.",
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 60),

          // JOB LISTINGS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                jobCard("General Manager", "Jakarta, Indonesia"),
                jobCard("UI/UX Designer", "Yokohama, Japan"),
                jobCard("Blog Content Copywriter", "New York, USA"),
                jobCard("Graphic Designer", "New York, USA"),
                jobCard("Fleet Supervisor", "Jakarta, Indonesia"),
                jobCard("UX Analyst", "London, UK"),
              ],
            ),
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }

  // ---------------- VALUE ITEM ----------------
  Widget valueItem(String num, String title, String desc) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipOval(
            child: Image.asset(
              "assets/images/01.jpg",
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFFF2A800),
            child: Text(
              num,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // ---------------- JOB CARD ----------------
  Widget jobCard(String title, String location) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5FA),
        borderRadius: BorderRadius.circular(4),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      location,
                      style: TextStyle(
                        fontSize: isMobile ? 14 : 16,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF2A800),
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16 : 36,
                    vertical: 12,
                  ),
                ),
                child: Text(
                  "Apply",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ---------------- DOT ----------------
Widget _dot(bool active) => Container(
  width: active ? 34 : 30,
  height: active ? 34 : 30,
  decoration: BoxDecoration(
    color: active ? Colors.white : Colors.white54,
    shape: BoxShape.circle,
  ),
);

// ---------------- ARROW PAINTER ----------------
class YellowArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFF2A800)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    final p1 = Offset(size.width, size.height / 2);
    final p2 = Offset(size.width - 120, size.height / 2);
    final p3 = Offset(size.width - 120, 0);

    final path = Path()
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..lineTo(p3.dx, p3.dy);

    canvas.drawPath(path, paint);

    final arrow = Path()
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p1.dx - 14, p1.dy - 12)
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p1.dx - 14, p1.dy + 12);

    canvas.drawPath(arrow, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
