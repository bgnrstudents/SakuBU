import 'package:drift/drift.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/utils/safe_to_spend_calculator.dart';
import 'package:sakubu/features/vault/domain/entities/vault_setup.dart';
import 'package:sakubu/features/vault/domain/repositories/vault_repository.dart';

class VaultRepositoryImpl implements VaultRepository {
  VaultRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<int> initialize(VaultSetup setup, {DateTime? now}) async {
    setup.validate();
    final timestamp = now ?? DateTime.now();

    return _database.transaction(() async {
      if (await _database.select(_database.masterVaults).getSingleOrNull() !=
          null) {
        throw StateError('The vault has already been initialized.');
      }

      final lumpSumDormCost = setup.dormScheme == DormScheme.lumpSum
          ? setup.dormCost
          : 0;
      final vaultId = await _database
          .into(_database.masterVaults)
          .insert(
            MasterVaultsCompanion.insert(
              name: setup.name,
              totalAmount: setup.totalAmount,
              remainingAmount: setup.totalAmount - lumpSumDormCost,
              totalMonths: setup.totalMonths,
              remainingMonths: setup.totalMonths,
              dormCost: Value(setup.dormCost),
              dormScheme: setup.dormScheme.databaseValue,
              splitOperationalPct: Value(setup.splitOperationalPct),
              splitRewardPct: Value(setup.splitRewardPct),
              splitSavingsPct: Value(setup.splitSavingsPct),
              createdAt: Value(timestamp),
            ),
          );

      await _database.batch((batch) {
        batch.insertAll(_database.wallets, [
          WalletsCompanion.insert(
            type: WalletType.operational,
            initialCycleAmount: const Value(0),
            currentBalance: 0,
            updatedAt: Value(timestamp),
          ),
          WalletsCompanion.insert(
            type: WalletType.selfReward,
            initialCycleAmount: const Value(0),
            currentBalance: 0,
            updatedAt: Value(timestamp),
          ),
          WalletsCompanion.insert(
            type: WalletType.savings,
            currentBalance: 0,
            updatedAt: Value(timestamp),
          ),
          WalletsCompanion.insert(
            type: WalletType.academic,
            currentBalance: setup.academicAmount,
            updatedAt: Value(timestamp),
          ),
        ]);
      });

      await _database
          .into(_database.appStats)
          .insert(
            AppStatsCompanion.insert(
              id: const Value(1),
              currentStreak: const Value(0),
              longestStreak: const Value(0),
              lastEvaluatedDate: _dateKey(timestamp),
            ),
          );

      await _executeMonthlyDrip(vaultId: vaultId, now: timestamp);
      return vaultId;
    });
  }

  @override
  Future<int> executeMonthlyDrip({DateTime? now}) {
    final timestamp = now ?? DateTime.now();
    return _database.transaction(() => _executeMonthlyDrip(now: timestamp));
  }

  Future<int> _executeMonthlyDrip({int? vaultId, required DateTime now}) async {
    final activeCycle =
        await (_database.select(_database.monthlyCycles)
              ..where((cycle) => cycle.status.equals(CycleStatus.active)))
            .getSingleOrNull();
    final selectedVaultId = vaultId ?? activeCycle?.vaultId;
    if (selectedVaultId == null) {
      throw StateError('No initialized vault is available.');
    }

    final vault = await (_database.select(
      _database.masterVaults,
    )..where((row) => row.id.equals(selectedVaultId))).getSingle();
    if (vault.remainingMonths <= 0) {
      throw StateError('The vault has no remaining monthly allocations.');
    }

    if (activeCycle != null) {
      await (_database.update(
        _database.monthlyCycles,
      )..where((cycle) => cycle.id.equals(activeCycle.id))).write(
        const MonthlyCyclesCompanion(status: Value(CycleStatus.closed)),
      );
      await _sweepOperationalWallet(activeCycle, now);
    }

    final grossDrip = vault.remainingMonths == 1
        ? vault.remainingAmount
        : vault.remainingAmount ~/ vault.remainingMonths;
    final afterDorm = vault.dormScheme == DormScheme.monthly.databaseValue
        ? (grossDrip > vault.dormCost ? grossDrip - vault.dormCost : 0)
        : grossDrip;
    var repaymentAmount = 0;
    final debts =
        await (_database.select(_database.internalDebts)
              ..where((debt) => debt.status.equals(DebtStatus.unpaid))
              ..orderBy([
                (debt) => OrderingTerm.asc(debt.createdAt),
                (debt) => OrderingTerm.asc(debt.id),
              ]))
            .get();
    var availableForRepayment = afterDorm;
    final debtsToPay = <InternalDebt>[];
    for (final debt in debts) {
      if (debt.amount > availableForRepayment) {
        break;
      }
      debtsToPay.add(debt);
      availableForRepayment -= debt.amount;
      repaymentAmount += debt.amount;
    }
    final netFunds = afterDorm - repaymentAmount;
    final operationalShare = netFunds * vault.splitOperationalPct ~/ 100;
    final rewardShare = netFunds * vault.splitRewardPct ~/ 100;
    final savingsShare = netFunds - operationalShare - rewardShare;

    final newCycleId = await _database
        .into(_database.monthlyCycles)
        .insert(
          MonthlyCyclesCompanion.insert(
            vaultId: selectedVaultId,
            startDate: now,
            endDate: now.add(const Duration(days: 30)),
            grossDripAmount: grossDrip,
            netAllocatedAmount: netFunds,
            streakFreezeAvailable: const Value(1),
            status: const Value(CycleStatus.active),
          ),
        );

    await _updateWallet(
      WalletType.operational,
      currentBalance: operationalShare,
      initialCycleAmount: operationalShare,
      now: now,
    );
    await _updateWallet(
      WalletType.selfReward,
      currentBalance: null,
      balanceIncrease: rewardShare,
      initialCycleAmount: rewardShare,
      now: now,
    );
    await _updateWallet(
      WalletType.savings,
      currentBalance: null,
      balanceIncrease: savingsShare + repaymentAmount,
      now: now,
    );

    for (final debt in debtsToPay) {
      await (_database.update(
        _database.internalDebts,
      )..where((row) => row.id.equals(debt.id))).write(
        InternalDebtsCompanion(
          status: const Value(DebtStatus.paid),
          paidAt: Value(now),
        ),
      );
    }

    for (final (walletType, amount) in [
      (WalletType.operational, operationalShare),
      (WalletType.selfReward, rewardShare),
      (WalletType.savings, savingsShare),
    ]) {
      await _database
          .into(_database.transactions)
          .insert(
            TransactionsCompanion.insert(
              walletId: await _walletId(walletType),
              cycleId: Value(newCycleId),
              amount: amount,
              type: TransactionType.drip,
              categoryTag: 'Alokasi bulanan',
              createdAt: Value(now),
            ),
          );
    }
    if (repaymentAmount > 0) {
      await _database
          .into(_database.transactions)
          .insert(
            TransactionsCompanion.insert(
              walletId: await _walletId(WalletType.savings),
              cycleId: Value(newCycleId),
              amount: repaymentAmount,
              type: TransactionType.debtRepay,
              categoryTag: 'Pelunasan pinjaman tabungan',
              createdAt: Value(now),
            ),
          );
    }

    await (_database.update(
      _database.masterVaults,
    )..where((row) => row.id.equals(selectedVaultId))).write(
      MasterVaultsCompanion(
        remainingAmount: Value(vault.remainingAmount - grossDrip),
        remainingMonths: Value(vault.remainingMonths - 1),
      ),
    );
    return newCycleId;
  }

  Future<void> _sweepOperationalWallet(MonthlyCycle cycle, DateTime now) async {
    final operational = await _wallet(WalletType.operational);
    if (operational.currentBalance <= 0) return;

    final savings = await _wallet(WalletType.savings);
    await _database.batch((batch) {
      batch.update(
        _database.wallets,
        const WalletsCompanion(currentBalance: Value(0)),
        where: (wallet) => wallet.id.equals(operational.id),
      );
      batch.update(
        _database.wallets,
        WalletsCompanion(
          currentBalance: Value(
            savings.currentBalance + operational.currentBalance,
          ),
          updatedAt: Value(now),
        ),
        where: (wallet) => wallet.id.equals(savings.id),
      );
      batch.insert(
        _database.transactions,
        TransactionsCompanion.insert(
          walletId: savings.id,
          cycleId: Value(cycle.id),
          amount: operational.currentBalance,
          type: TransactionType.sweep,
          categoryTag: 'Sisa operasional',
          createdAt: Value(now),
        ),
      );
    });
  }

  Future<void> _updateWallet(
    String type, {
    required int? currentBalance,
    int balanceIncrease = 0,
    int? initialCycleAmount,
    required DateTime now,
  }) async {
    final wallet = await _wallet(type);
    await (_database.update(
      _database.wallets,
    )..where((row) => row.id.equals(wallet.id))).write(
      WalletsCompanion(
        currentBalance: currentBalance == null
            ? Value(wallet.currentBalance + balanceIncrease)
            : Value(currentBalance + balanceIncrease),
        initialCycleAmount: initialCycleAmount == null
            ? const Value.absent()
            : Value(initialCycleAmount),
        updatedAt: Value(now),
      ),
    );
  }

  Future<Wallet> _wallet(String type) => (_database.select(
    _database.wallets,
  )..where((wallet) => wallet.type.equals(type))).getSingle();

  Future<int> _walletId(String type) async => (await _wallet(type)).id;

  @override
  Future<int> safeToSpendToday({DateTime? today}) async {
    final cycle = await (_database.select(
      _database.monthlyCycles,
    )..where((row) => row.status.equals(CycleStatus.active))).getSingleOrNull();
    if (cycle == null) {
      throw StateError('There is no active monthly cycle.');
    }
    final operational = await _wallet(WalletType.operational);
    return calculateSafeToSpendToday(
      operationalBalance: operational.currentBalance,
      endDate: cycle.endDate,
      today: today ?? DateTime.now(),
    );
  }

  @override
  Future<DateTime> stretchActiveCycle(int additionalDays) {
    if (additionalDays <= 0) {
      throw ArgumentError.value(
        additionalDays,
        'additionalDays',
        'Must be greater than zero.',
      );
    }
    return _database.transaction(() async {
      final cycle =
          await (_database.select(_database.monthlyCycles)
                ..where((row) => row.status.equals(CycleStatus.active)))
              .getSingleOrNull();
      if (cycle == null) {
        throw StateError('There is no active monthly cycle.');
      }
      final extendedEndDate = cycle.endDate.add(Duration(days: additionalDays));
      await (_database.update(_database.monthlyCycles)
            ..where((row) => row.id.equals(cycle.id)))
          .write(MonthlyCyclesCompanion(endDate: Value(extendedEndDate)));
      return extendedEndDate;
    });
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
