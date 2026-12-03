import '../entities/vault_setup.dart';
import '../repositories/vault_repository.dart';

class InitializeVault {
  const InitializeVault(this._repository);

  final VaultRepository _repository;

  Future<int> call(VaultSetup setup, {DateTime? now}) =>
      _repository.initialize(setup, now: now);
}
