abstract interface class DailyCheckInRepository {
  Future<void> markNoSpendToday({DateTime? now});
}
