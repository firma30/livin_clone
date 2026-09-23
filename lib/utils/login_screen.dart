// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:livin/utils/dashboard.dart' show DashboardScreen;
import 'splash.dart';
import '../utils/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _pw = TextEditingController();

  // ====== PASSWORD BENAR (hard-code) ======
  static const String _kPassword = 'bmsIvan2301';

  bool _show = false;
  String? _error; // null = tidak ada error

  bool get _canLogin => _pw.text.trim().isNotEmpty;

  void _submit() {
    if (!_canLogin) return;
    final input = _pw.text.trim();
    if (input != _kPassword) {
      setState(() => _error = 'Kata sandi salah');
      return;
    }
    setState(() => _error = null);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  void dispose() {
    _pw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // ==== LAYER 1: SVG splash sebagai background (full-bleed) ====
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: Transform.scale(
                scale: 0.95,
                child: Image.asset(
                  'images/bbglivin.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  // allowDrawingOutsideViewBox: true,
                ),
              ),
            ),
          ),

          // ==== LAYER 2: Blur global + tint tipis ====
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Container(color: Colors.white.withOpacity(0.18)),
            ),
          ),

          // ==== LAYER 3: Header (logo teks + tombol X) ====
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 8, 0),
              child: Row(
                children: [
                  const SizedBox(width: 40),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "livin'",
                          style: GoogleFonts.pacifico(
                            fontSize: 22,
                            color: const Color(0xFF2E7DFF),
                            height: 1,
                          ),
                        ),
                        Text(
                          "by mandiri",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            letterSpacing: 1.2,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tutup',
                    icon: const Icon(
                      Icons.close,
                      size: 22,
                      color: Colors.black54,
                    ),
                    onPressed: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SplashScreen(),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),

          // ==== LAYER 4: Form password ====
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: h * 0.18, left: 20, right: 20),
              child: Column(
                children: [
                  // FIELD PASSWORD - pill
                  TextField(
                    controller: _pw,
                    onChanged: (_) {
                      // bersihkan error saat user mengetik lagi
                      if (_error != null) setState(() => _error = null);
                      setState(() {}); // update enable tombol
                    },
                    obscureText: !_show,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.black45,
                      ),
                      // ===== tampilkan error kalau salah =====
                      errorText: _error,
                      errorStyle: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.red[700],
                        height: 1.2,
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.92),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        size: 20,
                        color: Colors.black45,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _show = !_show),
                        icon: Icon(
                          _show
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 20,
                          color: Colors.black45,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: const BorderSide(
                          color: Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: const BorderSide(
                          color: Color(0xFF2E7DFF),
                          width: 2,
                        ),
                      ),
                    ),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // TOMBOL LOGIN
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _canLogin ? _submit : null,
                      style: ButtonStyle(
                        shape: MaterialStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        backgroundColor: MaterialStateProperty.resolveWith((s) {
                          if (s.contains(MaterialState.disabled)) {
                            return const Color(0xFFE5E7EB);
                          }
                          return AppColors.primaryBlue;
                        }),
                        foregroundColor: MaterialStateProperty.resolveWith((s) {
                          if (s.contains(MaterialState.disabled)) {
                            return Colors.black45;
                          }
                          return Colors.white;
                        }),
                        elevation: const MaterialStatePropertyAll(0),
                      ),
                      child: Text(
                        'Login',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Lupa password?
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Lupa Password?',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF2E7DFF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
