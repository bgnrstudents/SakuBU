import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/utils/safe_to_spend_calculator.dart';
import 'package:sakubu/features/gamification/data/daily_check_in_repository_impl.dart';
import 'package:sakubu/features/ledger/data/internal_debt_repository_impl.dart';
import 'package:sakubu/features/ledger/data/ledger_repository_impl.dart';
import 'package:sakubu/features/vault/data/vault_repository_impl.dart';
import 'package:sakubu/features/vault/domain/entities/vault_setup.dart';

void main() {
  late AppDatabase database;
  late VaultRepositoryImpl vaultRepository;
  final start = DateTime(2026, 1, 1);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    vaultRepository = VaultRepositoryImpl(database);
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'Preset BU seeds Rp12m vault, four wallets, stats, and first drip',
    () async {
      final vaultId = await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );

      final vault = await (database.select(
        database.masterVaults,
      )..where((row) => row.id.equals(vaultId))).getSingle();
      final wallets = await database.select(database.wallets).get();
      final stats = await database.select(database.appStats).getSingle();
      final cycle = await database.select(database.monthlyCycles).getSingle();

      expect(vault.totalAmount, 12000000);
      expect(vault.remainingAmount, 10000000);
      expect(vault.remainingMonths, 5);
      expect(wallets, hasLength(4));
      expect(wallets.map((wallet) => wallet.type).toSet(), {
        WalletType.operational,
        WalletType.selfReward,
        WalletType.savings,
        WalletType.academic,
      });
      expect(
        wallets
            .singleWhere((wallet) => wallet.type == WalletType.academic)
            .currentBalance,
        900000,
      );
      expect(stats.id, 1);
      expect(stats.currentStreak, 0);
      expect(stats.longestStreak, 0);
      expect(stats.lastEvaluatedDate, '2026-01-01');
      expect(cycle.grossDripAmount, 2000000);
      expect(cycle.netAllocatedAmount, 2000000);
    },
  );

  test('monthly drip auto-splits funds 55/10/35', () async {
    await vaultRepository.initialize(VaultSetup.beasiswaUnggulan(), now: start);

    final operational = await _getWallet(database, WalletType.operational);
    final reward = await _getWallet(database, WalletType.selfReward);
    final savings = await _getWallet(database, WalletType.savings);

    expect(operational.currentBalance, 1100000);
    expect(operational.initialCycleAmount, 1100000);
    expect(reward.currentBalance, 200000);
    expect(reward.initialCycleAmount, 200000);
    expect(savings.currentBalance, 700000);
  });

  test(
    'internal borrowing is repaid automatically in the following cycle',
    () async {
      await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );
      final debtRepository = InternalDebtRepositoryImpl(database);
      await debtRepository.borrowFromSavings(300000, now: start);

      final savingsAfterBorrow = await _getWallet(database, WalletType.savings);
      final operationalAfterBorrow = await _getWallet(
        database,
        WalletType.operational,
      );
      expect(savingsAfterBorrow.currentBalance, 400000);
      expect(operationalAfterBorrow.currentBalance, 1400000);

      await vaultRepository.executeMonthlyDrip(
        now: start.add(const Duration(days: 30)),
      );

      final debt = await database.select(database.internalDebts).getSingle();
      final nextCycle = await (database.select(
        database.monthlyCycles,
      )..where((cycle) => cycle.status.equals(CycleStatus.active))).getSingle();
      final operationalNext = await _getWallet(
        database,
        WalletType.operational,
      );
      final savingsNext = await _getWallet(database, WalletType.savings);

      expect(debt.status, DebtStatus.paid);
      expect(debt.paidAt, start.add(const Duration(days: 30)));
      expect(nextCycle.grossDripAmount, 2000000);
      expect(nextCycle.netAllocatedAmount, 1700000);
      expect(operationalNext.currentBalance, 935000);
      expect(savingsNext.currentBalance, 2695000);
    },
  );

  test(
    'insufficient savings leaves balances and debt table unchanged',
    () async {
      await vaultRepository.initialize(
        const VaultSetup(totalAmount: 12000000, totalMonths: 6),
        now: start,
      );
      final debtRepository = InternalDebtRepositoryImpl(database);

      await expectLater(
        debtRepository.borrowFromSavings(700001, now: start),
        throwsA(isA<StateError>()),
      );

      expect(
        (await _getWallet(database, WalletType.savings)).currentBalance,
        700000,
      );
      expect(
        (await _getWallet(database, WalletType.operational)).currentBalance,
        1100000,
      );
      expect(await database.select(database.internalDebts).get(), isEmpty);
    },
  );

  test(
    'safe-to-spend divides balance by inclusive remaining cycle days',
    () async {
      expect(
        calculateSafeToSpendToday(
          operationalBalance: 150000,
          endDate: DateTime(2026, 1, 10),
          today: DateTime(2026, 1, 1, 18),
        ),
        15000,
      );

      await vaultRepository.initialize(
        const VaultSetup(totalAmount: 12000000, totalMonths: 6),
        now: start,
      );
      final actual = await vaultRepository.safeToSpendToday(today: start);
      expect(actual, 35483);
    },
  );

  test(
    'stretch mode extends the active cycle and recalculates safe-to-spend',
    () async {
      await vaultRepository.initialize(
        const VaultSetup(totalAmount: 12000000, totalMonths: 6),
        now: start,
      );

      final before = await vaultRepository.safeToSpendToday(today: start);
      final extendedEnd = await vaultRepository.stretchActiveCycle(10);
      final after = await vaultRepository.safeToSpendToday(today: start);

      expect(extendedEnd, start.add(const Duration(days: 40)));
      expect(before, 35483);
      expect(after, 26829);
    },
  );

  test(
    'lump-sum dorm cost is deducted before the first monthly drip',
    () async {
      await vaultRepository.initialize(
        const VaultSetup(
          totalAmount: 12000000,
          totalMonths: 6,
          dormCost: 1200000,
          dormScheme: DormScheme.lumpSum,
        ),
        now: start,
      );

      final vault = await database.select(database.masterVaults).getSingle();
      final cycle = await database.select(database.monthlyCycles).getSingle();
      expect(vault.remainingAmount, 9000000);
      expect(cycle.grossDripAmount, 1800000);
    },
  );

  test('monthly dorm cost is deducted before auto-splitting', () async {
    await vaultRepository.initialize(
      const VaultSetup(
        totalAmount: 12000000,
        totalMonths: 6,
        dormCost: 300000,
        dormScheme: DormScheme.monthly,
      ),
      now: start,
    );

    final cycle = await database.select(database.monthlyCycles).getSingle();
    expect(cycle.grossDripAmount, 2000000);
    expect(cycle.netAllocatedAmount, 1700000);
    expect(
      (await _getWallet(database, WalletType.operational)).currentBalance,
      935000,
    );
    expect(
      (await _getWallet(database, WalletType.selfReward)).currentBalance,
      170000,
    );
    expect(
      (await _getWallet(database, WalletType.savings)).currentBalance,
      595000,
    );
  });

  test(
    'operational expense and undo update the daily log atomically',
    () async {
      await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );
      final ledger = LedgerRepositoryImpl(database);

      final expenseId = await ledger.recordExpense(
        walletType: WalletType.operational,
        amount: 15000,
        categoryTag: 'Makan',
        now: start,
      );

      final logged = await database.select(database.dailyLogs).getSingle();
      expect(logged.totalOperationalSpent, 15000);
      expect(logged.dailyLimitSnapshot, 35483);
      expect(
        (await _getWallet(database, WalletType.operational)).currentBalance,
        1085000,
      );

      await ledger.undoExpense(
        expenseId,
        now: start.add(const Duration(minutes: 1)),
      );

      final undoneLog = await database.select(database.dailyLogs).getSingle();
      final transactions = await database.select(database.transactions).get();
      expect(undoneLog.totalOperationalSpent, 0);
      expect(
        (await _getWallet(database, WalletType.operational)).currentBalance,
        1100000,
      );
      expect(transactions, hasLength(5));
      expect(transactions.last.type, 'EXPENSE_UNDO');
    },
  );

  test(
    'self-reward and academic expenses do not change operational daily logs',
    () async {
      await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );
      final ledger = LedgerRepositoryImpl(database);

      final rewardExpense = await ledger.recordExpense(
        walletType: WalletType.selfReward,
        amount: 50000,
        categoryTag: 'Kopi',
        now: start,
      );
      final academicExpense = await ledger.recordExpense(
        walletType: WalletType.academic,
        amount: 100000,
        categoryTag: 'Buku/Modul',
        now: start,
      );

      expect(await database.select(database.dailyLogs).get(), isEmpty);
      expect(
        (await _getWallet(database, WalletType.operational)).currentBalance,
        1100000,
      );
      expect(
        (await _getWallet(database, WalletType.selfReward)).currentBalance,
        150000,
      );
      expect(
        (await _getWallet(database, WalletType.academic)).currentBalance,
        800000,
      );

      await ledger.undoExpense(rewardExpense, now: start);
      await ledger.undoExpense(academicExpense, now: start);

      expect(await database.select(database.dailyLogs).get(), isEmpty);
      expect(
        (await _getWallet(database, WalletType.selfReward)).currentBalance,
        200000,
      );
      expect(
        (await _getWallet(database, WalletType.academic)).currentBalance,
        900000,
      );
    },
  );

  test(
    'no-spend check-in marks today and increments current and longest streak',
    () async {
      await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );
      final checkIn = DailyCheckInRepositoryImpl(database);

      await checkIn.markNoSpendToday(now: start);

      final log = await database.select(database.dailyLogs).getSingle();
      final stats = await database.select(database.appStats).getSingle();
      expect(log.status, 'NO_SPEND');
      expect(log.totalOperationalSpent, 0);
      expect(log.dailyLimitSnapshot, 35483);
      expect(stats.currentStreak, 1);
      expect(stats.longestStreak, 1);
    },
  );

  test(
    'no-spend check-in cannot be repeated or used after operational spending',
    () async {
      await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );
      final checkIn = DailyCheckInRepositoryImpl(database);
      final ledger = LedgerRepositoryImpl(database);

      final expenseId = await ledger.recordExpense(
        walletType: WalletType.operational,
        amount: 1000,
        categoryTag: 'Makan',
        now: start,
      );
      await expectLater(
        checkIn.markNoSpendToday(now: start),
        throwsA(isA<StateError>()),
      );
      await ledger.undoExpense(expenseId, now: start);

      await checkIn.markNoSpendToday(now: start);
      await expectLater(
        checkIn.markNoSpendToday(now: start),
        throwsA(isA<StateError>()),
      );
      final stats = await database.select(database.appStats).getSingle();
      expect(stats.currentStreak, 1);
      expect(stats.longestStreak, 1);
    },
  );
}

Future<Wallet> _getWallet(AppDatabase database, String type) =>
    (database.select(
      database.wallets,
    )..where((wallet) => wallet.type.equals(type))).getSingle();
