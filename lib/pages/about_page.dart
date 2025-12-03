import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class BentArrowPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final bool flipHorizontal;
  final bool flipVertical;

  BentArrowPainter({
    this.color = const Color(0xFFF2A800),
    this.strokeWidth = 6,
    this.flipHorizontal = false,
    this.flipVertical = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    Path path = Path();
    path.moveTo(0, size.height * 0.5);
    path.lineTo(size.width * 0.6, size.height * 0.5);
    path.lineTo(size.width * 0.6, 0);

    // Arrow head
    path.moveTo(size.width * 0.6, 0);
    path.lineTo(size.width * 0.6 - 12, 12);
    path.moveTo(size.width * 0.6, 0);
    path.lineTo(size.width * 0.6 + 12, 12);

    canvas.save();

    // Flip the arrow depending on direction
    if (flipHorizontal || flipVertical) {
      double sx = flipHorizontal ? -1 : 1;
      double sy = flipVertical ? -1 : -1;
      canvas.scale(sx, sy);
      if (flipHorizontal) canvas.translate(-size.width, -95);
      if (flipVertical) canvas.translate(0, -size.height);
    }

    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white38,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  "assets/images/heroAbout.jpg",
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 70,
                  left: 30,
                  child: Text(
                    "About",
                    style: GoogleFonts.poppins(
                      fontSize: 42,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Positioned(
                  top: 80,
                  right: 30,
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
                Positioned(
                  top: 28,
                  left: 20,
                  right: 20,
                  child: Row(
                    children: [
                      Text(
                        'scoot',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          letterSpacing: 1,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/about');
                        },
                        child: const Text(
                          'About',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                      const SizedBox(width: 6),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/location');
                        },
                        child: const Text(
                          'Location',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                      const SizedBox(width: 6),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/careers');
                        },
                        child: const Text(
                          'Careers',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF2A800),
                          elevation: 0,
                        ),
                        child: const Text('Get Scootin'),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 60),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Mobility for the\ndigital era",
                        style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Getting around should be simple (and even fun!) for everyone. "
                        "We embrace technology to provide low cost, smart access to "
                        "scooters at your fingertips.",
                        style: GoogleFonts.poppins(
                          color: Colors.black54,
                          fontSize: 15,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: ClipOval(
                          child: Image.asset(
                            "assets/images/about1.jpg",
                            width: 280,
                            height: 280,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 40,
                        top: 110,
                        child: SizedBox(
                          width: 200,
                          height: 120,
                          child: CustomPaint(
                            painter: BentArrowPainter(flipHorizontal: true),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 120),

            //  SECTION TWO
            Row(
              children: [
                const SizedBox(width: 60),
                Expanded(
                  flex: 5,
                  child: Stack(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          "assets/images/about2.jpg",
                          width: 280,
                          height: 280,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        right: -20,
                        top: 110,
                        child: SizedBox(
                          width: 200,
                          height: 120,
                          child: CustomPaint(
                            painter: BentArrowPainter(flipVertical: true),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Better urban\nliving",
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "We're helping connect cities and bring people closer together. "
                          "Our scooters are fully-electric and we offset the minimal "
                          "carbon footprint for each ride.",
                          style: GoogleFonts.poppins(
                            color: Colors.black54,
                            decoration: TextDecoration.none,

                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 120),

            // OUR VALUES
            Text(
              "Our values",
              style: GoogleFonts.poppins(
                fontSize: 32,
                decoration: TextDecoration.none,

                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                valueItem(
                  "assets/images/01.jpg",
                  "01",
                  "Our tech",
                  "We're using cutting edge technology to drive accessible urban transport forward.",
                ),
                valueItem(
                  "assets/images/02.jpg",
                  "02",
                  "Our integrity",
                  "We are fully committed to deliver a safe, sustainable experience.",
                ),
                valueItem(
                  "assets/images/03.jpg",
                  "03",
                  "Our community",
                  "We support every community we serve, with living-wage workers.",
                ),
              ],
            ),

            const SizedBox(height: 100),

            // FAQ SECTION
            Text(
              "FAQs",
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 40),

            faqBlock("How it works", [
              faqItem(
                "How do I download the app?",
                "To download the Scoot app, you can search 'Search' in both the App and Google Play store.",
              ),
              faqItem(
                "Can I find a nearby Scoots?",
                "Yes, you can find it using your mobile device",
              ),
              faqItem(
                "Do I need a license to ride?",
                "No, you do not need any license to own and ride our products.",
              ),
            ]),

            const SizedBox(height: 40),

            faqBlock("Safe driving", [
              faqItem(
                "Should I wear a helmet?",
                "Yes, please do for your safety.",
              ),
              faqItem(
                "How about rules & regulations?",
                "Local laws apply when catched trying to bypass our website.",
              ),
              faqItem(
                "What if I damage my Scoot?",
                "You will be charged a fine for using our product without good handling.",
              ),
            ]),

            const SizedBox(height: 120),

            // Footer Container
            Container(
              color: const Color(0xFF3F4852),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.bike_scooter, color: Colors.white70),
                      const SizedBox(width: 12),
                      Text(
                        'Sign up and Scoot off today',
                        style: GoogleFonts.sourceCodePro(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF2A800),
                        ),
                        child: const Text('Get Scootin'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'scoot',
                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                      const SizedBox(width: 20),
                      Text('About', style: TextStyle(color: Colors.white54)),
                      const SizedBox(width: 12),
                      Text('Location', style: TextStyle(color: Colors.white54)),
                      const SizedBox(width: 12),
                      Text('Careers', style: TextStyle(color: Colors.white54)),
                      const Spacer(),
                      Wrap(
                        spacing: 12,
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.facebook,
                              color: Colors.white54,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              FontAwesomeIcons.twitter,
                              color: Colors.white54,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              FontAwesomeIcons.instagram,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(bool active) => Container(
    width: active ? 34 : 30,
    height: active ? 34 : 30,
    decoration: BoxDecoration(
      color: active ? Colors.white : Colors.white54,
      shape: BoxShape.circle,
    ),
  );

  // VALUE ITEM
  Widget valueItem(String image, String number, String title, String desc) {
    return Column(
      children: [
        ClipOval(
          child: Image.asset(image, width: 160, height: 160, fit: BoxFit.cover),
        ),
        const SizedBox(height: 10),
        CircleAvatar(
          backgroundColor: const Color(0xFFF2A800),
          radius: 22,
          child: Text(
            number,
            style: GoogleFonts.poppins(
              color: Colors.white,
              decoration: TextDecoration.none,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 25,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(
          width: 200,
          child: Text(
            desc,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.black54,
              fontSize: 12,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ],
    );
  }

  //  FAQ ITEM
  Widget faqItem(String title, String desc) {
    return ExpansionTile(
      backgroundColor: const Color.fromARGB(185, 249, 231, 178),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.none,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            desc,
            style: GoogleFonts.poppins(
              color: Colors.black87,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ],
    );
  }

  // FAQ BLOCK
  Widget faqBlock(String name, List<Widget> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          Expanded(child: Column(children: items)),
        ],
      ),
    );
  }
}
