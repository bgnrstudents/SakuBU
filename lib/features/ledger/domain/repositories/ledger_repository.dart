abstract interface class LedgerRepository {
  Future<int> recordExpense({
    required String walletType,
    required int amount,
    required String categoryTag,
    String? note,
    String? receiptPath,
    DateTime? now,
  });

  Future<void> undoExpense(int transactionId, {DateTime? now});
}
