import '../repositories/daily_check_in_repository.dart';

class MarkNoSpendToday {
  const MarkNoSpendToday(this._repository);

  final DailyCheckInRepository _repository;

  Future<void> call({DateTime? now}) => _repository.markNoSpendToday(now: now);
}
