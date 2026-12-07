import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sakubu/core/database/app_database.dart';
import 'package:sakubu/core/database/database_values.dart';
import 'package:sakubu/features/ledger/data/ledger_repository_impl.dart';
import 'package:sakubu/features/recap/data/backup_service.dart';
import 'package:sakubu/features/vault/data/vault_repository_impl.dart';
import 'package:sakubu/features/vault/domain/entities/vault_setup.dart';

void main() {
  late AppDatabase database;
  final start = DateTime(2026, 1, 1);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  test('restores a validated snapshot atomically', () async {
    await VaultRepositoryImpl(database)
        .initialize(VaultSetup.beasiswaUnggulan(), now: start);
    final tables = <String, List<Map<String, Object?>>>{};
    for (final table in [
      'master_vaults',
      'monthly_cycles',
      'wallets',
      'transactions',
      'internal_debts',
      'daily_logs',
      'app_stats',
    ]) {
      final rows = await database.customSelect('SELECT * FROM $table').get();
      tables[table] = rows
          .map((row) => Map<String, Object?>.from(row.data))
          .toList();
    }

    final temporaryDirectory = await Directory.systemTemp.createTemp(
      'sakubu-backup-test-',
    );
    try {
      final file = File('${temporaryDirectory.path}\\backup.json');
      await file.writeAsString(
        jsonEncode({
          'format': 'sakubu_backup',
          'schemaVersion': 1,
          'exportedAt': start.toIso8601String(),
          'tables': tables,
        }),
      );
      final ledger = LedgerRepositoryImpl(database);
      await ledger.recordExpense(
        walletType: WalletType.operational,
        amount: 10000,
        categoryTag: 'Makan',
        now: start,
      );
      expect(await database.select(database.transactions).get(), hasLength(4));

      final service = BackupService(database);
      await service.validate(file);
      await service.restore(file);

      expect(await database.select(database.transactions).get(), hasLength(3));
      expect(
        (await (database.select(database.wallets)
                  ..where((row) => row.type.equals(WalletType.operational)))
                .getSingle())
            .currentBalance,
        1100000,
      );
    } finally {
      await temporaryDirectory.delete(recursive: true);
    }
  });

  test('rejects a backup with an unsupported schema version', () async {
    final temporaryDirectory = await Directory.systemTemp.createTemp(
      'sakubu-backup-invalid-',
    );
    try {
      final file = File('${temporaryDirectory.path}\\backup.json');
      await file.writeAsString(
        jsonEncode({
          'format': 'sakubu_backup',
          'schemaVersion': 99,
          'tables': const {},
        }),
      );

      await expectLater(
        BackupService(database).restore(file),
        throwsA(isA<FormatException>()),
      );
      expect(await database.select(database.masterVaults).get(), isEmpty);
    } finally {
      await temporaryDirectory.delete(recursive: true);
    }
  });
}
