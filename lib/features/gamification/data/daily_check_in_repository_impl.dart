import 'package:drift/drift.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/core/utils/safe_to_spend_calculator.dart';
import 'package:sakubu/features/gamification/domain/repositories/daily_check_in_repository.dart';

class DailyCheckInRepositoryImpl implements DailyCheckInRepository {
  DailyCheckInRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<void> markNoSpendToday({DateTime? now}) {
    final timestamp = now ?? DateTime.now();
    final dateKey = _dateKey(timestamp);

    return _database.transaction(() async {
      final cycle =
          await (_database.select(_database.monthlyCycles)
                ..where((row) => row.status.equals(CycleStatus.active)))
              .getSingleOrNull();
      if (cycle == null) {
        throw StateError('There is no active monthly cycle.');
      }

      final log = await (_database.select(
        _database.dailyLogs,
      )..where((row) => row.logDate.equals(dateKey))).getSingleOrNull();
      if (log?.status == 'NO_SPEND') {
        throw StateError('Today has already been checked in.');
      }
      if (log != null && log.totalOperationalSpent > 0) {
        throw StateError('A no-spend check-in is unavailable after spending.');
      }

      final stats = await (_database.select(
        _database.appStats,
      )..where((row) => row.id.equals(1))).getSingleOrNull();
      if (stats == null) {
        throw StateError('Gamification stats have not been initialized.');
      }

      if (log == null) {
        final operational = await (_database.select(
          _database.wallets,
        )..where((row) => row.type.equals(WalletType.operational))).getSingle();
        final dailyLimitSnapshot = calculateSafeToSpendToday(
          operationalBalance: operational.currentBalance,
          endDate: cycle.endDate,
          today: timestamp,
        );
        await _database
            .into(_database.dailyLogs)
            .insert(
              DailyLogsCompanion.insert(
                cycleId: cycle.id,
                logDate: dateKey,
                totalOperationalSpent: 0,
                dailyLimitSnapshot: dailyLimitSnapshot,
                status: const Value('NO_SPEND'),
              ),
            );
      } else {
        await (_database.update(_database.dailyLogs)
              ..where((row) => row.id.equals(log.id)))
            .write(const DailyLogsCompanion(status: Value('NO_SPEND')));
      }

      final currentStreak = stats.currentStreak + 1;
      await (_database.update(
        _database.appStats,
      )..where((row) => row.id.equals(stats.id))).write(
        AppStatsCompanion(
          currentStreak: Value(currentStreak),
          longestStreak: Value(
            currentStreak > stats.longestStreak
                ? currentStreak
                : stats.longestStreak,
          ),
        ),
      );
    });
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
