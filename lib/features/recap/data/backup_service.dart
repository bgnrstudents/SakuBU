import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sakubu/core/database/app_database.dart';

class BackupService {
  BackupService(this._database);

  final AppDatabase _database;

  static const _formatName = 'sakubu_backup';
  static const _schemaVersion = 1;
  static const _tables = <String, List<String>>{
    'master_vaults': [
      'id',
      'name',
      'total_amount',
      'remaining_amount',
      'total_months',
      'remaining_months',
      'dorm_cost',
      'dorm_scheme',
      'split_operational_pct',
      'split_reward_pct',
      'split_savings_pct',
      'created_at',
    ],
    'monthly_cycles': [
      'id',
      'vault_id',
      'start_date',
      'end_date',
      'gross_drip_amount',
      'net_allocated_amount',
      'streak_freeze_available',
      'status',
    ],
    'wallets': [
      'id',
      'type',
      'initial_cycle_amount',
      'current_balance',
      'updated_at',
    ],
    'transactions': [
      'id',
      'wallet_id',
      'cycle_id',
      'amount',
      'type',
      'category_tag',
      'note',
      'verification_status',
      'receipt_path',
      'created_at',
    ],
    'internal_debts': [
      'id',
      'borrowed_in_cycle_id',
      'amount',
      'status',
      'created_at',
      'paid_at',
    ],
    'daily_logs': [
      'id',
      'cycle_id',
      'log_date',
      'total_operational_spent',
      'daily_limit_snapshot',
      'status',
    ],
    'app_stats': [
      'id',
      'current_streak',
      'longest_streak',
      'last_evaluated_date',
    ],
  };

  static const _deleteOrder = [
    'daily_logs',
    'internal_debts',
    'transactions',
    'wallets',
    'monthly_cycles',
    'master_vaults',
    'app_stats',
  ];
  static const _integerColumns = {
    'id',
    'total_amount',
    'remaining_amount',
    'total_months',
    'remaining_months',
    'dorm_cost',
    'split_operational_pct',
    'split_reward_pct',
    'split_savings_pct',
    'vault_id',
    'gross_drip_amount',
    'net_allocated_amount',
    'streak_freeze_available',
    'initial_cycle_amount',
    'current_balance',
    'wallet_id',
    'cycle_id',
    'amount',
    'borrowed_in_cycle_id',
    'total_operational_spent',
    'daily_limit_snapshot',
    'current_streak',
    'longest_streak',
  };
  static const _textColumns = {
    'name',
    'dorm_scheme',
    'status',
    'type',
    'category_tag',
    'note',
    'verification_status',
    'receipt_path',
    'log_date',
    'last_evaluated_date',
  };
  static const _dateTimeColumns = {
    'created_at',
    'start_date',
    'end_date',
    'updated_at',
    'paid_at',
  };
  static const _nullableColumns = {
    'initial_cycle_amount',
    'cycle_id',
    'note',
    'receipt_path',
    'paid_at',
  };

  Future<File> exportAndRotate() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final date = DateFormat('yyyyMMdd').format(DateTime.now());
    final file = File(p.join(appDocDir.path, '${_formatName}_$date.json'));
    final tableContents = <String, List<Map<String, Object?>>>{};

    for (final table in _tables.keys) {
      final rows = await _database.customSelect('SELECT * FROM $table').get();
      tableContents[table] = rows
          .map((row) => Map<String, Object?>.from(row.data))
          .toList();
    }

    final payload = {
      'format': _formatName,
      'schemaVersion': _schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'tables': tableContents,
    };
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload),
      flush: true,
    );
    await _rotateBackups(appDocDir);
    return file;
  }

  Future<void> restore(File file) async {
    final decoded = jsonDecode(await file.readAsString());
    final rowsByTable = _validatePayload(decoded);

    await _database.transaction(() async {
      for (final table in _deleteOrder) {
        await _database.customStatement('DELETE FROM $table');
      }

      for (final table in _tables.keys) {
        final columns = _tables[table]!;
        final placeholders = List.filled(columns.length, '?').join(', ');
        final columnList = columns.map((column) => '"$column"').join(', ');
        for (final row in rowsByTable[table]!) {
          final values = columns.map((column) => row[column]).toList();
          await _database.customStatement(
            'INSERT INTO "$table" ($columnList) VALUES ($placeholders)',
            values,
          );
        }
      }

      _database.notifyUpdates({
        for (final table in _database.allTables) TableUpdate.onTable(table),
      });
    });
  }

  Future<void> validate(File file) async {
    _validatePayload(jsonDecode(await file.readAsString()));
  }

  Map<String, List<Map<String, Object?>>> _validatePayload(Object? decoded) {
    if (decoded is! Map<String, dynamic> ||
        decoded['format'] != _formatName ||
        decoded['schemaVersion'] != _schemaVersion ||
        decoded['exportedAt'] is! String ||
        DateTime.tryParse(decoded['exportedAt'] as String) == null ||
        decoded['tables'] is! Map<String, dynamic>) {
      throw const FormatException('Format backup SakuBU tidak dikenali.');
    }

    final tables = decoded['tables'] as Map<String, dynamic>;
    if (tables.keys.toSet().difference(_tables.keys.toSet()).isNotEmpty ||
        _tables.keys.toSet().difference(tables.keys.toSet()).isNotEmpty) {
      throw const FormatException('Struktur tabel backup tidak lengkap.');
    }

    final result = <String, List<Map<String, Object?>>>{};
    for (final entry in _tables.entries) {
      final rawRows = tables[entry.key];
      if (rawRows is! List) {
        throw FormatException('Isi tabel ${entry.key} tidak valid.');
      }
      final rows = <Map<String, Object?>>[];
      for (final rawRow in rawRows) {
        if (rawRow is! Map<String, dynamic> ||
            rawRow.keys.toSet().difference(entry.value.toSet()).isNotEmpty ||
            entry.value.toSet().difference(rawRow.keys.toSet()).isNotEmpty) {
          throw FormatException('Kolom tabel ${entry.key} tidak valid.');
        }
        for (final value in rawRow.values) {
          if (value != null && value is! int && value is! String) {
            throw FormatException('Nilai tabel ${entry.key} tidak valid.');
          }
        }
        for (final column in entry.value) {
          final value = rawRow[column];
          if (value == null) {
            if (!_nullableColumns.contains(column)) {
              throw FormatException('Kolom $column tidak boleh kosong.');
            }
          } else if (_integerColumns.contains(column) && value is! int) {
            throw FormatException('Kolom $column harus berupa bilangan bulat.');
          } else if (_textColumns.contains(column) && value is! String) {
            throw FormatException('Kolom $column harus berupa teks.');
          } else if (_dateTimeColumns.contains(column) &&
              value is! int &&
              value is! String) {
            throw FormatException('Kolom $column bukan tanggal yang valid.');
          }
        }
        rows.add(Map<String, Object?>.from(rawRow));
      }
      result[entry.key] = rows;
    }

    final vaults = result['master_vaults']!;
    final wallets = result['wallets']!;
    final cycles = result['monthly_cycles']!;
    final stats = result['app_stats']!;
    const expectedWalletTypes = {
      'OPERATIONAL',
      'SELF_REWARD',
      'SAVINGS',
      'ACADEMIC',
    };
    if (vaults.length != 1 ||
        stats.length != 1 ||
        stats.single['id'] != 1 ||
        wallets.length != expectedWalletTypes.length ||
        wallets.map((wallet) => wallet['type']).toSet().length !=
            expectedWalletTypes.length ||
        !wallets
            .map((wallet) => wallet['type'])
            .toSet()
            .containsAll(expectedWalletTypes) ||
        cycles.where((cycle) => cycle['status'] == 'ACTIVE').length != 1) {
      throw const FormatException('Data inti backup SakuBU tidak lengkap.');
    }

    return result;
  }

  Future<void> _rotateBackups(Directory directory) async {
    final backups = await directory
        .list()
        .where(
          (entity) =>
              entity is File &&
              p.basename(entity.path).startsWith('${_formatName}_') &&
              p.extension(entity.path) == '.json',
        )
        .cast<File>()
        .toList();
    backups.sort(
      (left, right) =>
          right.statSync().modified.compareTo(left.statSync().modified),
    );
    for (final obsolete in backups.skip(5)) {
      await obsolete.delete();
    }
  }
}
