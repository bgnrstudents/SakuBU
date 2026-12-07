abstract interface class StreakRolloverRepository {
  Future<void> evaluatePastDays({DateTime? now});
}
