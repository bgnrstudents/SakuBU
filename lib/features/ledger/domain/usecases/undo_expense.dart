import '../repositories/ledger_repository.dart';

class UndoExpense {
  const UndoExpense(this._repository);

  final LedgerRepository _repository;

  Future<void> call(int transactionId, {DateTime? now}) =>
      _repository.undoExpense(transactionId, now: now);
}
