import 'package:flutter/material.dart';
import '../widgets/feature_step.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final bool isMobile = w < 600;

    return Scaffold(
      key: _scaffoldKey,
      drawer: isMobile
          ? _buildDrawer(context)
          : null, // Only show drawer on mobile
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Text(
                      'scoot',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: isMobile ? 22 : 28,
                        letterSpacing: 1,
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
                      onPressed: () {},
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
                  SizedBox(
                    width: double.infinity,
                    height: isMobile ? h * 0.50 : h * 0.45,
                    child: Image.asset(
                      'assets/images/hero.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: isMobile ? h * 0.50 : h * 0.45,
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.45),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    top: isMobile ? 40 : h * 0.1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Scooter sharing\nmade simple',
                          style: GoogleFonts.sourceCodePro(
                            color: Colors.white,
                            fontSize: isMobile ? 24 : 40,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: 500,
                          child: Text(
                            'Scoot takes the hassle out of urban mobility. Our bikes are placed in convenient locations in each of our cities. Use our app to locate the nearest bike, unlock it with a tap, and you\'re away!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: isMobile ? 12 : 14,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF2A800),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          child: Text(
                            'Get Scootin',
                            style: TextStyle(
                              fontSize: isMobile ? 12 : 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // 3-STEP BAR
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    _stepWidget(
                      Icons.phone_android,
                      'Locate with app',
                      'Use the app to find the nearest scooter.',
                    ),
                    _stepWidget(
                      Icons.two_wheeler,
                      'Pick your scooter',
                      'We show the most important info.',
                    ),
                    _stepWidget(
                      Icons.sentiment_satisfied,
                      'Enjoy the ride',
                      'Scan the QR code and the bike will unlock.',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // FEATURES SECTION
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: const [
                    FeatureStep(
                      imagePath: 'assets/images/circle1.jpg',
                      title: 'Easy to use\nriding telemetry',
                      body:
                          'The Scoot app is available with riding telemetry. It can show your average speed, how long you\'ve been using the scooter, your traveling distance and more.',
                      arrowDirection: ArrowDirection.left,
                    ),
                    FeatureStep(
                      imagePath: 'assets/images/circle2.jpg',
                      title: 'Coming to a city\nnear you',
                      body:
                          'Scoot is available in 4 major cities so far. We\'re expanding rapidly. Let us know if you want to see us in your hometown.',
                      arrowDirection: ArrowDirection.right,
                    ),
                    FeatureStep(
                      imagePath: 'assets/images/circle3.jpg',
                      title: 'Zero hassle\npayments',
                      body:
                          'We accept most credit and debit cards. You can also link your PayPal account inside the app. Need to pay later? No worries.',
                      arrowDirection: ArrowDirection.left,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80),

              // FOOTER
              Container(
                color: const Color(0xFF3F4852),
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 24 : 36,
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    // Sign up section
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Sign up and \nScoot off today',
                            style: GoogleFonts.sourceCodePro(
                              color: Colors.white,
                              fontSize: isMobile ? 16 : 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 3,
                          child: Wrap(
                            alignment: WrapAlignment.end,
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
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Footer links
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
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
                            Text(
                              'About',
                              style: TextStyle(color: Colors.white54),
                            ),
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
                            Icon(
                              FontAwesomeIcons.twitter,
                              color: Colors.white54,
                            ),
                            Icon(
                              FontAwesomeIcons.instagram,
                              color: Colors.white54,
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
        Navigator.pop(context); // Close the drawer
        Navigator.pushNamed(context, route);
      },
    );
  }

  // ignore: unused_element
  Widget _dot(bool active) => Container(
    width: active ? 24 : 20,
    height: active ? 24 : 20,
    decoration: BoxDecoration(
      color: active ? Colors.white : Colors.white54,
      shape: BoxShape.circle,
    ),
  );

  Widget _stepWidget(IconData icon, String title, String subtitle) {
    return SizedBox(
      width: 150,
      child: Column(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFFF2A800),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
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
