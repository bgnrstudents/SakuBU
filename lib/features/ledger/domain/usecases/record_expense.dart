import '../repositories/ledger_repository.dart';

class RecordExpense {
  const RecordExpense(this._repository);

  final LedgerRepository _repository;

  Future<int> call({
    required String walletType,
    required int amount,
    required String categoryTag,
    String? note,
    String? receiptPath,
    DateTime? now,
  }) => _repository.recordExpense(
    walletType: walletType,
    amount: amount,
    categoryTag: categoryTag,
    note: note,
    receiptPath: receiptPath,
    now: now,
  );
}
