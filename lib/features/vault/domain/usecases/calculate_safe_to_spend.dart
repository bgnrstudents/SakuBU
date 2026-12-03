import '../repositories/vault_repository.dart';

class CalculateSafeToSpend {
  const CalculateSafeToSpend(this._repository);

  final VaultRepository _repository;

  Future<int> call({DateTime? today}) =>
      _repository.safeToSpendToday(today: today);
}
