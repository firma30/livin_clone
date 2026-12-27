// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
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
  static const String _kPassword = 'Jeevs888';

  bool _show = false;
  String? _error; // null = tidak ada error

  bool get _canLogin => _pw.text.isNotEmpty;

  void _submit() {
    if (!_canLogin) return;
    if (_pw.text != _kPassword) {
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

  // Logo milik sendiri (ganti path sesuai file kamu)
  Widget _buildBrandLogo() {
    return Image.asset(
      'images/Icon_Beranda.png',
      height: 20,
      fit: BoxFit.contain,
    );
  }

  // Field password: pill putih, tanpa ikon gembok
  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 45,
          padding: const EdgeInsets.only(left: 24, right: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF002B70).withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _pw,
                  obscureText: !_show,
                  enableSuggestions: false,
                  autocorrect: false,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  onChanged: (_) => setState(() => _error = null),
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: 'Password',
                    hintStyle: GoogleFonts.inter(
                      fontSize: 16,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: _show ? 'Sembunyikan password' : 'Tampilkan password',
                onPressed: () => setState(() => _show = !_show),
                icon: Icon(
                  _show
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 22,
                  color: const Color(0xFF1685F5),
                ),
              ),
            ],
          ),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 24),
            child: Text(
              _error!,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }

  // Tombol Login: pill, pucat saat belum diisi
  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton(
        onPressed: _canLogin ? _submit : null,
        style: ButtonStyle(
          elevation: const MaterialStatePropertyAll(0),
          shape: const MaterialStatePropertyAll(StadiumBorder()),
          backgroundColor: MaterialStateProperty.resolveWith((s) {
            if (s.contains(MaterialState.disabled)) {
              return Colors.white.withOpacity(0.9);
            }
            return AppColors.primaryBlue;
          }),
          foregroundColor: MaterialStateProperty.resolveWith((s) {
            if (s.contains(MaterialState.disabled)) {
              return const Color(0xFFB8BCC4);
            }
            return Colors.white;
          }),
        ),
        child: Text(
          'Login',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ==== LAYER 1: Background full-screen ====
          Positioned.fill(
            child: Image.asset(
              'images/bekliv.jpeg',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),

          // ==== LAYER 2: Blur global + tint tipis ====
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: Container(color: Colors.white.withOpacity(0.10)),
              ),
            ),
          ),

          // ==== LAYER 3: Header (logo + tombol X) ====
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 8, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 40),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: EdgeInsets.only(top: h * 0.04),
                        child: _buildBrandLogo(),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tutup',
                    icon: const Icon(
                      Icons.close,
                      size: 22,
                      color: Colors.white,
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
              padding: EdgeInsets.only(
                top: h * 0.33,
                left: w * 0.08,
                right: w * 0.08,
              ),
              child: Column(
                children: [
                  _buildPasswordField(),
                  const SizedBox(height: 16),
                  _buildLoginButton(),
                  const SizedBox(height: 22),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Lupa Password?',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: const Color(0xFF1685F5),
                        fontWeight: FontWeight.w500,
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
