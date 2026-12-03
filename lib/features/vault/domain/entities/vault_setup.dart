enum DormScheme {
  none('NONE'),
  lumpSum('LUMP_SUM'),
  monthly('MONTHLY');

  const DormScheme(this.databaseValue);

  final String databaseValue;
}

class VaultSetup {
  const VaultSetup({
    this.name = 'Brankas Beasiswa',
    required this.totalAmount,
    required this.totalMonths,
    this.academicAmount = 0,
    this.dormCost = 0,
    this.dormScheme = DormScheme.none,
    this.splitOperationalPct = 55,
    this.splitRewardPct = 10,
    this.splitSavingsPct = 35,
  });

  factory VaultSetup.beasiswaUnggulan() => const VaultSetup(
    totalAmount: 12000000,
    totalMonths: 6,
    academicAmount: 900000,
  );

  final String name;
  final int totalAmount;
  final int totalMonths;
  final int academicAmount;
  final int dormCost;
  final DormScheme dormScheme;
  final int splitOperationalPct;
  final int splitRewardPct;
  final int splitSavingsPct;

  void validate() {
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Must not be empty.');
    }
    if (totalAmount < 0) {
      throw ArgumentError.value(totalAmount, 'totalAmount');
    }
    if (totalMonths <= 0) {
      throw ArgumentError.value(totalMonths, 'totalMonths');
    }
    if (academicAmount < 0 || dormCost < 0) {
      throw ArgumentError(
        'Academic amount and dorm cost must not be negative.',
      );
    }
    if (dormScheme == DormScheme.lumpSum && dormCost > totalAmount) {
      throw ArgumentError.value(
        dormCost,
        'dormCost',
        'Lump-sum dorm cost cannot exceed the vault amount.',
      );
    }
    if (splitOperationalPct < 0 ||
        splitRewardPct < 0 ||
        splitSavingsPct < 0 ||
        splitOperationalPct + splitRewardPct + splitSavingsPct != 100) {
      throw ArgumentError(
        'Auto-split percentages must be non-negative and sum to 100.',
      );
    }
  }
}
