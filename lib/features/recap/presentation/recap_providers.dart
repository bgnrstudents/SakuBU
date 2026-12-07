import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/providers/app_providers.dart';
import 'package:sakubu/features/recap/domain/trust_score_calculator.dart';

class RecapSummary {
  const RecapSummary({
    required this.trustScore,
    required this.eligibleTransactionCount,
    required this.longestStreak,
    required this.streakFreezeAvailable,
    required this.monthlySavingsPercent,
    required this.mood,
    required this.antiBocosUnlocked,
    required this.ironHandUnlocked,
    required this.accountantUnlocked,
    required this.surplusMasterUnlocked,
  });

  final double trustScore;
  final int eligibleTransactionCount;
  final int longestStreak;
  final int streakFreezeAvailable;
  final int monthlySavingsPercent;
  final String mood;
  final bool antiBocosUnlocked;
  final bool ironHandUnlocked;
  final bool accountantUnlocked;
  final bool surplusMasterUnlocked;
}

final recapSummaryProvider = StreamProvider.autoDispose<RecapSummary>((ref) {
  final database = ref.watch(appDatabaseProvider);
  ref.watch(activeCycleProvider);
  ref.watch(walletsProvider);
  ref.watch(todayDailyLogProvider);

  return database
      .customSelect(
        'SELECT 1',
        readsFrom: {
          database.transactions,
          database.internalDebts,
          database.monthlyCycles,
          database.appStats,
          database.wallets,
          database.dailyLogs,
        },
      )
      .watch()
      .asyncMap((_) async {
        final joinedRows = await database.select(database.transactions).join([
          innerJoin(
            database.wallets,
            database.wallets.id.equalsExp(database.transactions.walletId),
          ),
        ]).get();
        final trustTransactions = joinedRows.map((row) {
          final transaction = row.readTable(database.transactions);
          final wallet = row.readTable(database.wallets);
          return (
            amount: transaction.amount,
            walletType: wallet.type,
            verificationStatus: transaction.verificationStatus,
          );
        }).toList();
        final trustScore = calculateTrustScore(trustTransactions);
        final eligibleCount = trustTransactions
            .where(
              (transaction) =>
                  transaction.amount >= 50000 ||
                  transaction.walletType == WalletType.academic,
            )
            .length;

        final stats = await (database.select(
          database.appStats,
        )..where((row) => row.id.equals(1))).getSingleOrNull();
        final cycle =
            await (database.select(database.monthlyCycles)
                  ..where((row) => row.status.equals(CycleStatus.active)))
                .getSingleOrNull();
        final operational =
            await (database.select(database.wallets)
                  ..where((row) => row.type.equals(WalletType.operational)))
                .getSingleOrNull();
        final currentLog = await (database.select(
          database.dailyLogs,
        )..where((row) => row.logDate.equals(_todayKey()))).getSingleOrNull();

        final closedCycles = await (database.select(
          database.monthlyCycles,
        )..where((row) => row.status.equals(CycleStatus.closed))).get();
        var ironHandUnlocked = false;
        for (final closedCycle in closedCycles) {
          final debts =
              await (database.select(database.internalDebts)..where(
                    (row) => row.borrowedInCycleId.equals(closedCycle.id),
                  ))
                  .get();
          if (debts.isEmpty) {
            ironHandUnlocked = true;
            break;
          }
        }

        final surplusSweeps =
            await (database.select(database.transactions)..where(
                  (row) =>
                      row.type.equals(TransactionType.sweep) &
                      row.amount.isBiggerOrEqualValue(100000),
                ))
                .get();

        final safeLimit = cycle == null || operational == null
            ? 0
            : _safeToSpend(
                balance: operational.currentBalance,
                endDate: cycle.endDate,
              );
        final spent = currentLog?.totalOperationalSpent ?? 0;
        final ratio = safeLimit <= 0 ? 0.0 : (safeLimit - spent) / safeLimit;
        final mood = ratio > 0.60
            ? 'Sultan Santai'
            : ratio >= 0.20
            ? 'Aman Terkendali'
            : ratio > 0
            ? 'Waspada Akhir Bulan'
            : 'Darurat Mie Instan';
        var savingsAllocatedThisCycle = 0;
        if (cycle != null) {
          final savingsDrips =
              database.select(database.transactions).join([
                  innerJoin(
                    database.wallets,
                    database.wallets.id.equalsExp(
                      database.transactions.walletId,
                    ),
                  ),
                ])
                ..where(database.transactions.cycleId.equals(cycle.id))
                ..where(database.transactions.type.equals(TransactionType.drip))
                ..where(database.wallets.type.equals(WalletType.savings));
          for (final row in await savingsDrips.get()) {
            savingsAllocatedThisCycle += row
                .readTable(database.transactions)
                .amount;
          }
        }
        final monthlySavingsPercent =
            cycle == null || cycle.netAllocatedAmount <= 0
            ? 0
            : (savingsAllocatedThisCycle * 100 ~/ cycle.netAllocatedAmount)
                  .clamp(0, 100);

        return RecapSummary(
          trustScore: trustScore,
          eligibleTransactionCount: eligibleCount,
          longestStreak: stats?.longestStreak ?? 0,
          streakFreezeAvailable: cycle?.streakFreezeAvailable ?? 0,
          monthlySavingsPercent: monthlySavingsPercent,
          mood: mood,
          antiBocosUnlocked: (stats?.longestStreak ?? 0) >= 7,
          ironHandUnlocked: ironHandUnlocked,
          accountantUnlocked: eligibleCount >= 5 && trustScore == 100,
          surplusMasterUnlocked: surplusSweeps.isNotEmpty,
        );
      });
});

String _todayKey() {
  final now = DateTime.now();
  return '${now.year.toString().padLeft(4, '0')}-'
      '${now.month.toString().padLeft(2, '0')}-'
      '${now.day.toString().padLeft(2, '0')}';
}

int _safeToSpend({required int balance, required DateTime endDate}) {
  final today = DateTime.now();
  final todayDateOnly = DateTime(today.year, today.month, today.day);
  final remainingDays = endDate.difference(todayDateOnly).inDays + 1;
  return balance ~/ (remainingDays < 1 ? 1 : remainingDays);
}
