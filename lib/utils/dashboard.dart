import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:livin/utils/transfer_rupiah_screen.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'account_detail_screen.dart';
import 'splash.dart';

class LivinColors {
  // ============================================================
  // COLORS
  // ============================================================

  static const Color blue = Color(0xFF42A5E8);
  static const Color blueDark = Color(0xFF006EB6);
  static const Color blueText = Color(0xFF70B7E8);

  static const Color lightBlue = Color(0xFFEAF6FE);
  static const Color pageBlue = Color(0xFF8DCEF1);

  static const Color yellow = Color(0xFFFFC62B);

  static const Color text = Color(0xFF303238);
  static const Color greyText = Color(0xFF5F6267);
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _showBalance = false;
  int _selectedNav = 0;

  // ============================================================
  // ASSET HELPER
  // ============================================================

  Widget assetIcon(
    String path, {
    double size = 28,
    IconData? fallbackIcon,
    Color? fallbackColor,
  }) {
    return Image.asset(
      path,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, __, ___) {
        if (fallbackIcon == null) {
          return SizedBox(
            width: size,
            height: size,
          );
        }

        return Icon(
          fallbackIcon,
          size: size * 0.72,
          color: fallbackColor ?? LivinColors.blue,
        );
      },
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LivinColors.pageBlue,
      extendBody: false,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF40A7E9),
              Color(0xFF73B9E8),
              Color(0xFFB9DFF5),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(
              bottom: 20,
            ),
            child: Column(
              children: [
                // ==================================================
                // HEADER
                // ==================================================

                _header(),

                const SizedBox(height: 22),

                // ==================================================
                // REKENING
                // ==================================================

                _rekening(),

                const SizedBox(height: 16),

                // ==================================================
                // TRANSAKSI FAVORIT
                // ==================================================

                _transaksiFavorit(),

                const SizedBox(height: 16),

                // ==================================================
                // QUICK PICK
                // ==================================================

                _quickPick(),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _bottomNavigation(),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        28,
        14,
        0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ------------------------------------------------------
          // PROFILE
          // ------------------------------------------------------

          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              'PJ',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF34363A),
              ),
            ),
          ),

          const SizedBox(width: 10),

          // ------------------------------------------------------
          // NAME + POINT
          // ------------------------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'PT JEEVS INOVASI...',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'images/icons/Icon_Point.png',
                      width: 72,
                      height: 28,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (_, __, ___) {
                        return const SizedBox();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ------------------------------------------------------
          // EMAIL
          // ------------------------------------------------------

          _topIcon(
            MdiIcons.emailOutline,
            notification: true,
          ),

          // ------------------------------------------------------
          // SETTINGS
          // ------------------------------------------------------

          _topIcon(
            MdiIcons.cogOutline,
          ),

          // ------------------------------------------------------
          // LOGOUT
          // ------------------------------------------------------

          _topIcon(
            MdiIcons.logout,
            onTap: _logout,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TOP ICON
  // ============================================================

  Widget _topIcon(
    IconData icon, {
    bool notification = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: SizedBox(
        width: 36,
        height: 42,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
            if (notification)
              Positioned(
                top: 4,
                right: 6,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF1830),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // REKENING
  // ============================================================

  Widget _rekening() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // ======================================================
          // TITLE
          // ======================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              18,
              18,
              16,
              0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Rekening',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: LivinColors.text,
                    ),
                  ),
                ),

                // ------------------------------------------------
                // SALDO
                // ------------------------------------------------

                GestureDetector(
                  onTap: () {
                    setState(() {
                      _showBalance = !_showBalance;
                    });
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Saldo',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: LivinColors.blueText,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        _showBalance
                            ? MdiIcons.eyeOutline
                            : MdiIcons.eyeOffOutline,
                        size: 15,
                        color: LivinColors.blueText,
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                // ------------------------------------------------
                // ATUR
                // ------------------------------------------------

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Atur',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: LivinColors.blueText,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      MdiIcons.tune,
                      size: 14,
                      color: LivinColors.blueText,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ======================================================
          // ACCOUNT CATEGORIES
          // ======================================================

          _accountCategories(),

          // ======================================================
          // ACCOUNT CARD
          // ======================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              18,
              16,
              18,
              16,
            ),
            child: _accountCard(),
          ),

          // ======================================================
          // ALL PRODUCTS
          // ======================================================

          _allProducts(),
        ],
      ),
    );
  }

  // ============================================================
  // ACCOUNT CATEGORIES
  // ============================================================

  Widget _accountCategories() {
    final categories = <List<Object>>[
      [
        'images/icons/account_tabungan.png',
        'Tabungan',
        MdiIcons.walletOutline,
      ],
      [
        'images/icons/account_deposito.png',
        'Deposito',
        MdiIcons.piggyBankOutline,
      ],
      [
        'images/icons/account_kartu_kredit.png',
        'Kartu Kredit',
        MdiIcons.creditCardOutline,
      ],
      [
        'images/icons/account_pinjaman.png',
        'Pinjaman',
        MdiIcons.handCoin,
      ],
      [
        'images/icons/account_investasi.png',
        'Investasi',
        MdiIcons.chartLine,
      ],
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      child: Row(
        children: List.generate(
          categories.length,
          (index) {
            final selected = index == 0;

            return Expanded(
              child: SizedBox(
                height: 76,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ------------------------------------------------
                    // ICON
                    // ------------------------------------------------

                    SizedBox(
                      height: 32,
                      child: assetIcon(
                        categories[index][0] as String,
                        size: 30,
                        fallbackIcon: categories[index][2] as IconData,
                        fallbackColor:
                            selected ? LivinColors.blueDark : LivinColors.blue,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // ------------------------------------------------
                    // LABEL
                    // ------------------------------------------------

                    SizedBox(
                      height: 26,
                      child: Text(
                        categories[index][1] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 10.5,
                          height: 1.05,
                          color: LivinColors.greyText,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    // ------------------------------------------------
                    // ACTIVE INDICATOR
                    // ------------------------------------------------

                    if (selected)
                      Container(
                        height: 5,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 3,
                        ),
                        decoration: const BoxDecoration(
                          color: LivinColors.yellow,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // ACCOUNT CARD
  // ============================================================

  Widget _accountCard() {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AccountDetailScreen(),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          18,
          14,
          12,
          14,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFFE1E1E1),
          ),
        ),
        child: Row(
          children: [
            // ------------------------------------------------------
            // ACCOUNT NAME
            // ------------------------------------------------------

            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tabungan Mandiri',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3F4247),
                    ),
                  ),
                  // const SizedBox(height: 1),
                  _showBalance
                      ? Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Rp 103.047.471.245',
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF3F4247),
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.top,
                                child: Transform.translate(
                                  offset: const Offset(0, -4),
                                  child: Text(
                                    '00',
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF3F4247),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.visible,
                        )
                      : Text(
                          'Rp *****',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: const Color(0xFF3F4247),
                          ),
                        ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // ------------------------------------------------------
            // CARD IMAGE
            // ------------------------------------------------------

            SizedBox(
              width: 82,
              height: 48,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'images/debit-individu.png',
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (_, __, ___) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // ALL PRODUCTS
  // ============================================================

  Widget _allProducts() {
    return Container(
      height: 40,
      decoration: const BoxDecoration(
        color: Color(0xFFDDF0FC),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(15),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Row(
          children: [
            // ----------------------------------------------------
            // ICON
            // ----------------------------------------------------

            ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.asset(
                'images/icons/lsp.png',
                width: 20,
                height: 20,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                errorBuilder: (_, __, ___) {
                  return Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: LivinColors.blueDark,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Colors.white,
                      size: 10,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 10),

            // ----------------------------------------------------
            // TEXT
            // ----------------------------------------------------

            Expanded(
              child: Text(
                'Lihat Semua Produk',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: LivinColors.blueDark,
                ),
              ),
            ),

            // ----------------------------------------------------
            // ARROW
            // ----------------------------------------------------

            const Icon(
              Icons.arrow_forward,
              size: 15,
              color: LivinColors.blueDark,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // TRANSAKSI FAVORIT
  // ============================================================

  Widget _transaksiFavorit() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // ======================================================
          // HEADER
          // ======================================================

          Row(
            children: [
              Expanded(
                child: Text(
                  'Transaksi Favorit',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: LivinColors.text,
                  ),
                ),
              ),
              Text(
                'Atur',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: LivinColors.blueText,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                MdiIcons.tune,
                size: 14,
                color: LivinColors.blueText,
              ),
            ],
          ),

          const SizedBox(height: 18),

          // ======================================================
          // BARIS 1
          // ======================================================

          _favoriteRow([
            [
              'images/icons/transfer_rupiah.png',
              'Transfer\nRupiah',
            ],
            [
              'images/icons/bayar_va.png',
              'Bayar/VA',
            ],
            [
              'images/icons/topup.png',
              'Top-up',
            ],
            [
              'images/icons/emoney.png',
              'e-money',
            ],
            [
              'images/icons/setor_tarik.png',
              'Setor\nTarik',
            ],
          ]),

          const SizedBox(height: 14),

          // ======================================================
          // BARIS 2
          // ======================================================

          _favoriteRow([
            [
              'images/icons/transfer_valas.png',
              'Transfer\nValas',
            ],
            [
              'images/icons/tagih_uang.png',
              'Tagih\nUang',
            ],
            [
              'images/icons/qr_terima_transfer.png',
              'QR Terima\nTransfer',
            ],
            [
              'images/icons/investasi.png',
              'Investasi',
            ],
            [
              '',
              'Lihat\nSemua',
            ],
          ]),
        ],
      ),
    );
  }

  // ============================================================
  // FAVORITE ROW
  // ============================================================

  Widget _favoriteRow(
    List<List<String>> items,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              if (item[1].startsWith('Transfer\nRupiah')) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TransferRupiahScreen(),
                  ),
                );
              }
            },
            child: _favoriteItem(
              item[0],
              item[1],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ============================================================
  // FAVORITE FALLBACK ICON
  // ============================================================

  IconData _favoriteFallbackIcon(
    String asset,
  ) {
    switch (asset) {
      case 'images/icons/transfer_rupiah.png':
        return MdiIcons.bankTransfer;

      case 'images/icons/bayar_va.png':
        return MdiIcons.fileDocumentOutline;

      case 'images/icons/topup.png':
        return MdiIcons.plusBoxOutline;

      case 'images/icons/emoney.png':
        return MdiIcons.creditCardOutline;

      case 'images/icons/setor_tarik.png':
        return MdiIcons.cashMultiple;

      case 'images/icons/transfer_valas.png':
        return MdiIcons.currencyUsd;

      case 'images/icons/tagih_uang.png':
        return MdiIcons.messageAlertOutline;

      case 'images/icons/qr_terima_transfer.png':
        return MdiIcons.qrcode;

      case 'images/icons/investasi.png':
        return MdiIcons.chartTimelineVariant;

      default:
        return MdiIcons.dotsGrid;
    }
  }

  // ============================================================
  // FAVORITE ITEM
  // ============================================================

  Widget _favoriteItem(
    String asset,
    String label,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // --------------------------------------------------------
        // ICON CIRCLE
        // --------------------------------------------------------

        Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            color: LivinColors.lightBlue,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: asset.isNotEmpty
              ? assetIcon(
                  asset,
                  size: 40,
                  fallbackIcon: _favoriteFallbackIcon(asset),
                  fallbackColor: LivinColors.blue,
                )
              : Icon(
                  MdiIcons.dotsGrid,
                  size: 24,
                  color: LivinColors.blue,
                ),
        ),

        const SizedBox(height: 6),

        // --------------------------------------------------------
        // LABEL
        // --------------------------------------------------------

        SizedBox(
          height: 30,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 10.5,
              height: 1.15,
              color: LivinColors.greyText,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // QUICK PICK
  // ============================================================

  Widget _quickPick() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      padding: const EdgeInsets.fromLTRB(
        20,
        26,
        16,
        26,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              'Atur Quick Pick',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: LivinColors.text,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Image.asset(
            'images/file_bank.png',
            width: 108,
            height: 82,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
            errorBuilder: (_, __, ___) {
              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _bottomNavigation() {
    return SafeArea(
      top: false,
      child: Container(
        height: 82,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            _nav(
              0,
              'images/icons/nav_beranda.png',
              'Beranda',
              28,
            ),
            _nav(
              1,
              'images/icons/nav_food.png',
              "Livin' Food",
              28,
            ),
            _nav(
              2,
              'images/icons/nav_qris.png',
              '',
              58,
            ),
            _nav(
              3,
              'images/icons/nav_sukha.png',
              'Sukha',
              28,
            ),
            _nav(
              4,
              'images/icons/nav_loyalty.png',
              'Loyalty',
              28,
            ),
          ],
        ),
      ),
    );
  } // ============================================================
  // NAV FALLBACK
  // ============================================================

  IconData _navFallbackIcon(
    int index,
  ) {
    switch (index) {
      case 0:
        return MdiIcons.homeVariant;

      case 1:
        return MdiIcons.foodOutline;

      case 2:
        return MdiIcons.qrcodeScan;

      case 3:
        return MdiIcons.tagOutline;

      case 4:
        return MdiIcons.starCircleOutline;

      default:
        return MdiIcons.circleOutline;
    }
  }

  // ============================================================
  // NAV ITEM
  // ============================================================

  Widget _nav(
    int index,
    String asset,
    String label,
    double size,
  ) {
    final selected = _selectedNav == index;
    final isQris = index == 2;

    return Expanded(
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () {
          setState(() {
            _selectedNav = index;
          });
        },
        child: SizedBox(
          height: 82,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ======================================================
              // QRIS
              // ======================================================
              if (isQris)
                Transform.translate(
                  offset: const Offset(0, -6),
                  child: Image.asset(
                    'images/icons/nav_qris.png',
                    width: 70,
                    height: 70,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                )
              else
                SizedBox(
                  height: 42,
                  child: Center(
                    child: assetIcon(
                      asset,
                      size: size,
                      fallbackIcon: _navFallbackIcon(index),
                      fallbackColor: selected
                          ? LivinColors.blueDark
                          : LivinColors.greyText,
                    ),
                  ),
                ),

              // ======================================================
              // LABEL
              // QRIS TIDAK DIBERI LABEL
              // ======================================================
              if (!isQris)
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 11.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    color:
                        selected ? LivinColors.blueText : LivinColors.greyText,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  } // ============================================================
  // LOGOUT
  // ============================================================

  void _logout() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Ingin log out?',
                style: GoogleFonts.inter(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Pastikan semua aktivitas Anda sudah selesai.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: LivinColors.greyText,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SplashScreen(),
                      ),
                      (_) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: LivinColors.blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Log Out',
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}
