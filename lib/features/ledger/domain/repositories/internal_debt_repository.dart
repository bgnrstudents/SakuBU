abstract interface class InternalDebtRepository {
  Future<int> borrowFromSavings(int amount, {DateTime? now});
}
