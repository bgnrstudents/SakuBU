import '../repositories/streak_rollover_repository.dart';

class EvaluatePastDays {
  const EvaluatePastDays(this._repository);

  final StreakRolloverRepository _repository;

  Future<void> call({DateTime? now}) => _repository.evaluatePastDays(now: now);
}
