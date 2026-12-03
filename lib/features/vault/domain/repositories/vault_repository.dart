import '../entities/vault_setup.dart';

abstract interface class VaultRepository {
  Future<int> initialize(VaultSetup setup, {DateTime? now});

  Future<int> executeMonthlyDrip({DateTime? now});

  Future<int> safeToSpendToday({DateTime? today});

  Future<DateTime> stretchActiveCycle(int additionalDays);
}
