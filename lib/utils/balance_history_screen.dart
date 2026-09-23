import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:livin/models/data/balance_history_data.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import '../models/balance_entry.dart';

class BalanceHistoryScreen extends StatefulWidget {
  const BalanceHistoryScreen({super.key});

  @override
  State<BalanceHistoryScreen> createState() => _BalanceHistoryScreenState();
}

class _BalanceHistoryScreenState extends State<BalanceHistoryScreen> {
  final _fmtDate = DateFormat('dd MMM yyyy');
  final _fmtMoney = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'IDR ',
    decimalDigits: 2,
  );

  String _query = '';
  bool _latestFirst = true;

  @override
  Widget build(BuildContext context) {
    final entries = [...kBalanceEntries]..sort(
      (a, b) =>
          _latestFirst ? b.date.compareTo(a.date) : a.date.compareTo(b.date),
    );
    final filtered =
        entries.where((e) {
          final d = _fmtDate.format(e.date).toLowerCase();
          return d.contains(_query.toLowerCase());
        }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Balance History'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip:
                _latestFirst
                    ? 'Urut: Terbaru → Terlama'
                    : 'Urut: Terlama → Terbaru',
            icon: Icon(
              _latestFirst
                  ? MdiIcons.sortClockDescendingOutline
                  : MdiIcons.sortClockAscendingOutline,
            ),
            onPressed: () => setState(() => _latestFirst = !_latestFirst),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummaryCard(context),
          const SizedBox(height: 12),
          _buildSearchBar(),
          const SizedBox(height: 8),
          _buildTable(filtered),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AMOEBA BIO SINTESA',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: const [
                _ChipInfo(
                  icon: Icons.confirmation_number,
                  label: 'Acct No.',
                  value: '1300002205832',
                ),
                _ChipInfo(
                  icon: Icons.account_balance,
                  label: 'Type',
                  value: 'Saving Account',
                ),
                _ChipInfo(icon: Icons.flag, label: 'Currency', value: 'IDR'),
                _ChipInfo(
                  icon: Icons.check_circle,
                  label: 'Status',
                  value: 'Aktif',
                ),
                _ChipInfo(
                  icon: Icons.apartment,
                  label: 'Branch',
                  value: 'KCP Bdg Siliwangi',
                ),
                _ChipInfo(
                  icon: Icons.business_center,
                  label: 'Company',
                  value: 'AMBE001',
                ),
                _ChipInfo(
                  icon: Icons.leaderboard,
                  label: 'Hierarchy',
                  value: 'Level 01',
                ),
                _ChipInfo(
                  icon: Icons.calendar_month,
                  label: 'Range',
                  value: '01–14 Aug 2025',
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(MdiIcons.cash, size: 20, color: Colors.blue[700]),
                const SizedBox(width: 6),
                Text(
                  'Total Asset Amount: ',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  _fmtMoney.format(60345813948.05),
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Cari tanggal (mis. 08 Aug 2025)',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        isDense: true,
      ),
      onChanged: (v) => setState(() => _query = v),
    );
  }

  Widget _buildTable(List<BalanceEntry> data) {
    // DataTable dengan scroll horizontal untuk layar kecil
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingTextStyle: GoogleFonts.inter(fontWeight: FontWeight.w700),
        columns: const [
          DataColumn(label: Text('Date')),
          DataColumn(label: Text('Available Balance')),
          DataColumn(label: Text('Hold Amount')),
          DataColumn(label: Text('Current Balance')),
          DataColumn(label: Text('Ineffective')),
          DataColumn(label: Text('Uncleared')),
        ],
        rows:
            data
                .map(
                  (e) => DataRow(
                    cells: [
                      DataCell(Text(_fmtDate.format(e.date))),
                      DataCell(Text(_fmtMoney.format(e.available))),
                      DataCell(Text(_fmtMoney.format(e.hold))),
                      DataCell(Text(_fmtMoney.format(e.current))),
                      DataCell(Text(_fmtMoney.format(e.ineffective))),
                      DataCell(Text(_fmtMoney.format(e.uncleared))),
                    ],
                  ),
                )
                .toList(),
      ),
    );
  }
}

class _ChipInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ChipInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text('$label: $value'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
