import '../repositories/vault_repository.dart';

class StretchActiveCycle {
  const StretchActiveCycle(this._repository);

  final VaultRepository _repository;

  Future<DateTime> call(int additionalDays) =>
      _repository.stretchActiveCycle(additionalDays);
}
