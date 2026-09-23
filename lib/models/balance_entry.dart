class BalanceEntry {
  final DateTime date;
  final double available;
  final double hold;
  final double current;
  final double ineffective;
  final double uncleared;

  const BalanceEntry({
    required this.date,
    required this.available,
    required this.hold,
    required this.current,
    required this.ineffective,
    required this.uncleared,
  });
}
