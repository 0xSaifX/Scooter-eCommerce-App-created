import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

/// ----------- RESPONSIVE LAYOUT TEMPLATE -----------
class ResponsiveScaffold extends StatefulWidget {
  final Widget body;
  final String title;

  const ResponsiveScaffold({
    super.key,
    required this.body,
    required this.title,
  });

  @override
  State<ResponsiveScaffold> createState() => _ResponsiveScaffoldState();
}

class _ResponsiveScaffoldState extends State<ResponsiveScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final bool isMobile = w < 600;

    return Scaffold(
      key: _scaffoldKey,
      drawer: isMobile ? _buildDrawer(context) : null,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(isMobile),
            Expanded(child: SingleChildScrollView(child: widget.body)),
            _buildFooter(isMobile),
          ],
        ),
      ),
    );
  }

  //  HEADER
  Widget _buildHeader(bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            'scoot',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: isMobile ? 22 : 28,
            ),
          ),
          const Spacer(),
          if (!isMobile) ...[
            _navTextButton('Home', '/'),
            _navTextButton('About', '/about'),
            _navTextButton('Location', '/location'),
            _navTextButton('Careers', '/careers'),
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
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            child: Text(
              'Get Scootin',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: isMobile ? 12 : 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //  DRAWER
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFF2A800)),
            child: Text(
              'scoot',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          _drawerItem('Home', '/'),
          _drawerItem('About', '/about'),
          _drawerItem('Location', '/location'),
          _drawerItem('Careers', '/careers'),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, String route) {
    return ListTile(
      title: Text(title, style: GoogleFonts.poppins(fontSize: 18)),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }

  //  FOOTER
  Widget _buildFooter(bool isMobile) {
    return Container(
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
            spacing: 65,
            children: [
              Text(
                'scoot',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: isMobile ? 20 : 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Wrap(
                spacing: 8,
                children: const [
                  Text('About', style: TextStyle(color: Colors.white54)),
                  Text('Location', style: TextStyle(color: Colors.white54)),
                  Text('Careers', style: TextStyle(color: Colors.white54)),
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
    );
  }

  //  NAV BUTTON
  TextButton _navTextButton(String label, String route) {
    return TextButton(
      onPressed: () {
        Navigator.pushNamed(context, route);
      },
      child: Text(label, style: const TextStyle(color: Colors.black)),
    );
  }
}
