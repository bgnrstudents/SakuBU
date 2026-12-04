import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/features/ledger/data/ledger_repository_impl.dart';
import 'package:sakubu/features/ledger/domain/repositories/ledger_repository.dart';
import 'package:sakubu/features/ledger/domain/usecases/record_expense.dart';
import 'package:sakubu/features/ledger/domain/usecases/undo_expense.dart';
import 'package:sakubu/features/vault/data/vault_repository_impl.dart';
import 'package:sakubu/features/vault/domain/repositories/vault_repository.dart';
import 'package:sakubu/features/vault/domain/usecases/initialize_vault.dart';

final appDatabaseProvider = Provider<AppDatabase>(
  (ref) => throw StateError('AppDatabase must be provided at app startup.'),
);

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

final safeToSpendTodayProvider = FutureProvider.autoDispose<int>((ref) {
  ref.watch(activeCycleProvider);
  ref.watch(walletsProvider);
  return ref.watch(vaultRepositoryProvider).safeToSpendToday();
});
