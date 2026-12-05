import 'package:drift/drift.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/utils/safe_to_spend_calculator.dart';
import 'package:sakubu/features/ledger/domain/repositories/ledger_repository.dart';

class LedgerRepositoryImpl implements LedgerRepository {
  LedgerRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<int> recordExpense({
    required String walletType,
    required int amount,
    required String categoryTag,
    String? note,
    String? receiptPath,
    DateTime? now,
  }) {
    _validateExpense(walletType, amount, categoryTag);
    final timestamp = now ?? DateTime.now();

    return _database.transaction(() async {
      final wallet = await _wallet(walletType);
      if (wallet.currentBalance < amount) {
        throw StateError('Wallet balance is insufficient.');
      }

      final cycle =
          await (_database.select(_database.monthlyCycles)
                ..where((row) => row.status.equals(CycleStatus.active)))
              .getSingleOrNull();
      if (cycle == null) {
        throw StateError('There is no active monthly cycle.');
      }

      if (walletType == WalletType.operational) {
        await _recordOperationalSpend(
          cycle: cycle,
          amount: amount,
          timestamp: timestamp,
          currentBalance: wallet.currentBalance,
        );
      }

      await (_database.update(
        _database.wallets,
      )..where((row) => row.id.equals(wallet.id))).write(
        WalletsCompanion(
          currentBalance: Value(wallet.currentBalance - amount),
          updatedAt: Value(timestamp),
        ),
      );

      return _database
          .into(_database.transactions)
          .insert(
            TransactionsCompanion.insert(
              walletId: wallet.id,
              cycleId: Value(cycle.id),
              amount: amount,
              type: TransactionType.expense,
              categoryTag: categoryTag,
              note: Value(note),
              verificationStatus: Value(
                receiptPath == null ? 'UNVERIFIED' : 'VERIFIED',
              ),
              receiptPath: Value(receiptPath),
              createdAt: Value(timestamp),
            ),
          );
    });
  }

  Future<void> _recordOperationalSpend({
    required MonthlyCycle cycle,
    required int amount,
    required DateTime timestamp,
    required int currentBalance,
  }) async {
    final dateKey = _dateKey(timestamp);
    final todayLog = await (_database.select(
      _database.dailyLogs,
    )..where((row) => row.logDate.equals(dateKey))).getSingleOrNull();

    if (todayLog != null) {
      await (_database.update(
        _database.dailyLogs,
      )..where((row) => row.id.equals(todayLog.id))).write(
        DailyLogsCompanion(
          totalOperationalSpent: Value(todayLog.totalOperationalSpent + amount),
        ),
      );
      return;
    }

    final dailyLimitSnapshot = calculateSafeToSpendToday(
      operationalBalance: currentBalance,
      endDate: cycle.endDate,
      today: timestamp,
    );
    await _database
        .into(_database.dailyLogs)
        .insert(
          DailyLogsCompanion.insert(
            cycleId: cycle.id,
            logDate: dateKey,
            totalOperationalSpent: amount,
            dailyLimitSnapshot: dailyLimitSnapshot,
            status: const Value('PENDING'),
          ),
        );
  }

  @override
  Future<void> undoExpense(int transactionId, {DateTime? now}) {
    if (transactionId <= 0) {
      throw ArgumentError.value(
        transactionId,
        'transactionId',
        'Must be greater than zero.',
      );
    }
    final timestamp = now ?? DateTime.now();

    return _database.transaction(() async {
      final expense = await (_database.select(
        _database.transactions,
      )..where((row) => row.id.equals(transactionId))).getSingleOrNull();
      if (expense == null || expense.type != TransactionType.expense) {
        throw StateError('Expense transaction was not found.');
      }

      final reversalMarker = 'undo-expense:$transactionId';
      final existingReversal =
          await (_database.select(_database.transactions)..where(
                (row) =>
                    row.type.equals(TransactionType.expenseUndo) &
                    row.note.equals(reversalMarker),
              ))
              .getSingleOrNull();
      if (existingReversal != null) {
        throw StateError('This expense has already been undone.');
      }

      final wallet = await (_database.select(
        _database.wallets,
      )..where((row) => row.id.equals(expense.walletId))).getSingle();
      final originalCycleId = expense.cycleId;
      if (originalCycleId == null) {
        throw StateError('Expense is not associated with a monthly cycle.');
      }

      final isOperational = wallet.type == WalletType.operational;
      DailyLog? dailyLog;
      if (isOperational) {
        final dateKey = _dateKey(expense.createdAt);
        dailyLog = await (_database.select(
          _database.dailyLogs,
        )..where((row) => row.logDate.equals(dateKey))).getSingleOrNull();
        if (dailyLog == null ||
            dailyLog.totalOperationalSpent < expense.amount) {
          throw StateError('Operational daily log cannot be reversed safely.');
        }
      }

      await (_database.update(
        _database.wallets,
      )..where((row) => row.id.equals(wallet.id))).write(
        WalletsCompanion(
          currentBalance: Value(wallet.currentBalance + expense.amount),
          updatedAt: Value(timestamp),
        ),
      );

      if (dailyLog != null) {
        await (_database.update(
          _database.dailyLogs,
        )..where((row) => row.id.equals(dailyLog!.id))).write(
          DailyLogsCompanion(
            totalOperationalSpent: Value(
              dailyLog.totalOperationalSpent - expense.amount,
            ),
          ),
        );
      }

      await _database
          .into(_database.transactions)
          .insert(
            TransactionsCompanion.insert(
              walletId: wallet.id,
              cycleId: Value(originalCycleId),
              amount: expense.amount,
              type: TransactionType.expenseUndo,
              categoryTag: expense.categoryTag,
              note: Value(reversalMarker),
              verificationStatus: Value(expense.verificationStatus),
              receiptPath: Value(expense.receiptPath),
              createdAt: Value(timestamp),
            ),
          );
    });
  }

  Future<Wallet> _wallet(String type) => (_database.select(
    _database.wallets,
  )..where((wallet) => wallet.type.equals(type))).getSingle();

  void _validateExpense(String walletType, int amount, String categoryTag) {
    const spendableWallets = {
      WalletType.operational,
      WalletType.selfReward,
      WalletType.academic,
    };
    if (!spendableWallets.contains(walletType)) {
      throw ArgumentError.value(
        walletType,
        'walletType',
        'Wallet is not spendable.',
      );
    }
    if (amount <= 0) {
      throw ArgumentError.value(amount, 'amount', 'Must be greater than zero.');
    }
    if (categoryTag.trim().isEmpty) {
      throw ArgumentError.value(
        categoryTag,
        'categoryTag',
        'Must not be empty.',
      );
    }
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
