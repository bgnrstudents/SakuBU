import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/features/gamification/data/daily_check_in_repository_impl.dart';
import 'package:sakubu/features/gamification/domain/repositories/daily_check_in_repository.dart';
import 'package:sakubu/features/gamification/domain/usecases/mark_no_spend_today.dart';
import 'package:sakubu/features/gamification/data/streak_rollover_repository_impl.dart';
import 'package:sakubu/features/gamification/domain/repositories/streak_rollover_repository.dart';
import 'package:sakubu/features/gamification/domain/usecases/evaluate_past_days.dart';
import 'package:sakubu/features/ledger/data/internal_debt_repository_impl.dart';
import 'package:sakubu/features/ledger/data/ledger_repository_impl.dart';
import 'package:sakubu/features/ledger/domain/repositories/internal_debt_repository.dart';
import 'package:sakubu/features/ledger/domain/repositories/ledger_repository.dart';
import 'package:sakubu/features/ledger/domain/usecases/borrow_from_savings.dart';
import 'package:sakubu/features/vault/domain/usecases/execute_monthly_drip.dart';
import 'package:sakubu/features/ledger/domain/usecases/record_expense.dart';
import 'package:sakubu/features/ledger/domain/usecases/undo_expense.dart';
import 'package:sakubu/features/recap/data/backup_service.dart';
import 'package:sakubu/features/vault/data/vault_repository_impl.dart';
import 'package:sakubu/features/vault/domain/repositories/vault_repository.dart';
import 'package:sakubu/features/vault/domain/usecases/initialize_vault.dart';
import 'package:sakubu/features/vault/domain/usecases/stretch_active_cycle.dart';

final appDatabaseProvider = Provider<AppDatabase>(
  (ref) => throw StateError('AppDatabase must be provided at app startup.'),
);

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(ref.watch(appDatabaseProvider)),
);

final privacyModeProvider = NotifierProvider<PrivacyModeNotifier, bool>(
  PrivacyModeNotifier.new,
);

class PrivacyModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

final vaultRepositoryProvider = Provider<VaultRepository>(
  (ref) => VaultRepositoryImpl(ref.watch(appDatabaseProvider)),
);

final ledgerRepositoryProvider = Provider<LedgerRepository>(
  (ref) => LedgerRepositoryImpl(ref.watch(appDatabaseProvider)),
);

final initializeVaultProvider = Provider<InitializeVault>(
  (ref) => InitializeVault(ref.watch(vaultRepositoryProvider)),
);

final recordExpenseProvider = Provider<RecordExpense>(
  (ref) => RecordExpense(ref.watch(ledgerRepositoryProvider)),
);

final undoExpenseProvider = Provider<UndoExpense>(
  (ref) => UndoExpense(ref.watch(ledgerRepositoryProvider)),
);

final internalDebtRepositoryProvider = Provider<InternalDebtRepository>(
  (ref) => InternalDebtRepositoryImpl(ref.watch(appDatabaseProvider)),
);

final borrowFromSavingsProvider = Provider<BorrowFromSavings>(
  (ref) => BorrowFromSavings(ref.watch(internalDebtRepositoryProvider)),
);

final executeMonthlyDripProvider = Provider<ExecuteMonthlyDrip>(
  (ref) => ExecuteMonthlyDrip(ref.watch(vaultRepositoryProvider)),
);

final stretchActiveCycleProvider = Provider<StretchActiveCycle>(
  (ref) => StretchActiveCycle(ref.watch(vaultRepositoryProvider)),
);

final dailyCheckInRepositoryProvider = Provider<DailyCheckInRepository>(
  (ref) => DailyCheckInRepositoryImpl(ref.watch(appDatabaseProvider)),
);

final markNoSpendTodayProvider = Provider<MarkNoSpendToday>(
  (ref) => MarkNoSpendToday(ref.watch(dailyCheckInRepositoryProvider)),
);

final streakRolloverRepositoryProvider = Provider<StreakRolloverRepository>(
  (ref) => StreakRolloverRepositoryImpl(
    ref.watch(appDatabaseProvider),
    ref.watch(vaultRepositoryProvider),
  ),
);

final evaluatePastDaysProvider = Provider<EvaluatePastDays>(
  (ref) => EvaluatePastDays(ref.watch(streakRolloverRepositoryProvider)),
);

final masterVaultProvider = StreamProvider.autoDispose<MasterVault?>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return database.select(database.masterVaults).watchSingleOrNull();
});

final activeCycleProvider = StreamProvider.autoDispose<MonthlyCycle?>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return (database.select(
    database.monthlyCycles,
  )..where((cycle) => cycle.status.equals('ACTIVE'))).watchSingleOrNull();
});

final walletsProvider = StreamProvider.autoDispose<List<Wallet>>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return database.select(database.wallets).watch();
});

final appStatsProvider = StreamProvider.autoDispose<AppStat?>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return (database.select(
    database.appStats,
  )..where((row) => row.id.equals(1))).watchSingleOrNull();
});

final todayDailyLogProvider = StreamProvider.autoDispose<DailyLog?>((ref) {
  final now = DateTime.now();
  final dateKey =
      '${now.year.toString().padLeft(4, '0')}-'
      '${now.month.toString().padLeft(2, '0')}-'
      '${now.day.toString().padLeft(2, '0')}';
  final database = ref.watch(appDatabaseProvider);
  return (database.select(
    database.dailyLogs,
  )..where((row) => row.logDate.equals(dateKey))).watchSingleOrNull();
});

class RecentTransaction {
  const RecentTransaction({required this.transaction, required this.wallet});

  final Transaction transaction;
  final Wallet wallet;
}

final recentTransactionsProvider =
    StreamProvider.autoDispose<List<RecentTransaction>>((ref) {
      final database = ref.watch(appDatabaseProvider);
      final query =
          database.select(database.transactions).join([
              innerJoin(
                database.wallets,
                database.wallets.id.equalsExp(database.transactions.walletId),
              ),
            ])
            ..orderBy([OrderingTerm.desc(database.transactions.createdAt)])
            ..limit(10);
      return query.watch().map(
        (rows) => rows
            .map(
              (row) => RecentTransaction(
                transaction: row.readTable(database.transactions),
                wallet: row.readTable(database.wallets),
              ),
            )
            .toList(),
      );
    });

final unpaidDebtsProvider = StreamProvider.autoDispose<List<InternalDebt>>((
  ref,
) {
  final database = ref.watch(appDatabaseProvider);
  return (database.select(database.internalDebts)
        ..where((row) => row.status.equals(DebtStatus.unpaid))
        ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]))
      .watch();
});

final safeToSpendTodayProvider = FutureProvider.autoDispose<int>((ref) {
  ref.watch(activeCycleProvider);
  ref.watch(walletsProvider);
  return ref.watch(vaultRepositoryProvider).safeToSpendToday();
});
