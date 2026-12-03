int calculateSafeToSpendToday({
  required int operationalBalance,
  required DateTime endDate,
  required DateTime today,
}) {
  if (operationalBalance < 0) {
    throw ArgumentError.value(
      operationalBalance,
      'operationalBalance',
      'Must not be negative.',
    );
  }

  final todayDateOnly = DateTime(today.year, today.month, today.day);
  final remainingDays = endDate.difference(todayDateOnly).inDays + 1;
  final safeDays = remainingDays < 1 ? 1 : remainingDays;
  return operationalBalance ~/ safeDays;
}
