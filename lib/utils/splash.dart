// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  static const String _splashAsset = 'images/bekliv.jpeg';

  // ============================================================
  // WARNA
  // ============================================================

  static const Color _loginNavy = Color(0xFF031A57);
  static const Color _activeBlue = Color(0xFF1683F7);

  // Tinggi panel bawah (belum termasuk safe area bawah)
  static const double _panelHeight = 280;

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
                color: Colors.white,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INDICATOR (bar biru + tombol panah)
  // ============================================================

  Widget _buildIndicator() {
    return Padding(
      padding: const EdgeInsets.only(left: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 52,
            height: 5,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0x99FFFFFF),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Container(
                  width: 41,
                  decoration: BoxDecoration(
                    color: _activeBlue,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 18,
            height: 18,
            decoration: const BoxDecoration(
              color: Color(0xCCFFFFFF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward,
              size: 12,
              color: Color(0xFF8A8A8A),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LOGIN BUTTON
  // ============================================================

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _goToLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: _loginNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: const StadiumBorder(),
          padding: EdgeInsets.zero,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.fingerprint,
              size: 28,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Text(
              'Login',
              style: GoogleFonts.inter(
                fontSize: 19,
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
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFC9A55A),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final bottomInset = MediaQuery.of(context).padding.bottom;

            // Padding kiri-kanan daftar menu
            final listPad = screenWidth < 360 ? 12.0 : 14.0;

            // Tombol login lebih menjorok ke dalam dari daftar menu
            final buttonPad = 26.0 - listPad;
            final gap = screenWidth < 360 ? 12.0 : 16.0;

            return Stack(
              children: [
                // ==================================================
                // ARTWORK FULL SCREEN (sampai belakang status bar)
                // ==================================================

                Positioned.fill(
                  child: Image.asset(
                    _splashAsset,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),

                // ==================================================
                // PANEL BAWAH TRANSPARAN GELAP
                // ==================================================

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: _panelHeight + bottomInset,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0x40000000),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        listPad,
                        31,
                        listPad,
                        0,
                      ),
                      child: Column(
                        children: [
                          // ==========================================
                          // FEATURE MENU
                          // ==========================================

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
                                SizedBox(width: gap),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_2.svg',
                                  label: 'Quick Pick',
                                ),
                                SizedBox(width: gap),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_3.svg',
                                  label: 'QR Bayar',
                                ),
                                SizedBox(width: gap),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_4.svg',
                                  label: 'QRIS Tap',
                                ),
                                SizedBox(width: gap),
                                _featureItem(
                                  assetPath: 'images/dashboard_icon_5.svg',
                                  label: 'QR Terima\nTransfer',
                                ),
                              ],
                            ),
                          ),

                          // ==========================================
                          // INDICATOR
                          // ==========================================

                          SizedBox(
                            height: 40,
                            child: Center(
                              child: _buildIndicator(),
                            ),
                          ),

                          const SizedBox(height: 3),

                          // ==========================================
                          // LOGIN BUTTON
                          // ==========================================

                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: buttonPad,
                            ),
                            child: _buildLoginButton(),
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
