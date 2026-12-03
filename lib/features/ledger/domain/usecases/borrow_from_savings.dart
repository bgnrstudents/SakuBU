import '../repositories/internal_debt_repository.dart';

class BorrowFromSavings {
  const BorrowFromSavings(this._repository);

  final InternalDebtRepository _repository;

  Future<int> call(int amount, {DateTime? now}) =>
      _repository.borrowFromSavings(amount, now: now);
}
