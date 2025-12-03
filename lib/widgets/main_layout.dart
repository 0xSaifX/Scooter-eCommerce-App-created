import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scoot_app/pages/home_page.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: child),
          // Top Nav Bar
          Positioned(
            top: 28,
            left: 20,
            right: 20,
            child: Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/homepage');
                  },
                  child: Text(
                    "Scoot",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/about');
                  },
                  child: const Text(
                    'About',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                const SizedBox(width: 6),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/location');
                  },
                  child: const Text(
                    'Location',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
                const SizedBox(width: 6),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/careers');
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
          const SizedBox(height: 80),

          // FOOTER (shared on all pages)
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
    );
  }
}
