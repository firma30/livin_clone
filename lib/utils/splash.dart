// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/colors.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // ============================================================
  // ASSET
  // ============================================================

  // GANTI jika nama file asset biru-kuning Anda berbeda.
  static const String _splashAsset = 'images/bbglivin.png';

  // ============================================================
  // LOGIN
  // ============================================================

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }

  // ============================================================
  // LOGO LIVIN
  // ============================================================

  Widget _buildTopLogo(double screenWidth) {
    final logoWidth = screenWidth < 360 ? 102.0 : 110.0;

    return SizedBox(
      width: logoWidth,
      child: Image.asset(
        'images/livincall.png',
        fit: BoxFit.contain,
      ),
    );
  }
  // ============================================================
  // FEATURE ICON
  // ============================================================

  Widget _featureItem({
    required String assetPath,
    required String label,
  }) {
    return SizedBox(
      width: 72,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 58,
            height: 58,
            child: SvgPicture.asset(
              assetPath,
              width: 58,
              height: 58,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 9),
          SizedBox(
            height: 30,
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF555555),
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }
  // ============================================================
  // INDICATOR
  // ============================================================

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: const BoxDecoration(
            color: Color(0xFF2E7DFF),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 9,
          height: 9,
          decoration: const BoxDecoration(
            color: Color(0xFFD9DDE3),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // LOGIN BUTTON
  // ============================================================

  Widget _buildLoginButton({
    required double width,
    required double height,
  }) {
    final buttonHeight = height < 650 ? 56.0 : 64.0;

    return SizedBox(
      width: double.infinity,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: _goToLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1683F7),
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fingerprint,
              size: height < 650 ? 27 : 32,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Text(
              'Login',
              style: GoogleFonts.inter(
                fontSize: height < 650 ? 18 : 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // MAIN BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

            // ========================================================
            // RESPONSIVE BREAKPOINT
            // ========================================================

            final bool isSmallPhone = screenHeight < 680;
            final bool isVerySmallPhone = screenHeight < 600;

            // Ukuran artwork
            double artworkWidth;

            if (screenWidth < 340) {
              artworkWidth = screenWidth * 1.45;
            } else if (screenWidth < 400) {
              artworkWidth = screenWidth * 1.40;
            } else {
              artworkWidth = screenWidth * 1.35;
            }

            // Tinggi area artwork
            double artworkHeight = screenHeight * 0.78;

            // Tinggi bottom panel
            final bottomPanelTop = isVerySmallPhone
                ? screenHeight * 0.63
                : isSmallPhone
                    ? screenHeight * 0.66
                    : screenHeight * 0.70;
            return Stack(
              children: [
                // ======================================================
                // BACKGROUND
                // ======================================================

                Positioned.fill(
                  child: Container(
                    color: const Color(0xFFF7F9FC),
                  ),
                ),

                // ======================================================
                // LOGO KANAN ATAS
                // ======================================================

                Positioned(
                  top: 15,
                  right: screenWidth < 360 ? 12 : 18,
                  child: _buildTopLogo(screenWidth),
                ),

                // ======================================================
                // MAIN SPLASH ARTWORK
                // ======================================================

                Positioned(
                  top: screenHeight * 0.02,
                  left: 0,
                  right: 0,
                  height: artworkHeight,
                  child: Center(
                    child: SizedBox(
                      width: artworkWidth,
                      height: artworkHeight,
                      child: Image.asset(
                        _splashAsset,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                      ),
                    ),
                  ),
                ),

                // ======================================================
                // BOTTOM WHITE PANEL
                // ======================================================

                Positioned(
                  left: 0,
                  right: 0,
                  top: bottomPanelTop,
                  bottom: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 20,
                          offset: Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        screenWidth < 360 ? 14 : 20,
                        isVerySmallPhone ? 14 : 17,
                        screenWidth < 360 ? 14 : 20,
                        10,
                      ),
                      child: Column(
                        children: [
                          // ============================================
                          // FEATURE MENU
                          // ============================================

                          SizedBox(
                            height: 100,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              children: [
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_1.svg',
                                  label: 'e-money',
                                ),
                                SizedBox(
                                  width: screenWidth < 360 ? 7 : 11,
                                ),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_2.svg',
                                  label: 'Quick Pick',
                                ),
                                SizedBox(
                                  width: screenWidth < 360 ? 7 : 11,
                                ),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_3.svg',
                                  label: 'QR Bayar',
                                ),
                                SizedBox(
                                  width: screenWidth < 360 ? 7 : 11,
                                ),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_4.svg',
                                  label: 'QRIS Tap',
                                ),
                                SizedBox(
                                  width: screenWidth < 360 ? 7 : 11,
                                ),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_5.svg',
                                  label: 'QR Terima\nTransfer',
                                ),
                              ],
                            ),
                          ),

                          // ============================================
                          // INDICATOR
                          // ============================================

                          SizedBox(
                            height: isVerySmallPhone ? 16 : 20,
                            child: Center(
                              child: _buildIndicator(),
                            ),
                          ),

                          // ============================================
                          // LOGIN BUTTON
                          // ============================================

                          SizedBox(
                            height: isVerySmallPhone ? 6 : 8,
                          ),

                          _buildLoginButton(
                            width: screenWidth,
                            height: screenHeight,
                          ),

                          // ============================================
                          // BOTTOM SAFE AREA
                          // ============================================

                          SizedBox(
                            height: MediaQuery.of(context).padding.bottom,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
