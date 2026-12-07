import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/features/gamification/data/daily_check_in_repository_impl.dart';
import 'package:sakubu/features/gamification/data/streak_rollover_repository_impl.dart';
import 'package:sakubu/features/vault/data/vault_repository_impl.dart';
import 'package:sakubu/features/vault/domain/entities/vault_setup.dart';

void main() {
  late AppDatabase database;
  late VaultRepositoryImpl vaultRepository;
  late StreakRolloverRepositoryImpl rolloverRepository;
  final start = DateTime(2026, 1, 1);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    vaultRepository = VaultRepositoryImpl(database);
    rolloverRepository = StreakRolloverRepositoryImpl(
      database,
      vaultRepository,
    );
  });

  tearDown(() async {
    await database.close();
  });

  test('marks a within-limit day SAFE and advances the streak', () async {
    await vaultRepository.initialize(VaultSetup.beasiswaUnggulan(), now: start);
    final cycle = await database.select(database.monthlyCycles).getSingle();
    await database
        .into(database.dailyLogs)
        .insert(
          DailyLogsCompanion.insert(
            cycleId: cycle.id,
            logDate: '2026-01-01',
            totalOperationalSpent: 4000,
            dailyLimitSnapshot: 5000,
          ),
        );
    await (database.update(
      database.appStats,
    )..where((row) => row.id.equals(1))).write(
      const AppStatsCompanion(currentStreak: Value(2), longestStreak: Value(3)),
    );

    await rolloverRepository.evaluatePastDays(now: DateTime(2026, 1, 2));

    final log = await database.select(database.dailyLogs).getSingle();
    final stats = await database.select(database.appStats).getSingle();
    expect(log.status, 'SAFE');
    expect(stats.currentStreak, 3);
    expect(stats.longestStreak, 3);
    expect(stats.lastEvaluatedDate, '2026-01-01');
  });

  test('does not count a no-spend check-in twice during rollover', () async {
    await vaultRepository.initialize(VaultSetup.beasiswaUnggulan(), now: start);
    await DailyCheckInRepositoryImpl(database).markNoSpendToday(now: start);

    await rolloverRepository.evaluatePastDays(now: DateTime(2026, 1, 2));

    final log = await database.select(database.dailyLogs).getSingle();
    final stats = await database.select(database.appStats).getSingle();
    expect(log.status, 'SAFE');
    expect(stats.currentStreak, 1);
  });

  test('uses Kartu Kebal for an unlogged missed day', () async {
    await vaultRepository.initialize(VaultSetup.beasiswaUnggulan(), now: start);
    await (database.update(database.appStats)..where((row) => row.id.equals(1)))
        .write(const AppStatsCompanion(currentStreak: Value(4)));

    await rolloverRepository.evaluatePastDays(now: DateTime(2026, 1, 2));

    final cycle = await database.select(database.monthlyCycles).getSingle();
    final log = await database.select(database.dailyLogs).getSingle();
    final stats = await database.select(database.appStats).getSingle();
    expect(log.status, 'FROZEN');
    expect(cycle.streakFreezeAvailable, 0);
    expect(stats.currentStreak, 4);
  });

  test(
    'marks an overbudget day and resets streak when freeze is spent',
    () async {
      await vaultRepository.initialize(
        VaultSetup.beasiswaUnggulan(),
        now: start,
      );
      final cycle = await database.select(database.monthlyCycles).getSingle();
      await (database.update(database.monthlyCycles)
            ..where((row) => row.id.equals(cycle.id)))
          .write(const MonthlyCyclesCompanion(streakFreezeAvailable: Value(0)));
      await database
          .into(database.dailyLogs)
          .insert(
            DailyLogsCompanion.insert(
              cycleId: cycle.id,
              logDate: '2026-01-01',
              totalOperationalSpent: 6000,
              dailyLimitSnapshot: 5000,
            ),
          );
      await (database.update(database.appStats)
            ..where((row) => row.id.equals(1)))
          .write(const AppStatsCompanion(currentStreak: Value(4)));

      await rolloverRepository.evaluatePastDays(now: DateTime(2026, 1, 2));

      final log = await database.select(database.dailyLogs).getSingle();
      final stats = await database.select(database.appStats).getSingle();
      expect(log.status, 'OVERBUDGET');
      expect(stats.currentStreak, 0);
    },
  );

  test('runs the next monthly drip after an expired cycle', () async {
    await vaultRepository.initialize(VaultSetup.beasiswaUnggulan(), now: start);
    final oldCycle = await database.select(database.monthlyCycles).getSingle();
    await (database.update(database.monthlyCycles)
          ..where((row) => row.id.equals(oldCycle.id)))
        .write(MonthlyCyclesCompanion(endDate: Value(DateTime(2026, 1, 1))));

    await rolloverRepository.evaluatePastDays(now: DateTime(2026, 1, 2));

    final cycles = await database.select(database.monthlyCycles).get();
    final activeCycles = cycles.where((cycle) => cycle.status == 'ACTIVE');
    final vault = await database.select(database.masterVaults).getSingle();
    expect(cycles, hasLength(2));
    expect(activeCycles, hasLength(1));
    expect(vault.remainingMonths, 4);
  });
}
