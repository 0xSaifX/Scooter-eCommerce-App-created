import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:scooter_app_new/pages/responsive_scaffold.dart';
import 'package:scooter_app_new/widgets/location_map.dart';

class LocationPage extends StatelessWidget {
  const LocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // final w = MediaQuery.of(context).size.width;

    return ResponsiveScaffold(
      title: "Locations",
      body: Column(
        children: [
          // HEADER BAR
          // LayoutBuilder(
          //   builder: (context, constraints) {
          //     final w = constraints.maxWidth;
          //     final _ = w < 600;

          //   },
          // ),

          // HERO IMAGE
          Stack(
            children: [
              Image.asset(
                "assets/images/heroAbout.jpg",
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 60,
                left: 30,
                child: Text(
                  "Locations",
                  style: TextStyle(
                    fontSize: 42,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
              Positioned(
                right: 30,
                top: 70,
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

          // WORLD MAP + TAGS
          SizedBox(height: 80),

          const ScootWorldMap(),

          // CITY NOT LISTED SECTION
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 40),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 600;

                if (isMobile) {
                  // MOBILE: stack vertically
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Your city not listed?",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "If you'd like to see Scoot in your hometown, be sure to let us know. "
                        "We track requests and plan launches based on demand.",
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF2A800),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 26,
                            vertical: 14,
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {},
                        child: Text(
                          "Message Us",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  // DESKTOP: keep row layout
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // COLUMN 1 – Title
                      Expanded(
                        child: Text(
                          "Your city not listed?",
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),

                      // COLUMN 2 – Description
                      Expanded(
                        child: Text(
                          "If you'd like to see Scoot in your hometown, be sure to let us know. "
                          "We track requests and plan launches based on demand.",
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),

                      // COLUMN 3 – Button
                      Expanded(
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF2A800),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 26,
                                vertical: 14,
                              ),
                              elevation: 0,
                            ),
                            onPressed: () {},
                            child: Text(
                              "Message Us",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          ),

          const SizedBox(height: 100),

          // FOOTER
          // footer(),
        ],
      ),
    );
  }

  // FOOTER WIDGET
  Widget footer() {
    return Container(
      color: const Color(0xFF3F4852),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Sign up and \nScoot off today',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.none,
                ),
              ),
              const Spacer(),
              Wrap(
                spacing: 12,
                children: [
                  Image.asset("assets/images/google.jpg", width: 100),
                  Image.asset("assets/images/appstore.jpg", width: 100),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Text(
                'scoot',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(width: 20),
              _footerText("About"),
              _footerText("Location"),
              _footerText("Careers"),
              const Spacer(),
              Wrap(
                spacing: 12,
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
    );
  }

  Widget _footerText(String text) => Padding(
    padding: const EdgeInsets.only(right: 16),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white54,
        fontSize: 18,
        decoration: TextDecoration.none,
      ),
    ),
  );

  // LOCATION TAG
  Widget locationTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF2A800),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          color: Colors.black,
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}

Widget _dot(bool active) {
  return Container(
    width: active ? 34 : 30,
    height: active ? 34 : 30,
    decoration: BoxDecoration(
      color: active ? Colors.white : Colors.white54,
      shape: BoxShape.circle,
    ),
  );
}
