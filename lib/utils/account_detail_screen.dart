// ignore_for_file: deprecated_member_use, unused_local_variable, unused_element

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../utils/colors.dart';
import 'estatement_screen.dart';

class LivinTokens {
  static const blue = Color(0xFF4A90E2);
  static const blueDark = Color(0xFF2F6BCD);
  static const blueSoft = Color(0xFFE9F2FF);
  static const card = Color(0xFFF7F9FC);
}

class AccountDetailScreen extends StatefulWidget {
  const AccountDetailScreen({
    super.key,
    this.accountName = 'Tabungan Mandiri',
    this.accountNumber = '1300002205832',
    this.balance = 17621482529.00,
    this.profileAsset = 'images/debit-individu.png',
  });

  final String accountName;
  final String accountNumber;
  final double balance;
  final String profileAsset;

  @override
  State<AccountDetailScreen> createState() => _AccountDetailScreenState();
}

class _AccountDetailScreenState extends State<AccountDetailScreen>
    with SingleTickerProviderStateMixin {
  double _scale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 390.0;
    return scale < 1.0 ? scale : 1.0;
  }

  /*
   * Format saldo utama: bagian rupiah normal,
   * bagian desimal (2 digit terakhir) dibuat kecil & naik ke atas
   * seperti "Rp 100.000⁰⁰".
   */
  Widget _buildBalanceText(double balance, double scale) {
    final formatted = _fmtMoney.format(balance);
    final parts = formatted.split(',');
    final mainPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '00';

    return Text.rich(
      TextSpan(
        style: GoogleFonts.roboto(
          fontSize: 23 * scale,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.1,
        ),
        children: [
          TextSpan(
            text: mainPart,
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.top,
            child: Text(
              decimalPart,
              style: GoogleFonts.roboto(
                fontSize: 12 * scale,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _sx(BuildContext context, double value) {
    return value * _scale(context);
  }

  double _horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= 900) return 22;
    if (width >= 600) return 18;

    return 14;
  }

  late NumberFormat _fmtMoney;
  // late NumberFormat _fmtMoneyShort;
  late DateFormat _fmtDay;

  final List<String> _months = const [
    'Juli',
    'Agustus',
    'September',
  ];

  late final TabController _tabController;

  int _selectedMonthIndex = 2;
  String _searchQuery = '';

  final GlobalKey<ScaffoldMessengerState> _scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  /*
   * Data transaksi tetap menggunakan struktur sebelumnya.
   */
  late List<_Txn> _transactions;

  @override
  void initState() {
    super.initState();

    _fmtMoney = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 2,
    );

    // _fmtMoneyShort = NumberFormat.currency(
    //   locale: 'id_ID',
    //   symbol: 'IDR ',
    //   decimalDigits: 0,
    // );

    _fmtDay = DateFormat('d MMM yyyy');

    _tabController = TabController(
      length: _months.length,
      vsync: this,
      initialIndex: 2,
    );

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging && mounted) {
        setState(() {
          _selectedMonthIndex = _tabController.index;
        });
      }
    });

    _transactions = _buildTransactions();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildTransactionAmount(
    double amount,
    double scale,
    bool isIncome,
  ) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: '',
      decimalDigits: 2,
    );

    final formatted = formatter.format(amount.abs());
    final parts = formatted.split(',');

    final mainPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '00';
    final amountColor =
        isIncome ? const Color(0xFF00A651) : AppColors.textPrimary;
    final sign = isIncome ? '+' : '-';

    return Text.rich(
      TextSpan(
        style: GoogleFonts.roboto(
          fontSize: 17 * scale,
          fontWeight: FontWeight.w700,
          color: amountColor,
        ),
        children: [
          TextSpan(
            text: '$sign Rp $mainPart',
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.top,
            child: Transform.translate(
              offset: Offset(0, -1 * scale),
              child: Text(
                decimalPart,
                style: GoogleFonts.roboto(
                  fontSize: 10 * scale,
                  fontWeight: FontWeight.w700,
                  color: amountColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Data transaksi.
   *
   * Ditambahkan 1 transaksi pada tanggal 14 Agustus 2025
   * agar sesuai dengan screenshot referensi.
   */
  List<_Txn> _buildTransactions() {
    final transactions = <_Txn>[
      // ============================================================
      // JULI 2026 - TOTAL TRANSAKSI MASUK Rp17.000.000.000
      // ============================================================
      _Txn(
        date: DateTime(2026, 7, 29, 10, 15),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF JULI 001',
        ref: 'JULI260729001',
        icon: MdiIcons.transferRight,
        amount: 5000000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 7, 23, 13, 40),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF JULI 002',
        ref: 'JULI260723002',
        icon: MdiIcons.transferRight,
        amount: 4000000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 7, 15, 9, 30),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF JULI 003',
        ref: 'JULI260715003',
        icon: MdiIcons.transferRight,
        amount: 3000000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 7, 4, 11, 5),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF JULI 004',
        ref: 'JULI260704004',
        icon: MdiIcons.transferRight,
        amount: 5000000000,
        isIncome: true,
      ),

      // ============================================================
      // AGUSTUS 2026 - TOTAL TRANSAKSI MASUK Rp17.000.000.000
      // ============================================================
      _Txn(
        date: DateTime(2026, 8, 28, 10, 20),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF AGUSTUS 001',
        ref: 'AGT260828001',
        icon: MdiIcons.transferRight,
        amount: 6000000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 8, 19, 14, 10),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF AGUSTUS 002',
        ref: 'AGT260819002',
        icon: MdiIcons.transferRight,
        amount: 4000000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 8, 11, 9, 45),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF AGUSTUS 003',
        ref: 'AGT260811003',
        icon: MdiIcons.transferRight,
        amount: 3000000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 8, 3, 15, 25),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF AGUSTUS 004',
        ref: 'AGT260803004',
        icon: MdiIcons.transferRight,
        amount: 4000000000,
        isIncome: true,
      ),

      // ============================================================
      // SEPTEMBER 2026 - TRANSAKSI MASUK Rp1-2 JUTA
      // ============================================================
      _Txn(
        date: DateTime(2026, 9, 8, 10, 20),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF SEPTEMBER 001',
        ref: 'SEP260908001',
        icon: MdiIcons.transferRight,
        amount: 2000000,
        isIncome: true,
      ),
      _Txn(
        date: DateTime(2026, 9, 5, 14, 10),
        title: 'Transfer Rupiah',
        subtitle: 'Transfer dana masuk\n'
            'Transfer dari BANK MANDIRI\n'
            'REF SEPTEMBER 002',
        ref: 'SEP260905002',
        icon: MdiIcons.transferRight,
        amount: 1000000,
        isIncome: true,
      ),
    ];

    transactions.sort(
      (a, b) => b.date.compareTo(a.date),
    );

    return transactions;
  }

  void _showToast(String message) {
    _scaffoldKey.currentState?.clearSnackBars();

    _scaffoldKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _copyAccountNumber() async {
    await Clipboard.setData(
      ClipboardData(
        text: widget.accountNumber,
      ),
    );

    _showToast('Nomor rekening disalin');
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final scale = _scale(context);
    final horizontalPadding = _horizontalPadding(context);

    final selectedMonth = 7 + _selectedMonthIndex;

    final filteredTransactions = _transactions
        .where(
          (transaction) =>
              transaction.date.year == 2026 &&
              transaction.date.month == selectedMonth,
        )
        .where(
          (transaction) =>
              _searchQuery.isEmpty ||
              transaction.title.toLowerCase().contains(_searchQuery) ||
              transaction.subtitle.toLowerCase().contains(_searchQuery),
        )
        .toList();

    filteredTransactions.sort(
      (a, b) => b.date.compareTo(a.date),
    );

    final Map<DateTime, List<_Txn>> groupedTransactions = {};

    for (final transaction in filteredTransactions) {
      final date = DateTime(
        transaction.date.year,
        transaction.date.month,
        transaction.date.day,
      );

      groupedTransactions.putIfAbsent(date, () => []).add(transaction);
    }

    final groupedDates = groupedTransactions.keys.toList();

    groupedDates.sort(
      (a, b) => b.compareTo(a),
    );

    /*
     * Ini yang mengatur posisi awal Transaction Sheet.
     *
     * 66 = tambahan jarak bawah header.
     * Jika ingin sheet turun lagi:
     * 66 -> 72
     * Jika ingin sheet naik:
     * 66 -> 60
     */
    final headerHeight = MediaQuery.of(context).size.height * 0.52;

    return ScaffoldMessenger(
      key: _scaffoldKey,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: MediaQuery(
          data: mediaQuery.copyWith(
            textScaleFactor: 1.0,
          ),
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: headerHeight,
                  child: _buildBlueHeader(
                    context,
                    horizontalPadding,
                  ),
                ),
                NotificationListener<OverscrollIndicatorNotification>(
                  onNotification: (notification) {
                    notification.disallowIndicator();
                    return true;
                  },
                  child: RefreshIndicator(
                    onRefresh: () async {
                      await Future.delayed(
                        const Duration(
                          milliseconds: 500,
                        ),
                      );

                      _showToast('Terbarui');
                    },
                    child: CustomScrollView(
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      slivers: [
                        SliverToBoxAdapter(
                          child: SizedBox(
                            height: headerHeight,
                          ),
                        ),
                        SliverPersistentHeader(
                          pinned: true,
                          delegate: _TransactionHeaderDelegate(
                            scale: scale,
                            tabController: _tabController,
                            months: _months,
                            onOpenStatement: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const EStatementScreen(),
                                ),
                              );
                            },
                            onSearch: () async {
                              final query = await showSearch<String?>(
                                context: context,
                                delegate: _TransactionSearchDelegate(
                                  initialQuery: _searchQuery,
                                ),
                              );

                              if (query != null) {
                                setState(() {
                                  _searchQuery = query.toLowerCase();
                                });
                              }
                            },
                          ),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              if (index >= groupedDates.length) {
                                return const SizedBox(
                                  height: 120,
                                );
                              }

                              final date = groupedDates[index];
                              final transactions = groupedTransactions[date]!;

                              return Container(
                                color: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  horizontal: _sx(context, 14),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    top: _sx(context, 14),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _fmtDay.format(date),
                                        style: GoogleFonts.roboto(
                                          fontSize: _sx(context, 11),
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF697386),
                                          height: 1.1,
                                        ),
                                      ),
                                      SizedBox(
                                        height: _sx(context, 2),
                                      ),
                                      ...transactions.map(
                                        (transaction) => _buildTransactionTile(
                                          context,
                                          transaction,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            childCount: groupedDates.length + 2,
                          ),
                        ),
                        // Pastikan area transaksi tetap putih sampai dasar layar
                        // meskipun jumlah transaksi yang tampil sedikit.
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Container(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _calculateBlueHeaderHeight(
    BuildContext context,
  ) {
    final scale = _scale(context);
    final statusBar = MediaQuery.of(context).padding.top;

    /*
     * Tinggi ini sengaja tidak terlalu besar
     * agar posisi sheet tetap responsif.
     */
    return statusBar +
        _sx(context, 44) +
        _sx(context, 42) +
        _sx(context, 6) +
        _sx(context, 17) +
        _sx(context, 14) +
        _sx(context, 7) +
        _sx(context, 26) +
        _sx(context, 13) +
        _sx(context, 58) +
        _sx(context, 28) +
        _sx(context, 12);
  }

  Widget _buildBlueHeader(
    BuildContext context,
    double horizontalPadding,
  ) {
    final scale = _scale(context);

    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'images/bgbiruliv.png',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,

                /*
                 * Jarak bagian atas.
                 */
                8 * scale,
                horizontalPadding,

                /*
                 * Jarak bawah header.
                 */
                18 * scale,
              ),
              child: Column(
                children: [
                  /*
                   * TOP BAR
                   */
                  SizedBox(
                    height: 42 * scale,
                    child: Row(
                      children: [
                        _buildTopIconButton(
                          context,
                          icon: Icons.arrow_back,
                          onTap: () {
                            Navigator.of(context).maybePop();
                          },
                        ),
                        const Spacer(),
                        _buildTopIconButton(
                          context,
                          icon: Icons.info_outline,
                          onTap: _showAccountInfo,
                        ),
                        _buildTopIconButton(
                          context,
                          icon: Icons.settings_outlined,
                          onTap: _showSettings,
                        ),
                      ],
                    ),
                  ),

                  /*
                   * Jarak icon top bar -> kartu rekening.
                   *
                   * Jika ingin lebih renggang:
                   * tambahkan SizedBox 4-8 px di sini.
                   */
                  _ProfileImage(
                    imageProvider: AssetImage(
                      widget.profileAsset,
                    ),
                    height: 52 * scale,
                    aspectRatio: 62 / 42,
                    borderWidth: 0,
                    radius: 5,
                  ),

                  /*
                   * Gambar -> nama rekening
                   */
                  SizedBox(
                    height: 10 * scale,
                  ),
                  Text(
                    widget.accountName,
                    style: GoogleFonts.roboto(
                      fontSize: 17 * scale,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.15,
                    ),
                  ),

                  /*
                   * Nomor rekening
                   */
                  SizedBox(
                    height: 10 * scale,
                  ),
                  GestureDetector(
                    onTap: _copyAccountNumber,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.accountNumber,
                          style: GoogleFonts.roboto(
                            fontSize: 14 * scale,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                        SizedBox(
                          width: 10 * scale,
                        ),
                        Icon(
                          Icons.copy_outlined,
                          size: 13 * scale,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),

                  /*
                   * Nomor rekening -> saldo
                   */
                  SizedBox(
                    height: 15 * scale,
                  ),
                  GestureDetector(
                    onLongPress: () {
                      _showToast(
                        'Saldo: ${_fmtMoney.format(widget.balance)}',
                      );
                    },
                    child: _buildBalanceText(
                      widget.balance,
                      scale,
                    ),
                  ),

                  /*
                   * Saldo -> icon menu
                   */
                  SizedBox(
                    height: 45 * scale,
                  ),
                  _buildActionButtons(
                    context,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
  ) {
    final scale = _scale(context);

    final iconSize = (58 * scale).clamp(
      52.0,
      60.0,
    );

    Widget actionButton({
      required String asset,
      required String label,
      required VoidCallback onTap,
    }) {
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: iconSize,
                height: iconSize,
                child: Image.asset(
                  asset,
                  fit: BoxFit.contain,
                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.white,
                      size: 24 * scale,
                    );
                  },
                ),
              ),

              /*
               * Icon -> label
               */
              SizedBox(
                height: 7 * scale,
              ),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontSize: 9.5 * scale,
                  fontWeight: FontWeight.w400,
                  height: 1.15,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        actionButton(
          asset: 'images/icons/transfer_rupiah.png',
          label: 'Transfer\nRupiah',
          onTap: () {
            _showToast('Transfer Rupiah');
          },
        ),
        const SizedBox(width: 0.04),
        actionButton(
          asset: 'images/icons/bayar_va.png',
          label: 'Bayar/VA',
          onTap: () {
            _showToast('Bayar / VA');
          },
        ),
        const SizedBox(width: 0.04),
        actionButton(
          asset: 'images/icons/top_up.png',
          label: 'Top-up',
          onTap: () {
            _showToast('Top-up');
          },
        ),
        const SizedBox(width: 0.04),
        actionButton(
          asset: 'images/icons/kartu_fisik_virtual.png',
          label: 'Kartu Fisik/\nVirtual',
          onTap: () {
            _showToast('Kartu Fisik / Virtual');
          },
        ),
      ],
    );
  }

  Widget _buildTopIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final scale = _scale(context);

    return SizedBox(
      width: 36 * scale,
      height: 36 * scale,
      child: IconButton(
        onPressed: onTap,
        icon: Icon(
          icon,
          size: 18 * scale,
          color: Colors.white,
        ),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        splashRadius: 20 * scale,
      ),
    );
  }

  // Widget _buildBackgroundCircle(
  //   double diameter,
  // ) {
  //   return Container(
  //     width: diameter,
  //     height: diameter,
  //     decoration: BoxDecoration(
  //       shape: BoxShape.circle,
  //       color: Colors.white.withOpacity(.12),
  //     ),
  //   );
  // }

  Widget _buildTransactionTile(
    BuildContext context,
    _Txn transaction,
  ) {
    final scale = _scale(context);

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 10 * scale,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE8EBF0),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*
           * ICON TRANSAKSI
           */
          SizedBox(
            width: 38 * scale,
            child: Padding(
              padding: EdgeInsets.only(
                top: 2 * scale,
              ),
              child: Image.asset(
                'images/transfer_rupiah.png',
                width: 28 * scale,
                height: 28 * scale,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          SizedBox(
            width: 4 * scale,
          ),

          /*
           * TITLE + DESCRIPTION
           */
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    fontSize: 14 * scale,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.15,
                  ),
                ),
                SizedBox(
                  height: 3 * scale,
                ),
                Text(
                  transaction.subtitle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    fontSize: 10 * scale,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 6 * scale,
          ),

          /*
           * NOMINAL
           */
          Padding(
            padding: EdgeInsets.only(
              top: 1 * scale,
            ),
            child: _buildTransactionAmount(
              transaction.amount,
              scale,
              transaction.isIncome,
            ),
          ),
        ],
      ),
    );
  }

  void _showAccountInfo() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            16,
            8,
            16,
            16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ProfileImage(
                imageProvider: AssetImage(
                  widget.profileAsset,
                ),
                height: 56,
                aspectRatio: 62 / 42,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                widget.accountName,
                style: GoogleFonts.roboto(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              GestureDetector(
                onTap: _copyAccountNumber,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.accountNumber,
                      style: GoogleFonts.roboto(
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    const Icon(
                      Icons.copy,
                      size: 16,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _copyAccountNumber,
                      icon: const Icon(
                        Icons.copy,
                      ),
                      label: const Text(
                        'Salin',
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showToast(
                          'Bagikan',
                        );
                      },
                      icon: const Icon(
                        Icons.ios_share,
                      ),
                      label: const Text(
                        'Bagikan',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 8,
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSettings() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.lock_outline,
                ),
                title: const Text(
                  'Atur keamanan',
                ),
                onTap: () {
                  Navigator.pop(
                    context,
                  );

                  _showToast(
                    'Atur keamanan',
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.credit_card_outlined,
                ),
                title: const Text(
                  'Kelola kartu',
                ),
                onTap: () {
                  Navigator.pop(
                    context,
                  );

                  _showToast(
                    'Kelola kartu',
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.info_outline,
                ),
                title: const Text(
                  'Syarat & Ketentuan',
                ),
                onTap: () {
                  Navigator.pop(
                    context,
                  );

                  _showToast(
                    'Syarat & Ketentuan',
                  );
                },
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        );
      },
    );
  }
}

/* ============================================================
 * TRANSACTION HEADER
 * ============================================================
 */

class _TransactionHeaderDelegate extends SliverPersistentHeaderDelegate {
  _TransactionHeaderDelegate({
    required this.scale,
    required this.tabController,
    required this.months,
    required this.onOpenStatement,
    required this.onSearch,
  });

  final double scale;
  final TabController tabController;
  final List<String> months;
  final VoidCallback onOpenStatement;
  final VoidCallback onSearch;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  double get _height => (9 + 4 + 9 + 33 + 50 + 1) * scale;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final currentScale = MediaQuery.of(context).size.width / 390.0;

    final s = currentScale < 1.0 ? currentScale : 1.0;

    return Material(
      color: Colors.transparent,
      elevation: overlapsContent ? 1 : 0,
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(
              16 * s,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.06),
              blurRadius: 12,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: Column(
          children: [
            /*
             * HANDLE
             */
            SizedBox(
              height: 9 * s,
            ),
            Container(
              width: 38 * s,
              height: 4 * s,
              decoration: BoxDecoration(
                color: const Color(
                  0xFF666666,
                ),
                borderRadius: BorderRadius.circular(
                  100,
                ),
              ),
            ),

            /*
             * TITLE ROW
             */
            Padding(
              padding: EdgeInsets.fromLTRB(
                14 * s,
                9 * s,
                14 * s,
                0,
              ),
              child: Row(
                children: [
                  Text(
                    'Transaksi',
                    style: GoogleFonts.roboto(
                      fontSize: 14 * s,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.15,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: onOpenStatement,
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'e-Statement',
                          style: GoogleFonts.roboto(
                            fontSize: 11 * s,
                            fontWeight: FontWeight.w500,
                            color: const Color(
                              0xFF0787F0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /*
             * TITLE -> TAB
             */
            SizedBox(
              height: 5 * s,
            ),

            /*
             * MONTH TAB
             */
            SizedBox(
              height: 50 * s,
              child: Row(
                children: [
                  Expanded(
                    child: TabBar(
                      controller: tabController,
                      isScrollable: true,
                      padding: EdgeInsets.zero,
                      labelPadding: EdgeInsets.symmetric(
                        horizontal: 20 * s,
                      ),
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(
                          width: 2.2 * s,
                          color: const Color(
                            0xFF0787F0,
                          ),
                        ),
                        insets: EdgeInsets.fromLTRB(
                          8 * s,
                          0,
                          8 * s,
                          0,
                        ),
                      ),
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      labelColor: const Color(
                        0xFF20242A,
                      ),
                      unselectedLabelColor: const Color(
                        0xFF20242A,
                      ),
                      labelStyle: GoogleFonts.roboto(
                        fontSize: 14 * s,
                        fontWeight: FontWeight.w600,
                      ),
                      unselectedLabelStyle: GoogleFonts.roboto(
                        fontSize: 14 * s,
                        fontWeight: FontWeight.w400,
                      ),
                      tabs: months
                          .map(
                            (month) => Tab(
                              text: month,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  SizedBox(
                    width: 8 * s,
                  ),

                  /*
                   * GARIS PEMISAH
                   */
                  Container(
                    width: 1,
                    height: 25 * s,
                    color: const Color(
                      0xFFE3E7EC,
                    ),
                  ),

                  /*
                   * ICON CUSTOMER SERVICE
                   */
                  SizedBox(
                    width: 40 * s,
                    height: 50 * s,
                    child: IconButton(
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      splashRadius: 18 * s,
                      icon: Image.asset(
                        'images/icons/head.png',
                        width: 22 * s,
                        height: 22 * s,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  /*
                   * SEARCH
                   */
                  SizedBox(
                    width: 40 * s,
                    height: 50 * s,
                    child: IconButton(
                      onPressed: onSearch,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      splashRadius: 18 * s,
                      icon: Icon(
                        Icons.search,
                        size: 22 * s,
                        color: const Color(
                          0xFF20242A,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 1,
              color: const Color(
                0xFFE8EBF0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(
    covariant _TransactionHeaderDelegate oldDelegate,
  ) {
    return oldDelegate.scale != scale ||
        oldDelegate.tabController != tabController ||
        oldDelegate.months != months;
  }
}

/* ============================================================
 * PROFILE IMAGE
 * ============================================================
 */

class _ProfileImage extends StatelessWidget {
  const _ProfileImage({
    required this.imageProvider,
    this.height = 36,
    this.aspectRatio = 1.6,
    this.borderWidth = 2,
    this.radius = 8,
  });

  final ImageProvider imageProvider;
  final double height;
  final double aspectRatio;
  final double borderWidth;
  final double radius;

  @override
  Widget build(
    BuildContext context,
  ) {
    final width = height * aspectRatio;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          radius,
        ),
        border: Border.all(
          color: Colors.white,
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.18),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

/* ============================================================
 * TRANSACTION MODEL
 * ============================================================
 */

class _Txn {
  final DateTime date;
  final String title;
  final String subtitle;
  final String ref;
  final IconData icon;
  final double amount;
  final bool isIncome;

  _Txn({
    required this.date,
    required this.title,
    required this.subtitle,
    required this.ref,
    required this.icon,
    required this.amount,
    required this.isIncome,
  });
}

/* ============================================================
 * SEARCH
 * ============================================================
 */

class _TransactionSearchDelegate extends SearchDelegate<String?> {
  _TransactionSearchDelegate({
    String initialQuery = '',
  }) {
    query = initialQuery;
  }

  @override
  String? get searchFieldLabel => 'Cari transaksi, ref, dll';

  @override
  List<Widget>? buildActions(
    BuildContext context,
  ) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(
            Icons.clear,
          ),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(
    BuildContext context,
  ) {
    return IconButton(
      icon: const Icon(
        Icons.arrow_back,
      ),
      onPressed: () {
        close(
          context,
          null,
        );
      },
    );
  }

  @override
  Widget buildResults(
    BuildContext context,
  ) {
    close(
      context,
      query,
    );

    return const SizedBox.shrink();
  }

  @override
  Widget buildSuggestions(
    BuildContext context,
  ) {
    return const SizedBox.shrink();
  }
}
