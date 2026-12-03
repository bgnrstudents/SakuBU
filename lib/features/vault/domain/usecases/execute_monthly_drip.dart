import '../repositories/vault_repository.dart';

class ExecuteMonthlyDrip {
  const ExecuteMonthlyDrip(this._repository);

  final VaultRepository _repository;

  Future<int> call({DateTime? now}) => _repository.executeMonthlyDrip(now: now);
}
