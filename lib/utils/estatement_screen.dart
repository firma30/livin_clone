// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../utils/colors.dart';

class EStatementScreen extends StatefulWidget {
  const EStatementScreen({super.key});

  @override
  State<EStatementScreen> createState() => _EStatementScreenState();
}

class _EStatementScreenState extends State<EStatementScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  late final DateFormat _fmtMonth; // “Agustus”
  late final DateFormat _fmtYear; // “2025”
  late final List<DateTime> _months;

  // --- compact scaling (tidak pernah membesar dari baseline iPhone-ish) ---
  double _scale(BuildContext c) {
    final w = MediaQuery.of(c).size.width;
    final s = w / 390.0;
    return s < 1 ? s : 1;
  }

  double _sx(BuildContext c, double base) => base * _scale(c);

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
    _fmtMonth = DateFormat('MMMM', 'id_ID');
    _fmtYear = DateFormat('y', 'id_ID');

    _months = [
      DateTime(2025, 8, 1),
      DateTime(2025, 7, 1),
      DateTime(2025, 6, 1),
      DateTime(2025, 5, 1),
      DateTime(2025, 4, 1),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final s = _sx(context, 1);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'e-Statement',
          style:
              GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16 * s),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.help_outline)),
        ],
        // —— TabBar putih + underline biru seperti video
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(44 * s),
          child: Container(
            color: Colors.white,
            alignment: Alignment.centerLeft,
            child: TabBar(
              controller: _tabs,
              labelColor: const Color(0xFF4A90E2),
              unselectedLabelColor: AppColors.textPrimary,
              labelPadding: EdgeInsets.symmetric(horizontal: 18 * s),
              indicator: UnderlineTabIndicator(
                borderSide:
                    BorderSide(width: 3 * s, color: const Color(0xFF4A90E2)),
                insets: EdgeInsets.fromLTRB(16 * s, 0, 16 * s, 6 * s),
              ),
              labelStyle: GoogleFonts.inter(
                fontSize: 13 * s,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: GoogleFonts.inter(
                fontSize: 13 * s,
                fontWeight: FontWeight.w600,
              ),
              tabs: const [
                Tab(text: 'Rekening Ini'),
                Tab(text: 'Gabungan'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _tabContent(context, s), // Rekening Ini
          _tabContent(context, s), // Gabungan (konten sama untuk sekarang)
        ],
      ),
    );
  }

  // —— Konten utama tab
  Widget _tabContent(BuildContext context, double s) {
    final currentYear = _fmtYear.format(_months.first);

    return ListView(
      padding: EdgeInsets.fromLTRB(12 * s, 12 * s, 12 * s, 20 * s),
      children: [
        // Banner DOB (kuning)
        Container(
          padding: EdgeInsets.all(12 * s),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF6E5),
            borderRadius: BorderRadius.circular(10 * s),
            border: Border.all(color: const Color(0xFFFFE3B3)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lightbulb_outline, color: Color(0xFFF9A825)),
              SizedBox(width: 8 * s),
              Expanded(
                child: Text(
                  'Gunakan tanggal lahir Anda (DDMMYYYY) untuk membuka file e-statement.',
                  style: GoogleFonts.inter(
                    fontSize: 12 * s,
                    height: 1.25,
                    color: const Color(0xFF6A5E2E),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12 * s),

        // Chip filter (putih outline biru) — bisa di-scroll horizontal
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _chip(s, Icons.date_range, 'Atur Periode', onTap: () {}),
              SizedBox(width: 8 * s),
              _chip(s, Icons.credit_card, 'Untuk Visa Schengen', onTap: () {}),
              SizedBox(width: 8 * s),
              _chip(s, Icons.credit_card, 'Untuk Visa AS', onTap: () {}),
            ],
          ),
        ),

        SizedBox(height: 16 * s),

        // Tahun
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4 * s),
          child: Text(
            currentYear,
            style: GoogleFonts.inter(
              fontSize: 13 * s,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        SizedBox(height: 6 * s),

        // Baris bulan
        ..._months.map((m) => _monthRow(
              context,
              s,
              _fmtMonth.format(m).capitalize(),
            )),
      ],
    );
  }

  // Chip putih outline
  Widget _chip(double s, IconData icon, String text, {VoidCallback? onTap}) {
    return Material(
      color: Colors.white,
      shape: StadiumBorder(side: BorderSide(color: const Color(0xFFE0E6EF))),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 8 * s),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16 * s, color: const Color(0xFF4A90E2)),
              SizedBox(width: 6 * s),
              Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: 12 * s,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Satu baris bulan + tombol Excel/PDF
  Widget _monthRow(BuildContext context, double s, String month) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6 * s),
      padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 12 * s),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * s),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              month,
              style: GoogleFonts.inter(
                fontSize: 14 * s,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          _smallOutlineBtn(s, 'Excel', Icons.insert_drive_file_outlined, () {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Unduh Excel ($month)')));
          }),
          SizedBox(width: 8 * s),
          _smallOutlineBtn(s, 'PDF', Icons.picture_as_pdf_outlined, () {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Unduh PDF ($month)')));
          }),
        ],
      ),
    );
  }

  Widget _smallOutlineBtn(
    double s,
    String label,
    IconData icon,
    VoidCallback onTap,
  ) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16 * s, color: const Color(0xFF4A90E2)),
      label: Text(
        label,
        style: GoogleFonts.inter(
          color: const Color(0xFF4A90E2),
          fontWeight: FontWeight.w700,
          fontSize: 12 * s,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFFBFD6F7)),
        padding: EdgeInsets.symmetric(horizontal: 10 * s, vertical: 8 * s),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10 * s)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size(0, 0),
      ),
    );
  }
}

// helper sederhana
extension _Cap on String {
  String capitalize() =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
