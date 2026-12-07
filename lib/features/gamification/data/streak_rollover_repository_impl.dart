import 'package:drift/drift.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/features/gamification/domain/repositories/streak_rollover_repository.dart';
import 'package:sakubu/features/vault/domain/repositories/vault_repository.dart';

class StreakRolloverRepositoryImpl implements StreakRolloverRepository {
  StreakRolloverRepositoryImpl(this._database, this._vaultRepository);

  final AppDatabase _database;
  final VaultRepository _vaultRepository;

  @override
  Future<void> evaluatePastDays({DateTime? now}) async {
    final timestamp = now ?? DateTime.now();
    final today = DateTime(timestamp.year, timestamp.month, timestamp.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final shouldRunMonthlyDrip = await _database.transaction(() async {
      final stats = await (_database.select(
        _database.appStats,
      )..where((row) => row.id.equals(1))).getSingleOrNull();
      if (stats == null) {
        throw StateError('Gamification stats have not been initialized.');
      }

      final cycle =
          await (_database.select(_database.monthlyCycles)
                ..where((row) => row.status.equals(CycleStatus.active)))
              .getSingleOrNull();
      if (cycle == null) {
        throw StateError('There is no active monthly cycle.');
      }
      final vault = await (_database.select(
        _database.masterVaults,
      )..where((row) => row.id.equals(cycle.vaultId))).getSingle();

      var currentStreak = stats.currentStreak;
      var longestStreak = stats.longestStreak;
      var freezeAvailable = cycle.streakFreezeAvailable;
      final lastEvaluatedDate = DateTime.parse(stats.lastEvaluatedDate);
      var evaluationDate = DateTime(
        lastEvaluatedDate.year,
        lastEvaluatedDate.month,
        lastEvaluatedDate.day,
      );

      while (!evaluationDate.isAfter(yesterday)) {
        final dateKey = _dateKey(evaluationDate);
        final log = await (_database.select(
          _database.dailyLogs,
        )..where((row) => row.logDate.equals(dateKey))).getSingleOrNull();

        if (log?.status == 'SAFE' ||
            log?.status == 'FROZEN' ||
            log?.status == 'OVERBUDGET') {
          evaluationDate = evaluationDate.add(const Duration(days: 1));
          continue;
        }

        final hasNoSpendCheckIn = log?.status == 'NO_SPEND';
        final spend = log?.totalOperationalSpent ?? 0;
        final dailyLimit = log?.dailyLimitSnapshot ?? 0;
        final isSafe = hasNoSpendCheckIn || (spend > 0 && spend <= dailyLimit);
        final dayCycleId =
            log?.cycleId ?? await _cycleIdForDate(evaluationDate) ?? cycle.id;

        if (isSafe) {
          // A no-spend check-in already increments the streak when recorded.
          if (!hasNoSpendCheckIn) {
            currentStreak++;
            if (currentStreak > longestStreak) {
              longestStreak = currentStreak;
            }
          }
          if (log != null) {
            await (_database.update(_database.dailyLogs)
                  ..where((row) => row.id.equals(log.id)))
                .write(const DailyLogsCompanion(status: Value('SAFE')));
          }
        } else if (freezeAvailable > 0) {
          freezeAvailable = 0;
          await (_database.update(
            _database.monthlyCycles,
          )..where((row) => row.id.equals(cycle.id))).write(
            const MonthlyCyclesCompanion(streakFreezeAvailable: Value(0)),
          );
          await _writeMissedDay(
            log: log,
            cycleId: dayCycleId,
            dateKey: dateKey,
            status: 'FROZEN',
          );
        } else {
          currentStreak = 0;
          await _writeMissedDay(
            log: log,
            cycleId: dayCycleId,
            dateKey: dateKey,
            status: 'OVERBUDGET',
          );
        }

        evaluationDate = evaluationDate.add(const Duration(days: 1));
      }

      final updateLastEvaluatedDate = !yesterday.isBefore(
        DateTime(
          lastEvaluatedDate.year,
          lastEvaluatedDate.month,
          lastEvaluatedDate.day,
        ),
      );
      await (_database.update(
        _database.appStats,
      )..where((row) => row.id.equals(stats.id))).write(
        AppStatsCompanion(
          currentStreak: Value(currentStreak),
          longestStreak: Value(longestStreak),
          lastEvaluatedDate: updateLastEvaluatedDate
              ? Value(_dateKey(yesterday))
              : const Value.absent(),
        ),
      );

      return timestamp.isAfter(cycle.endDate) && vault.remainingMonths > 0;
    });

    if (shouldRunMonthlyDrip) {
      await _vaultRepository.executeMonthlyDrip(now: timestamp);
    }
  }

  Future<int?> _cycleIdForDate(DateTime date) async {
    final nextDay = date.add(const Duration(days: 1));
    final matchingCycle =
        await (_database.select(_database.monthlyCycles)
              ..where(
                (row) =>
                    row.startDate.isSmallerThanValue(nextDay) &
                    row.endDate.isBiggerOrEqualValue(date),
              )
              ..orderBy([(row) => OrderingTerm.desc(row.startDate)])
              ..limit(1))
            .getSingleOrNull();
    return matchingCycle?.id;
  }

  Future<void> _writeMissedDay({
    required DailyLog? log,
    required int cycleId,
    required String dateKey,
    required String status,
  }) async {
    if (log == null) {
      await _database
          .into(_database.dailyLogs)
          .insert(
            DailyLogsCompanion.insert(
              cycleId: cycleId,
              logDate: dateKey,
              totalOperationalSpent: 0,
              dailyLimitSnapshot: 0,
              status: Value(status),
            ),
          );
      return;
    }
    await (_database.update(_database.dailyLogs)
          ..where((row) => row.id.equals(log.id)))
        .write(DailyLogsCompanion(status: Value(status)));
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
