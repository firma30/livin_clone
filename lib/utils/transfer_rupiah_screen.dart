import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransferRupiahScreen extends StatefulWidget {
  const TransferRupiahScreen({super.key});

  @override
  State<TransferRupiahScreen> createState() => _TransferRupiahScreenState();
}

class _TransferRupiahScreenState extends State<TransferRupiahScreen> {
  static const Color _headerBlue = Color(0xFF66B2EB);
  static const Color _actionBlue = Color(0xFF0B6EF5);
  static const Color _linkBlue = Color(0xFF1479E8);
  static const Color _greyBg = Color(0xFFF2F2F3);
  static const Color _greyText = Color(0xFF8E8A93);

  final TextEditingController _searchC = TextEditingController();
  String _query = '';

  // ============================================================
  // DATA
  // ============================================================

  final List<String> _contacts = const [
    'ACHMAD AKBAR FIRDAUS',
    'ADE FITRIYANA',
    'ADEN SALAM IBRAHIM',
    'AKTA ADYURNA',
    'ANDI PRATAMA',
    'BAGAS SAPUTRA',
    'BUDI SANTOSO',
    'CITRA LESTARI',
    'DEWI ANGGRAINI',
    'DIMAS ARDIANSYAH',
  ];

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, 1);
    }
    return parts[0].substring(0, 1) + parts[1].substring(0, 1);
  }

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: _headerBlue,
      body: Stack(
        children: [
          Column(
            children: [
              _header(),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(26),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(26),
                    ),
                    child: _body(bottomInset),
                  ),
                ),
              ),
            ],
          ),

          // ======================================================
          // TOMBOL BAWAH
          // ======================================================

          Positioned(
            left: 17,
            right: 17,
            bottom: 14 + bottomInset,
            child: _newRecipientButton(),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _header() {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 124,
        child: Stack(
          children: [
            // ----------------------------------------------------
            // BACK
            // ----------------------------------------------------

            Positioned(
              left: 8,
              top: 14,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),

            // ----------------------------------------------------
            // TRANSFER TERJADWAL
            // ----------------------------------------------------

            Positioned(
              right: 0,
              top: 20,
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F3FD),
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(18),
                  ),
                  border: Border.all(
                    color: const Color(0xFFCFE6F8),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.edit_calendar_outlined,
                      size: 20,
                      color: _linkBlue,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Transfer Terjadwal',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _linkBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ----------------------------------------------------
            // TITLE
            // ----------------------------------------------------

            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: Text(
                'Transfer Rupiah',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BODY
  // ============================================================

  Widget _body(double bottomInset) {
    final filtered = _contacts
        .where((e) => e.toLowerCase().contains(_query.toLowerCase()))
        .toList()
      ..sort();

    final children = <Widget>[];
    String? currentLetter;

    for (final name in filtered) {
      final letter = name.substring(0, 1);

      if (letter != currentLetter) {
        currentLetter = letter;
        children.add(_letterHeader(letter));
      }

      children.add(_contactItem(name));
    }

    return ListView(
      padding: EdgeInsets.fromLTRB(17, 16, 17, 100 + bottomInset),
      children: [
        // ======================================================
        // SEARCH
        // ======================================================

        _searchField(),

        const SizedBox(height: 40),

        // ======================================================
        // TAMBAH FAVORIT
        // ======================================================

        _addFavorite(),

        const SizedBox(height: 30),

        // ======================================================
        // DAFTAR TRANSFER
        // ======================================================

        Row(
          children: [
            Expanded(
              child: Text(
                'Daftar Transfer',
                style: GoogleFonts.inter(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFA9A5AE),
                ),
              ),
            ),
            Text(
              'Atur',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: _linkBlue,
              ),
            ),
          ],
        ),

        const SizedBox(height: 22),

        // ======================================================
        // CHIP REKENING LAIN
        // ======================================================

        Row(
          children: [
            Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _greyBg,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                'Rekening Lain',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: _greyText,
                ),
              ),
            ),
            const Expanded(
              child: Divider(
                height: 1,
                thickness: 2,
                color: Color(0xFFF2F2F3),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        ...children,
      ],
    );
  }

  // ============================================================
  // SEARCH FIELD
  // ============================================================

  Widget _searchField() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: const Color(0xFFE6E6E8),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 24,
            color: Color(0xFF6F6F75),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: TextField(
              controller: _searchC,
              onChanged: (v) => setState(() => _query = v),
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF303238),
              ),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Cari no. rekening atau nama tujuan transfer',
                hintStyle: GoogleFonts.inter(
                  fontSize: 14,
                  color: const Color(0xFF8E8E93),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TAMBAH FAVORIT
  // ============================================================

  Widget _addFavorite() {
    return Align(
      alignment: Alignment.centerLeft,
      child: SizedBox(
        width: 84,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: const BoxDecoration(
                color: _greyBg,
                shape: BoxShape.circle,
              ),
              child: const Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.star_border_rounded,
                    size: 30,
                    color: _linkBlue,
                  ),
                  Positioned(
                    left: 21,
                    bottom: 19,
                    child: Icon(
                      Icons.add,
                      size: 12,
                      color: _linkBlue,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tambah Favorit',
              maxLines: 1,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                color: _linkBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // LETTER HEADER
  // ============================================================

  Widget _letterHeader(String letter) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 8, 0, 6),
      child: Text(
        letter,
        style: GoogleFonts.inter(
          fontSize: 16,
          color: _greyText,
        ),
      ),
    );
  }

  // ============================================================
  // CONTACT ITEM
  // ============================================================

  Widget _contactItem(String name) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.fromLTRB(9, 9, 0, 9),
        child: Row(
          children: [
            Container(
              width: 51,
              height: 51,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: _greyBg,
                shape: BoxShape.circle,
              ),
              child: Text(
                _initials(name),
                style: GoogleFonts.inter(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF6B6B70),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BUTTON TRANSFER KE PENERIMA BARU
  // ============================================================

  Widget _newRecipientButton() {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: _actionBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_circle_outline,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              'Transfer ke Penerima Baru',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
