import 'package:flutter/material.dart';
import '../widgets/feature_step.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 420,
                    child: Image.asset(
                      'assets/images/hero.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  Container(
                    height: 420,
                    width: double.infinity,
                    color: Colors.black.withOpacity(0.45),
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
                          onPressed: () {},
                          child: const Text(
                            'Location',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                        const SizedBox(width: 6),
                        TextButton(
                          onPressed: () {},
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

                  // hero text & CTA
                  Positioned(
                    left: 24,
                    top: 110,
                    child: SizedBox(
                      width: w * 0.52,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Scooter sharing\nmade simple',
                            style: GoogleFonts.sourceCodePro(
                              color: Colors.white,
                              fontSize: 44,
                              height: 1.0,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Scoot takes the hassle out of urban mobility. Our bikes are placed in convenient locations in each of our cities. Use our app to locate the nearest bike, unlock it with a tap, and you\'re away!',
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 18),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF2A800),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 12,
                              ),
                            ),
                            child: const Text('Get Scootin'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // right bottom pagination dots
                  Positioned(
                    right: 36,
                    bottom: 28,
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

              const SizedBox(height: 28),

              // 3-step horizontal bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  children: [
                    SizedBox(
                      height: 120,
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 20,
                        children: [
                          SizedBox(
                            width: 200,
                            child: _stepWidget(
                              Icons.phone_android,
                              'Locate with app',
                              'Use the app to find the nearest scooter to you.',
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 200,
                            child: _stepWidget(
                              Icons.two_wheeler,
                              'Pick your scooter',
                              'We show the most important info.',
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 200,
                            child: _stepWidget(
                              Icons.sentiment_satisfied,
                              'Enjoy the ride',
                              'Scan the QR code and the bike will unlock.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // Alternating features (image left, text right) repeated
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: [
                    FeatureStep(
                      imagePath: 'assets/images/circle1.jpg',
                      title: 'Easy to use\nriding telemetry',
                      body:
                          'The Scoot app is available with riding telemetry. It can show your average speed, how long you\'ve been using the scooter, your traveling distance and more.',
                      arrowDirection: ArrowDirection.left,
                    ),
                    const SizedBox(height: 40),
                    FeatureStep(
                      imagePath: 'assets/images/circle2.jpg',
                      title: 'Coming to a city\nnear you',
                      body:
                          'Scoot is available in 4 major cities so far. We\'re expanding rapidly. Let us know if you want to see us in your hometown.',
                      arrowDirection: ArrowDirection.right,
                    ),
                    const SizedBox(height: 40),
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

              const SizedBox(height: 64),

              // CTA / Footer-ish band
              Container(
                color: const Color(0xFF3F4852),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 36,
                  horizontal: 24,
                ),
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
                        Text(
                          'Location',
                          style: TextStyle(color: Colors.white54),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Careers',
                          style: TextStyle(color: Colors.white54),
                        ),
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
      ),
    );
  }

  Widget _dot(bool active) => Container(
    width: active ? 14 : 10,
    height: active ? 14 : 10,
    decoration: BoxDecoration(
      color: active ? Colors.white : Colors.white54,
      shape: BoxShape.circle,
    ),
  );

  Widget _stepWidget(IconData icon, String title, String subtitle) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: const Color(0xFFF2A800),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12),
        ),
      ],
    );
  }
}
