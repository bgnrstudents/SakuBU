import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class MasterVaults extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get totalAmount => integer()();
  IntColumn get remainingAmount => integer()();
  IntColumn get totalMonths => integer()();
  IntColumn get remainingMonths => integer()();
  IntColumn get dormCost => integer().withDefault(const Constant(0))();
  TextColumn get dormScheme => text()();
  IntColumn get splitOperationalPct =>
      integer().withDefault(const Constant(55))();
  IntColumn get splitRewardPct => integer().withDefault(const Constant(10))();
  IntColumn get splitSavingsPct => integer().withDefault(const Constant(35))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class MonthlyCycles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vaultId => integer().references(MasterVaults, #id)();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  IntColumn get grossDripAmount => integer()();
  IntColumn get netAllocatedAmount => integer()();
  IntColumn get streakFreezeAvailable =>
      integer().withDefault(const Constant(1))();
  TextColumn get status => text().withDefault(const Constant('ACTIVE'))();
}

class Wallets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text().unique()();
  IntColumn get initialCycleAmount => integer().nullable()();
  IntColumn get currentBalance => integer()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get walletId => integer().references(Wallets, #id)();
  IntColumn get cycleId =>
      integer().nullable().references(MonthlyCycles, #id)();
  IntColumn get amount => integer()();
  TextColumn get type => text()();
  TextColumn get categoryTag => text()();
  TextColumn get note => text().nullable()();
  TextColumn get verificationStatus =>
      text().withDefault(const Constant('UNVERIFIED'))();
  TextColumn get receiptPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class InternalDebts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get borrowedInCycleId => integer().references(MonthlyCycles, #id)();
  IntColumn get amount => integer()();
  TextColumn get status => text().withDefault(const Constant('UNPAID'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get paidAt => dateTime().nullable()();
}

@TableIndex(
  name: 'daily_logs_log_date_unique',
  columns: {#logDate},
  unique: true,
)
class DailyLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cycleId => integer().references(MonthlyCycles, #id)();
  TextColumn get logDate => text()();
  IntColumn get totalOperationalSpent => integer()();
  IntColumn get dailyLimitSnapshot => integer()();
  TextColumn get status => text().withDefault(const Constant('PENDING'))();
}

class AppStats extends Table {
  IntColumn get id => integer()();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get longestStreak => integer().withDefault(const Constant(0))();
  TextColumn get lastEvaluatedDate => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    MasterVaults,
    MonthlyCycles,
    Wallets,
    Transactions,
    InternalDebts,
    DailyLogs,
    AppStats,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  static Future<AppDatabase> open() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'sakubu.sqlite'));
    return AppDatabase(NativeDatabase.createInBackground(file));
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
