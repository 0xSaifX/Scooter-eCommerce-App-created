import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scooter_app_new/pages/responsive_scaffold.dart';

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

    if (flipHorizontal || flipVertical) {
      double sx = flipHorizontal ? -1 : 1;
      double sy = flipVertical ? -1 : 1;
      canvas.scale(sx, sy);
      if (flipHorizontal) canvas.translate(-size.width, 0);
      if (flipVertical) canvas.translate(0, -size.height);
    }

    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final bool isMobile = w < 600;

    return ResponsiveScaffold(
      title: "About",
      key: _scaffoldKey,
      drawer: isMobile ? _buildDrawer(context) : null,
      body: Column(
        children: [
          // HEADER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Text(
                  'scoot',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: isMobile ? 22 : 28,
                  ),
                ),
                const Spacer(),
                if (!isMobile) ...[
                  _navTextButton(context, 'About', '/about'),
                  _navTextButton(context, 'Location', '/location'),
                  _navTextButton(context, 'Careers', '/careers'),
                ],
                if (isMobile)
                  IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {
                      _scaffoldKey.currentState!.openDrawer();
                    },
                  ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/about');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF2A800),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  child: Text(
                    'Get Scootin',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 12 : 16,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // HERO SECTION
          Stack(
            children: [
              Image.asset(
                "assets/images/heroAbout.jpg",
                width: double.infinity,
                height: isMobile ? h * 0.25 : 180,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: isMobile ? 40 : 70,
                left: 30,
                child: Text(
                  "About",
                  style: TextStyle(
                    fontSize: isMobile ? 28 : 42,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Positioned(
                top: isMobile ? 60 : 80,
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
            ],
          ),

          const SizedBox(height: 40),

          //  SECTION ONE
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
            child: Flex(
              direction: isMobile ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mobility for the\ndigital era",
                      style: TextStyle(
                        fontSize: isMobile ? 22 : 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: isMobile
                          ? double.infinity
                          : 500, // limit width on desktop
                      child: Text(
                        "Getting around should be simple (and even fun!) for everyone. "
                        "We embrace technology to provide low cost, smart access to "
                        "scooters at your fingertips.",
                        style: TextStyle(
                          fontSize: isMobile ? 12 : 15,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: isMobile ? 0 : 16, height: isMobile ? 16 : 0),
                // Image with Arrow
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/images/about1.jpg",
                        width: isMobile ? 180 : 280,
                        height: isMobile ? 180 : 280,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      left: isMobile ? 20 : 40,
                      top: isMobile ? 60 : 110,
                      child: SizedBox(
                        width: isMobile ? 120 : 200,
                        height: isMobile ? 80 : 120,
                        child: CustomPaint(
                          painter: BentArrowPainter(flipHorizontal: true),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 100),

          // ---------------- SECTION TWO ----------------
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
            child: Flex(
              direction: isMobile ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image with Arrow
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        "assets/images/about2.jpg",
                        width: isMobile ? 180 : 280,
                        height: isMobile ? 180 : 280,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: isMobile ? -10 : -20,
                      top: isMobile ? 60 : 110,
                      child: SizedBox(
                        width: isMobile ? 120 : 200,
                        height: isMobile ? 80 : 120,
                        child: CustomPaint(
                          painter: BentArrowPainter(flipVertical: true),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: isMobile ? 0 : 16, height: isMobile ? 16 : 0),
                // Text Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Better urban\nliving",
                      style: TextStyle(
                        fontSize: isMobile ? 22 : 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: isMobile
                          ? double.infinity
                          : 500, // limit width on desktop
                      child: Text(
                        "We're helping connect cities and bring people closer together. "
                        "Our scooters are fully-electric and we offset the minimal "
                        "carbon footprint for each ride.",
                        style: TextStyle(
                          fontSize: isMobile ? 12 : 15,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 100),

          // OUR VALUES
          Text(
            "Our values",
            style: TextStyle(
              fontSize: isMobile ? 22 : 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),

          Wrap(
            spacing: isMobile ? 16 : 30,
            runSpacing: isMobile ? 24 : 40,
            alignment: WrapAlignment.center,
            children: [
              valueItem(
                "assets/images/01.jpg",
                "01",
                "Our tech",
                "We're using cutting edge technology to drive accessible urban transport forward.",
                isMobile,
              ),
              valueItem(
                "assets/images/02.jpg",
                "02",
                "Our integrity",
                "We are fully committed to deliver a safe, sustainable experience.",
                isMobile,
              ),
              valueItem(
                "assets/images/03.jpg",
                "03",
                "Our community",
                "We support every community we serve, with living-wage workers.",
                isMobile,
              ),
            ],
          ),

          const SizedBox(height: 60),

          // FAQ
          Text(
            "FAQs",
            style: TextStyle(
              fontSize: isMobile ? 22 : 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
            child: Column(
              children: [
                faqBlock("How it works", [
                  faqItem(
                    "How do I download the app?",
                    "To download the Scoot app, you can search 'Search' in both the App and Google Play store.",
                    isMobile,
                  ),
                  faqItem(
                    "Can I find a nearby Scoots?",
                    "Yes, you can find it using your mobile device",
                    isMobile,
                  ),
                  faqItem(
                    "Do I need a license to ride?",
                    "No, you do not need any license to own and ride our products.",
                    isMobile,
                  ),
                ]),
                const SizedBox(height: 24),
                faqBlock("Safe driving", [
                  faqItem(
                    "Should I wear a helmet?",
                    "Yes, please do for your safety.",
                    isMobile,
                  ),
                  faqItem(
                    "How about rules & regulations?",
                    "Local laws apply when catched trying to bypass our website.",
                    isMobile,
                  ),
                  faqItem(
                    "What if I damage my Scoot?",
                    "You will be charged a fine for using our product without good handling.",
                    isMobile,
                  ),
                ]),
              ],
            ),
          ),

          const SizedBox(height: 60),

          // FOOTER
          Container(
            color: const Color(0xFF3F4852),
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: isMobile ? 24 : 36,
              horizontal: isMobile ? 16 : 60,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Sign up and \nScoot off today',
                      style: GoogleFonts.sourceCodePro(
                        color: Colors.white,
                        fontSize: isMobile ? 16 : 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Image.asset(
                          "assets/images/google.jpg",
                          width: isMobile ? 80 : 100,
                        ),
                        Image.asset(
                          "assets/images/appstore.jpg",
                          width: isMobile ? 80 : 100,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  children: [
                    Text(
                      'scoot',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 20 : 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Wrap(
                      spacing: 12,
                      children: const [
                        Text('About', style: TextStyle(color: Colors.white54)),
                        Text(
                          'Location',
                          style: TextStyle(color: Colors.white54),
                        ),
                        Text(
                          'Careers',
                          style: TextStyle(color: Colors.white54),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      children: const [
                        Icon(Icons.facebook, color: Colors.white54),
                        Icon(FontAwesomeIcons.twitter, color: Colors.white54),
                        Icon(FontAwesomeIcons.instagram, color: Colors.white54),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Mobile Drawer
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFF2A800)),
            child: Text(
              'scoot',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          // _drawerItem(context, 'HomePage', '/homepage'),
          _drawerItem(context, 'About', '/about'),
          _drawerItem(context, 'Location', '/location'),
          _drawerItem(context, 'Careers', '/careers'),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, String title, String route) {
    return ListTile(
      title: Text(title, style: TextStyle(fontSize: 18)),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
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

  Widget valueItem(
    String image,
    String number,
    String title,
    String desc,
    bool isMobile,
  ) {
    return SizedBox(
      width: isMobile ? 150 : 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipOval(
            child: Image.asset(
              image,
              width: isMobile ? 120 : 160,
              height: isMobile ? 120 : 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          CircleAvatar(
            backgroundColor: const Color(0xFFF2A800),
            radius: isMobile ? 16 : 22,
            child: Text(number, style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: isMobile ? 18 : 25,
            ),
          ),
          SizedBox(
            width: isMobile ? 120 : 200,
            child: Text(
              desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: isMobile ? 10 : 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget faqItem(String title, String desc, bool isMobile) {
    return ExpansionTile(
      backgroundColor: const Color.fromARGB(185, 249, 231, 178),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: isMobile ? 14 : 16,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            desc,
            style: TextStyle(
              color: Colors.black87,
              fontSize: isMobile ? 12 : 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget faqBlock(String name, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Column(children: items),
      ],
    );
  }

  TextButton _navTextButton(BuildContext context, String label, String route) {
    return TextButton(
      onPressed: () {
        Navigator.pushNamed(context, route);
      },
      child: Text(label, style: const TextStyle(color: Colors.black)),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:google_fonts/google_fonts.dart';

/// ----------- RESPONSIVE LAYOUT TEMPLATE -----------
// class ResponsiveScaffold extends StatefulWidget {
//   final Widget body;
//   final String title;

//   const ResponsiveScaffold({
//     super.key,
//     required this.body,
//     required this.title,
//   });

//   @override
//   State<ResponsiveScaffold> createState() => _ResponsiveScaffoldState();
// }

// class _ResponsiveScaffoldState extends State<ResponsiveScaffold> {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   @override
//   Widget build(BuildContext context) {
//     final w = MediaQuery.of(context).size.width;
//     final bool isMobile = w < 600;

//     return Scaffold(
//       key: _scaffoldKey,
//       drawer: isMobile ? _buildDrawer(context) : null,
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildHeader(isMobile),
//             Expanded(child: SingleChildScrollView(child: widget.body)),
//             _buildFooter(isMobile),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- HEADER ----------------
//   Widget _buildHeader(bool isMobile) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         children: [
//           Text(
//             'scoot',
//             style: GoogleFonts.poppins(
//               color: Colors.black,
//               fontWeight: FontWeight.w700,
//               fontSize: isMobile ? 22 : 28,
//             ),
//           ),
//           const Spacer(),
//           if (!isMobile) ...[
//             _navTextButton('Home', '/'),
//             _navTextButton('About', '/about'),
//             _navTextButton('Location', '/location'),
//             _navTextButton('Careers', '/careers'),
//           ],
//           if (isMobile)
//             IconButton(
//               icon: const Icon(Icons.menu),
//               onPressed: () {
//                 _scaffoldKey.currentState!.openDrawer();
//               },
//             ),
//           ElevatedButton(
//             onPressed: () {},
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFFF2A800),
//               elevation: 0,
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             ),
//             child: Text(
//               'Get Scootin',
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: isMobile ? 12 : 16,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------- DRAWER ----------------
//   Widget _buildDrawer(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: const BoxDecoration(color: Color(0xFFF2A800)),
//             child: Text(
//               'scoot',
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 28,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//           _drawerItem('Home', '/'),
//           _drawerItem('About', '/about'),
//           _drawerItem('Location', '/location'),
//           _drawerItem('Careers', '/careers'),
//         ],
//       ),
//     );
//   }

//   Widget _drawerItem(String title, String route) {
//     return ListTile(
//       title: Text(title, style: GoogleFonts.poppins(fontSize: 18)),
//       onTap: () {
//         Navigator.pop(context);
//         Navigator.pushNamed(context, route);
//       },
//     );
//   }

//   // ---------------- FOOTER ----------------
//   Widget _buildFooter(bool isMobile) {
//     return Container(
//       color: const Color(0xFF3F4852),
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(
//         vertical: isMobile ? 24 : 36,
//         horizontal: isMobile ? 16 : 60,
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Text(
//                 'Sign up and \nScoot off today',
//                 style: GoogleFonts.sourceCodePro(
//                   color: Colors.white,
//                   fontSize: isMobile ? 16 : 22,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const Spacer(),
//               Wrap(
//                 crossAxisAlignment: WrapCrossAlignment.center,
//                 spacing: 8,
//                 runSpacing: 8,
//                 children: [
//                   Image.asset(
//                     "assets/images/google.jpg",
//                     width: isMobile ? 80 : 100,
//                   ),
//                   Image.asset(
//                     "assets/images/appstore.jpg",
//                     width: isMobile ? 80 : 100,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//           Wrap(
//             alignment: WrapAlignment.spaceBetween,
//             crossAxisAlignment: WrapCrossAlignment.center,
//             spacing: 12,
//             children: [
//               Text(
//                 'scoot',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: isMobile ? 20 : 28,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               Wrap(
//                 spacing: 12,
//                 children: const [
//                   Text('About', style: TextStyle(color: Colors.white54)),
//                   Text('Location', style: TextStyle(color: Colors.white54)),
//                   Text('Careers', style: TextStyle(color: Colors.white54)),
//                 ],
//               ),
//               Wrap(
//                 spacing: 8,
//                 children: const [
//                   Icon(Icons.facebook, color: Colors.white54),
//                   Icon(FontAwesomeIcons.twitter, color: Colors.white54),
//                   Icon(FontAwesomeIcons.instagram, color: Colors.white54),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------- NAV BUTTON ----------------
//   TextButton _navTextButton(String label, String route) {
//     return TextButton(
//       onPressed: () {
//         Navigator.pushNamed(context, route);
//       },
//       child: Text(label, style: const TextStyle(color: Colors.black)),
//     );
//   }
// }
