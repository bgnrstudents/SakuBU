import 'package:drift/drift.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/features/ledger/domain/repositories/internal_debt_repository.dart';

class InternalDebtRepositoryImpl implements InternalDebtRepository {
  InternalDebtRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<int> borrowFromSavings(int amount, {DateTime? now}) {
    if (amount <= 0) {
      throw ArgumentError.value(amount, 'amount', 'Must be greater than zero.');
    }
    final timestamp = now ?? DateTime.now();

    return _database.transaction(() async {
      final activeCycle =
          await (_database.select(_database.monthlyCycles)
                ..where((cycle) => cycle.status.equals(CycleStatus.active)))
              .getSingleOrNull();
      if (activeCycle == null) {
        throw StateError('There is no active monthly cycle.');
      }

      final savings = await _wallet(WalletType.savings);
      final operational = await _wallet(WalletType.operational);
      if (savings.currentBalance < amount) {
        throw StateError('Savings balance is insufficient.');
      }

      await _database.batch((batch) {
        batch.update(
          _database.wallets,
          WalletsCompanion(
            currentBalance: Value(savings.currentBalance - amount),
            updatedAt: Value(timestamp),
          ),
          where: (wallet) => wallet.id.equals(savings.id),
        );
        batch.update(
          _database.wallets,
          WalletsCompanion(
            currentBalance: Value(operational.currentBalance + amount),
            updatedAt: Value(timestamp),
          ),
          where: (wallet) => wallet.id.equals(operational.id),
        );
      });

      final debtId = await _database
          .into(_database.internalDebts)
          .insert(
            InternalDebtsCompanion.insert(
              borrowedInCycleId: activeCycle.id,
              amount: amount,
              status: const Value(DebtStatus.unpaid),
              createdAt: Value(timestamp),
            ),
          );
      await _database
          .into(_database.transactions)
          .insert(
            TransactionsCompanion.insert(
              walletId: operational.id,
              cycleId: Value(activeCycle.id),
              amount: amount,
              type: TransactionType.debtBorrow,
              categoryTag: 'Pinjam dari Tabungan',
              createdAt: Value(timestamp),
            ),
          );
      return debtId;
    });
  }

  Future<Wallet> _wallet(String type) => (_database.select(
    _database.wallets,
  )..where((wallet) => wallet.type.equals(type))).getSingle();
}
