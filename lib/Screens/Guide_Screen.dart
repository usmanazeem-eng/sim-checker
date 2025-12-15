import 'package:flutter/material.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final bool isSmall = width < 360;
    final bool isTablet = width > 600;
    final bool isLandscape = width > height;

    double basePadding = isSmall ? 14 : (isTablet ? 26 : 20);
    double titleSize = isSmall ? 18 : (isTablet ? 26 : 22);
    double stepFont = isSmall ? 14 : (isTablet ? 20 : 17);
    double iconSize = isSmall ? 18 : (isTablet ? 26 : 22);
    double cardWidth = isTablet ? width * 0.65 : width * 0.90;

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text(
          "SIM Checking Guide",
          style: TextStyle(color: Colors.white,fontFamily: 'Poppins',),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00C37A), Color(0xFF00794C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Container(
              width: cardWidth,
              padding: EdgeInsets.all(basePadding),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(isTablet ? 28 : 20),
                border: Border.all(color: Colors.white30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.22),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Title
                  Text(
                    "How to Check SIMs Registered on Your CNIC",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: titleSize,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),

                  SizedBox(height: isSmall ? 15 : 22),

                  // Steps
                  _buildStep(Icons.home, "Open the PTA SIM Checker from the Home screen.", stepFont, iconSize),
                  _buildGap(isSmall),

                  _buildStep(Icons.credit_card, "Enter your CNIC number in the field.", stepFont, iconSize),
                  _buildGap(isSmall),

                  _buildStep(Icons.touch_app, "Tap the 'Submit' button.", stepFont, iconSize),
                  _buildGap(isSmall),

                  _buildStep(Icons.list_alt, "You will see a list of all SIMs registered on your CNIC.", stepFont, iconSize),

                  SizedBox(height: isSmall ? 22 : 30),

                  // Disclaimer Title
                  Text(
                    "Disclaimer",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: isSmall ? 17 : (isTablet ? 22 : 20),
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: isSmall ? 6 : 10),

                  // Disclaimer Body
                  Text(
                    "This app provides convenient access to the official PTA SIM "
                        "verification service (https://cnic.sims.pk). We do not collect, "
                        "store, or share any personal data.",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: isSmall ? 13 : (isTablet ? 18 : 16),
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep(IconData icon, String text, double fontSize, double iconSize) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white, size: iconSize),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.white,
              fontFamily: 'Poppins',
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGap(bool isSmall) {
    return SizedBox(height: isSmall ? 10 : 14);
  }
}
