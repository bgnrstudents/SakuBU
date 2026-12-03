// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MasterVaultsTable extends MasterVaults
    with TableInfo<$MasterVaultsTable, MasterVault> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MasterVaultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<int> totalAmount = GeneratedColumn<int>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingAmountMeta = const VerificationMeta(
    'remainingAmount',
  );
  @override
  late final GeneratedColumn<int> remainingAmount = GeneratedColumn<int>(
    'remaining_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMonthsMeta = const VerificationMeta(
    'totalMonths',
  );
  @override
  late final GeneratedColumn<int> totalMonths = GeneratedColumn<int>(
    'total_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingMonthsMeta = const VerificationMeta(
    'remainingMonths',
  );
  @override
  late final GeneratedColumn<int> remainingMonths = GeneratedColumn<int>(
    'remaining_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dormCostMeta = const VerificationMeta(
    'dormCost',
  );
  @override
  late final GeneratedColumn<int> dormCost = GeneratedColumn<int>(
    'dorm_cost',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dormSchemeMeta = const VerificationMeta(
    'dormScheme',
  );
  @override
  late final GeneratedColumn<String> dormScheme = GeneratedColumn<String>(
    'dorm_scheme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _splitOperationalPctMeta =
      const VerificationMeta('splitOperationalPct');
  @override
  late final GeneratedColumn<int> splitOperationalPct = GeneratedColumn<int>(
    'split_operational_pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(55),
  );
  static const VerificationMeta _splitRewardPctMeta = const VerificationMeta(
    'splitRewardPct',
  );
  @override
  late final GeneratedColumn<int> splitRewardPct = GeneratedColumn<int>(
    'split_reward_pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _splitSavingsPctMeta = const VerificationMeta(
    'splitSavingsPct',
  );
  @override
  late final GeneratedColumn<int> splitSavingsPct = GeneratedColumn<int>(
    'split_savings_pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(35),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    totalAmount,
    remainingAmount,
    totalMonths,
    remainingMonths,
    dormCost,
    dormScheme,
    splitOperationalPct,
    splitRewardPct,
    splitSavingsPct,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'master_vaults';
  @override
  VerificationContext validateIntegrity(
    Insertable<MasterVault> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('remaining_amount')) {
      context.handle(
        _remainingAmountMeta,
        remainingAmount.isAcceptableOrUnknown(
          data['remaining_amount']!,
          _remainingAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingAmountMeta);
    }
    if (data.containsKey('total_months')) {
      context.handle(
        _totalMonthsMeta,
        totalMonths.isAcceptableOrUnknown(
          data['total_months']!,
          _totalMonthsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalMonthsMeta);
    }
    if (data.containsKey('remaining_months')) {
      context.handle(
        _remainingMonthsMeta,
        remainingMonths.isAcceptableOrUnknown(
          data['remaining_months']!,
          _remainingMonthsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingMonthsMeta);
    }
    if (data.containsKey('dorm_cost')) {
      context.handle(
        _dormCostMeta,
        dormCost.isAcceptableOrUnknown(data['dorm_cost']!, _dormCostMeta),
      );
    }
    if (data.containsKey('dorm_scheme')) {
      context.handle(
        _dormSchemeMeta,
        dormScheme.isAcceptableOrUnknown(data['dorm_scheme']!, _dormSchemeMeta),
      );
    } else if (isInserting) {
      context.missing(_dormSchemeMeta);
    }
    if (data.containsKey('split_operational_pct')) {
      context.handle(
        _splitOperationalPctMeta,
        splitOperationalPct.isAcceptableOrUnknown(
          data['split_operational_pct']!,
          _splitOperationalPctMeta,
        ),
      );
    }
    if (data.containsKey('split_reward_pct')) {
      context.handle(
        _splitRewardPctMeta,
        splitRewardPct.isAcceptableOrUnknown(
          data['split_reward_pct']!,
          _splitRewardPctMeta,
        ),
      );
    }
    if (data.containsKey('split_savings_pct')) {
      context.handle(
        _splitSavingsPctMeta,
        splitSavingsPct.isAcceptableOrUnknown(
          data['split_savings_pct']!,
          _splitSavingsPctMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MasterVault map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasterVault(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_amount'],
      )!,
      remainingAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remaining_amount'],
      )!,
      totalMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_months'],
      )!,
      remainingMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remaining_months'],
      )!,
      dormCost: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dorm_cost'],
      )!,
      dormScheme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dorm_scheme'],
      )!,
      splitOperationalPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_operational_pct'],
      )!,
      splitRewardPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_reward_pct'],
      )!,
      splitSavingsPct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_savings_pct'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MasterVaultsTable createAlias(String alias) {
    return $MasterVaultsTable(attachedDatabase, alias);
  }
}

class MasterVault extends DataClass implements Insertable<MasterVault> {
  final int id;
  final String name;
  final int totalAmount;
  final int remainingAmount;
  final int totalMonths;
  final int remainingMonths;
  final int dormCost;
  final String dormScheme;
  final int splitOperationalPct;
  final int splitRewardPct;
  final int splitSavingsPct;
  final DateTime createdAt;
  const MasterVault({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.remainingAmount,
    required this.totalMonths,
    required this.remainingMonths,
    required this.dormCost,
    required this.dormScheme,
    required this.splitOperationalPct,
    required this.splitRewardPct,
    required this.splitSavingsPct,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['total_amount'] = Variable<int>(totalAmount);
    map['remaining_amount'] = Variable<int>(remainingAmount);
    map['total_months'] = Variable<int>(totalMonths);
    map['remaining_months'] = Variable<int>(remainingMonths);
    map['dorm_cost'] = Variable<int>(dormCost);
    map['dorm_scheme'] = Variable<String>(dormScheme);
    map['split_operational_pct'] = Variable<int>(splitOperationalPct);
    map['split_reward_pct'] = Variable<int>(splitRewardPct);
    map['split_savings_pct'] = Variable<int>(splitSavingsPct);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MasterVaultsCompanion toCompanion(bool nullToAbsent) {
    return MasterVaultsCompanion(
      id: Value(id),
      name: Value(name),
      totalAmount: Value(totalAmount),
      remainingAmount: Value(remainingAmount),
      totalMonths: Value(totalMonths),
      remainingMonths: Value(remainingMonths),
      dormCost: Value(dormCost),
      dormScheme: Value(dormScheme),
      splitOperationalPct: Value(splitOperationalPct),
      splitRewardPct: Value(splitRewardPct),
      splitSavingsPct: Value(splitSavingsPct),
      createdAt: Value(createdAt),
    );
  }

  factory MasterVault.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MasterVault(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      totalAmount: serializer.fromJson<int>(json['totalAmount']),
      remainingAmount: serializer.fromJson<int>(json['remainingAmount']),
      totalMonths: serializer.fromJson<int>(json['totalMonths']),
      remainingMonths: serializer.fromJson<int>(json['remainingMonths']),
      dormCost: serializer.fromJson<int>(json['dormCost']),
      dormScheme: serializer.fromJson<String>(json['dormScheme']),
      splitOperationalPct: serializer.fromJson<int>(
        json['splitOperationalPct'],
      ),
      splitRewardPct: serializer.fromJson<int>(json['splitRewardPct']),
      splitSavingsPct: serializer.fromJson<int>(json['splitSavingsPct']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'totalAmount': serializer.toJson<int>(totalAmount),
      'remainingAmount': serializer.toJson<int>(remainingAmount),
      'totalMonths': serializer.toJson<int>(totalMonths),
      'remainingMonths': serializer.toJson<int>(remainingMonths),
      'dormCost': serializer.toJson<int>(dormCost),
      'dormScheme': serializer.toJson<String>(dormScheme),
      'splitOperationalPct': serializer.toJson<int>(splitOperationalPct),
      'splitRewardPct': serializer.toJson<int>(splitRewardPct),
      'splitSavingsPct': serializer.toJson<int>(splitSavingsPct),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MasterVault copyWith({
    int? id,
    String? name,
    int? totalAmount,
    int? remainingAmount,
    int? totalMonths,
    int? remainingMonths,
    int? dormCost,
    String? dormScheme,
    int? splitOperationalPct,
    int? splitRewardPct,
    int? splitSavingsPct,
    DateTime? createdAt,
  }) => MasterVault(
    id: id ?? this.id,
    name: name ?? this.name,
    totalAmount: totalAmount ?? this.totalAmount,
    remainingAmount: remainingAmount ?? this.remainingAmount,
    totalMonths: totalMonths ?? this.totalMonths,
    remainingMonths: remainingMonths ?? this.remainingMonths,
    dormCost: dormCost ?? this.dormCost,
    dormScheme: dormScheme ?? this.dormScheme,
    splitOperationalPct: splitOperationalPct ?? this.splitOperationalPct,
    splitRewardPct: splitRewardPct ?? this.splitRewardPct,
    splitSavingsPct: splitSavingsPct ?? this.splitSavingsPct,
    createdAt: createdAt ?? this.createdAt,
  );
  MasterVault copyWithCompanion(MasterVaultsCompanion data) {
    return MasterVault(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      remainingAmount: data.remainingAmount.present
          ? data.remainingAmount.value
          : this.remainingAmount,
      totalMonths: data.totalMonths.present
          ? data.totalMonths.value
          : this.totalMonths,
      remainingMonths: data.remainingMonths.present
          ? data.remainingMonths.value
          : this.remainingMonths,
      dormCost: data.dormCost.present ? data.dormCost.value : this.dormCost,
      dormScheme: data.dormScheme.present
          ? data.dormScheme.value
          : this.dormScheme,
      splitOperationalPct: data.splitOperationalPct.present
          ? data.splitOperationalPct.value
          : this.splitOperationalPct,
      splitRewardPct: data.splitRewardPct.present
          ? data.splitRewardPct.value
          : this.splitRewardPct,
      splitSavingsPct: data.splitSavingsPct.present
          ? data.splitSavingsPct.value
          : this.splitSavingsPct,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterVault(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('remainingAmount: $remainingAmount, ')
          ..write('totalMonths: $totalMonths, ')
          ..write('remainingMonths: $remainingMonths, ')
          ..write('dormCost: $dormCost, ')
          ..write('dormScheme: $dormScheme, ')
          ..write('splitOperationalPct: $splitOperationalPct, ')
          ..write('splitRewardPct: $splitRewardPct, ')
          ..write('splitSavingsPct: $splitSavingsPct, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    totalAmount,
    remainingAmount,
    totalMonths,
    remainingMonths,
    dormCost,
    dormScheme,
    splitOperationalPct,
    splitRewardPct,
    splitSavingsPct,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterVault &&
          other.id == this.id &&
          other.name == this.name &&
          other.totalAmount == this.totalAmount &&
          other.remainingAmount == this.remainingAmount &&
          other.totalMonths == this.totalMonths &&
          other.remainingMonths == this.remainingMonths &&
          other.dormCost == this.dormCost &&
          other.dormScheme == this.dormScheme &&
          other.splitOperationalPct == this.splitOperationalPct &&
          other.splitRewardPct == this.splitRewardPct &&
          other.splitSavingsPct == this.splitSavingsPct &&
          other.createdAt == this.createdAt);
}

class MasterVaultsCompanion extends UpdateCompanion<MasterVault> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> totalAmount;
  final Value<int> remainingAmount;
  final Value<int> totalMonths;
  final Value<int> remainingMonths;
  final Value<int> dormCost;
  final Value<String> dormScheme;
  final Value<int> splitOperationalPct;
  final Value<int> splitRewardPct;
  final Value<int> splitSavingsPct;
  final Value<DateTime> createdAt;
  const MasterVaultsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.remainingAmount = const Value.absent(),
    this.totalMonths = const Value.absent(),
    this.remainingMonths = const Value.absent(),
    this.dormCost = const Value.absent(),
    this.dormScheme = const Value.absent(),
    this.splitOperationalPct = const Value.absent(),
    this.splitRewardPct = const Value.absent(),
    this.splitSavingsPct = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MasterVaultsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int totalAmount,
    required int remainingAmount,
    required int totalMonths,
    required int remainingMonths,
    this.dormCost = const Value.absent(),
    required String dormScheme,
    this.splitOperationalPct = const Value.absent(),
    this.splitRewardPct = const Value.absent(),
    this.splitSavingsPct = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       totalAmount = Value(totalAmount),
       remainingAmount = Value(remainingAmount),
       totalMonths = Value(totalMonths),
       remainingMonths = Value(remainingMonths),
       dormScheme = Value(dormScheme);
  static Insertable<MasterVault> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? totalAmount,
    Expression<int>? remainingAmount,
    Expression<int>? totalMonths,
    Expression<int>? remainingMonths,
    Expression<int>? dormCost,
    Expression<String>? dormScheme,
    Expression<int>? splitOperationalPct,
    Expression<int>? splitRewardPct,
    Expression<int>? splitSavingsPct,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (remainingAmount != null) 'remaining_amount': remainingAmount,
      if (totalMonths != null) 'total_months': totalMonths,
      if (remainingMonths != null) 'remaining_months': remainingMonths,
      if (dormCost != null) 'dorm_cost': dormCost,
      if (dormScheme != null) 'dorm_scheme': dormScheme,
      if (splitOperationalPct != null)
        'split_operational_pct': splitOperationalPct,
      if (splitRewardPct != null) 'split_reward_pct': splitRewardPct,
      if (splitSavingsPct != null) 'split_savings_pct': splitSavingsPct,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MasterVaultsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? totalAmount,
    Value<int>? remainingAmount,
    Value<int>? totalMonths,
    Value<int>? remainingMonths,
    Value<int>? dormCost,
    Value<String>? dormScheme,
    Value<int>? splitOperationalPct,
    Value<int>? splitRewardPct,
    Value<int>? splitSavingsPct,
    Value<DateTime>? createdAt,
  }) {
    return MasterVaultsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      totalAmount: totalAmount ?? this.totalAmount,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      totalMonths: totalMonths ?? this.totalMonths,
      remainingMonths: remainingMonths ?? this.remainingMonths,
      dormCost: dormCost ?? this.dormCost,
      dormScheme: dormScheme ?? this.dormScheme,
      splitOperationalPct: splitOperationalPct ?? this.splitOperationalPct,
      splitRewardPct: splitRewardPct ?? this.splitRewardPct,
      splitSavingsPct: splitSavingsPct ?? this.splitSavingsPct,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<int>(totalAmount.value);
    }
    if (remainingAmount.present) {
      map['remaining_amount'] = Variable<int>(remainingAmount.value);
    }
    if (totalMonths.present) {
      map['total_months'] = Variable<int>(totalMonths.value);
    }
    if (remainingMonths.present) {
      map['remaining_months'] = Variable<int>(remainingMonths.value);
    }
    if (dormCost.present) {
      map['dorm_cost'] = Variable<int>(dormCost.value);
    }
    if (dormScheme.present) {
      map['dorm_scheme'] = Variable<String>(dormScheme.value);
    }
    if (splitOperationalPct.present) {
      map['split_operational_pct'] = Variable<int>(splitOperationalPct.value);
    }
    if (splitRewardPct.present) {
      map['split_reward_pct'] = Variable<int>(splitRewardPct.value);
    }
    if (splitSavingsPct.present) {
      map['split_savings_pct'] = Variable<int>(splitSavingsPct.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MasterVaultsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('remainingAmount: $remainingAmount, ')
          ..write('totalMonths: $totalMonths, ')
          ..write('remainingMonths: $remainingMonths, ')
          ..write('dormCost: $dormCost, ')
          ..write('dormScheme: $dormScheme, ')
          ..write('splitOperationalPct: $splitOperationalPct, ')
          ..write('splitRewardPct: $splitRewardPct, ')
          ..write('splitSavingsPct: $splitSavingsPct, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MonthlyCyclesTable extends MonthlyCycles
    with TableInfo<$MonthlyCyclesTable, MonthlyCycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyCyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _vaultIdMeta = const VerificationMeta(
    'vaultId',
  );
  @override
  late final GeneratedColumn<int> vaultId = GeneratedColumn<int>(
    'vault_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES master_vaults (id)',
    ),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grossDripAmountMeta = const VerificationMeta(
    'grossDripAmount',
  );
  @override
  late final GeneratedColumn<int> grossDripAmount = GeneratedColumn<int>(
    'gross_drip_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netAllocatedAmountMeta =
      const VerificationMeta('netAllocatedAmount');
  @override
  late final GeneratedColumn<int> netAllocatedAmount = GeneratedColumn<int>(
    'net_allocated_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streakFreezeAvailableMeta =
      const VerificationMeta('streakFreezeAvailable');
  @override
  late final GeneratedColumn<int> streakFreezeAvailable = GeneratedColumn<int>(
    'streak_freeze_available',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ACTIVE'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vaultId,
    startDate,
    endDate,
    grossDripAmount,
    netAllocatedAmount,
    streakFreezeAvailable,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_cycles';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyCycle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vault_id')) {
      context.handle(
        _vaultIdMeta,
        vaultId.isAcceptableOrUnknown(data['vault_id']!, _vaultIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vaultIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('gross_drip_amount')) {
      context.handle(
        _grossDripAmountMeta,
        grossDripAmount.isAcceptableOrUnknown(
          data['gross_drip_amount']!,
          _grossDripAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossDripAmountMeta);
    }
    if (data.containsKey('net_allocated_amount')) {
      context.handle(
        _netAllocatedAmountMeta,
        netAllocatedAmount.isAcceptableOrUnknown(
          data['net_allocated_amount']!,
          _netAllocatedAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netAllocatedAmountMeta);
    }
    if (data.containsKey('streak_freeze_available')) {
      context.handle(
        _streakFreezeAvailableMeta,
        streakFreezeAvailable.isAcceptableOrUnknown(
          data['streak_freeze_available']!,
          _streakFreezeAvailableMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonthlyCycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyCycle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      vaultId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vault_id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      grossDripAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_drip_amount'],
      )!,
      netAllocatedAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_allocated_amount'],
      )!,
      streakFreezeAvailable: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}streak_freeze_available'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $MonthlyCyclesTable createAlias(String alias) {
    return $MonthlyCyclesTable(attachedDatabase, alias);
  }
}

class MonthlyCycle extends DataClass implements Insertable<MonthlyCycle> {
  final int id;
  final int vaultId;
  final DateTime startDate;
  final DateTime endDate;
  final int grossDripAmount;
  final int netAllocatedAmount;
  final int streakFreezeAvailable;
  final String status;
  const MonthlyCycle({
    required this.id,
    required this.vaultId,
    required this.startDate,
    required this.endDate,
    required this.grossDripAmount,
    required this.netAllocatedAmount,
    required this.streakFreezeAvailable,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vault_id'] = Variable<int>(vaultId);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['gross_drip_amount'] = Variable<int>(grossDripAmount);
    map['net_allocated_amount'] = Variable<int>(netAllocatedAmount);
    map['streak_freeze_available'] = Variable<int>(streakFreezeAvailable);
    map['status'] = Variable<String>(status);
    return map;
  }

  MonthlyCyclesCompanion toCompanion(bool nullToAbsent) {
    return MonthlyCyclesCompanion(
      id: Value(id),
      vaultId: Value(vaultId),
      startDate: Value(startDate),
      endDate: Value(endDate),
      grossDripAmount: Value(grossDripAmount),
      netAllocatedAmount: Value(netAllocatedAmount),
      streakFreezeAvailable: Value(streakFreezeAvailable),
      status: Value(status),
    );
  }

  factory MonthlyCycle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyCycle(
      id: serializer.fromJson<int>(json['id']),
      vaultId: serializer.fromJson<int>(json['vaultId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      grossDripAmount: serializer.fromJson<int>(json['grossDripAmount']),
      netAllocatedAmount: serializer.fromJson<int>(json['netAllocatedAmount']),
      streakFreezeAvailable: serializer.fromJson<int>(
        json['streakFreezeAvailable'],
      ),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vaultId': serializer.toJson<int>(vaultId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'grossDripAmount': serializer.toJson<int>(grossDripAmount),
      'netAllocatedAmount': serializer.toJson<int>(netAllocatedAmount),
      'streakFreezeAvailable': serializer.toJson<int>(streakFreezeAvailable),
      'status': serializer.toJson<String>(status),
    };
  }

  MonthlyCycle copyWith({
    int? id,
    int? vaultId,
    DateTime? startDate,
    DateTime? endDate,
    int? grossDripAmount,
    int? netAllocatedAmount,
    int? streakFreezeAvailable,
    String? status,
  }) => MonthlyCycle(
    id: id ?? this.id,
    vaultId: vaultId ?? this.vaultId,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    grossDripAmount: grossDripAmount ?? this.grossDripAmount,
    netAllocatedAmount: netAllocatedAmount ?? this.netAllocatedAmount,
    streakFreezeAvailable: streakFreezeAvailable ?? this.streakFreezeAvailable,
    status: status ?? this.status,
  );
  MonthlyCycle copyWithCompanion(MonthlyCyclesCompanion data) {
    return MonthlyCycle(
      id: data.id.present ? data.id.value : this.id,
      vaultId: data.vaultId.present ? data.vaultId.value : this.vaultId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      grossDripAmount: data.grossDripAmount.present
          ? data.grossDripAmount.value
          : this.grossDripAmount,
      netAllocatedAmount: data.netAllocatedAmount.present
          ? data.netAllocatedAmount.value
          : this.netAllocatedAmount,
      streakFreezeAvailable: data.streakFreezeAvailable.present
          ? data.streakFreezeAvailable.value
          : this.streakFreezeAvailable,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyCycle(')
          ..write('id: $id, ')
          ..write('vaultId: $vaultId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('grossDripAmount: $grossDripAmount, ')
          ..write('netAllocatedAmount: $netAllocatedAmount, ')
          ..write('streakFreezeAvailable: $streakFreezeAvailable, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vaultId,
    startDate,
    endDate,
    grossDripAmount,
    netAllocatedAmount,
    streakFreezeAvailable,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyCycle &&
          other.id == this.id &&
          other.vaultId == this.vaultId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.grossDripAmount == this.grossDripAmount &&
          other.netAllocatedAmount == this.netAllocatedAmount &&
          other.streakFreezeAvailable == this.streakFreezeAvailable &&
          other.status == this.status);
}

class MonthlyCyclesCompanion extends UpdateCompanion<MonthlyCycle> {
  final Value<int> id;
  final Value<int> vaultId;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<int> grossDripAmount;
  final Value<int> netAllocatedAmount;
  final Value<int> streakFreezeAvailable;
  final Value<String> status;
  const MonthlyCyclesCompanion({
    this.id = const Value.absent(),
    this.vaultId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.grossDripAmount = const Value.absent(),
    this.netAllocatedAmount = const Value.absent(),
    this.streakFreezeAvailable = const Value.absent(),
    this.status = const Value.absent(),
  });
  MonthlyCyclesCompanion.insert({
    this.id = const Value.absent(),
    required int vaultId,
    required DateTime startDate,
    required DateTime endDate,
    required int grossDripAmount,
    required int netAllocatedAmount,
    this.streakFreezeAvailable = const Value.absent(),
    this.status = const Value.absent(),
  }) : vaultId = Value(vaultId),
       startDate = Value(startDate),
       endDate = Value(endDate),
       grossDripAmount = Value(grossDripAmount),
       netAllocatedAmount = Value(netAllocatedAmount);
  static Insertable<MonthlyCycle> custom({
    Expression<int>? id,
    Expression<int>? vaultId,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<int>? grossDripAmount,
    Expression<int>? netAllocatedAmount,
    Expression<int>? streakFreezeAvailable,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vaultId != null) 'vault_id': vaultId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (grossDripAmount != null) 'gross_drip_amount': grossDripAmount,
      if (netAllocatedAmount != null)
        'net_allocated_amount': netAllocatedAmount,
      if (streakFreezeAvailable != null)
        'streak_freeze_available': streakFreezeAvailable,
      if (status != null) 'status': status,
    });
  }

  MonthlyCyclesCompanion copyWith({
    Value<int>? id,
    Value<int>? vaultId,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<int>? grossDripAmount,
    Value<int>? netAllocatedAmount,
    Value<int>? streakFreezeAvailable,
    Value<String>? status,
  }) {
    return MonthlyCyclesCompanion(
      id: id ?? this.id,
      vaultId: vaultId ?? this.vaultId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      grossDripAmount: grossDripAmount ?? this.grossDripAmount,
      netAllocatedAmount: netAllocatedAmount ?? this.netAllocatedAmount,
      streakFreezeAvailable:
          streakFreezeAvailable ?? this.streakFreezeAvailable,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vaultId.present) {
      map['vault_id'] = Variable<int>(vaultId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (grossDripAmount.present) {
      map['gross_drip_amount'] = Variable<int>(grossDripAmount.value);
    }
    if (netAllocatedAmount.present) {
      map['net_allocated_amount'] = Variable<int>(netAllocatedAmount.value);
    }
    if (streakFreezeAvailable.present) {
      map['streak_freeze_available'] = Variable<int>(
        streakFreezeAvailable.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyCyclesCompanion(')
          ..write('id: $id, ')
          ..write('vaultId: $vaultId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('grossDripAmount: $grossDripAmount, ')
          ..write('netAllocatedAmount: $netAllocatedAmount, ')
          ..write('streakFreezeAvailable: $streakFreezeAvailable, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $WalletsTable extends Wallets with TableInfo<$WalletsTable, Wallet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WalletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _initialCycleAmountMeta =
      const VerificationMeta('initialCycleAmount');
  @override
  late final GeneratedColumn<int> initialCycleAmount = GeneratedColumn<int>(
    'initial_cycle_amount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentBalanceMeta = const VerificationMeta(
    'currentBalance',
  );
  @override
  late final GeneratedColumn<int> currentBalance = GeneratedColumn<int>(
    'current_balance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    initialCycleAmount,
    currentBalance,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wallets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Wallet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('initial_cycle_amount')) {
      context.handle(
        _initialCycleAmountMeta,
        initialCycleAmount.isAcceptableOrUnknown(
          data['initial_cycle_amount']!,
          _initialCycleAmountMeta,
        ),
      );
    }
    if (data.containsKey('current_balance')) {
      context.handle(
        _currentBalanceMeta,
        currentBalance.isAcceptableOrUnknown(
          data['current_balance']!,
          _currentBalanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentBalanceMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Wallet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Wallet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      initialCycleAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_cycle_amount'],
      ),
      currentBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_balance'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WalletsTable createAlias(String alias) {
    return $WalletsTable(attachedDatabase, alias);
  }
}

class Wallet extends DataClass implements Insertable<Wallet> {
  final int id;
  final String type;
  final int? initialCycleAmount;
  final int currentBalance;
  final DateTime updatedAt;
  const Wallet({
    required this.id,
    required this.type,
    this.initialCycleAmount,
    required this.currentBalance,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || initialCycleAmount != null) {
      map['initial_cycle_amount'] = Variable<int>(initialCycleAmount);
    }
    map['current_balance'] = Variable<int>(currentBalance);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WalletsCompanion toCompanion(bool nullToAbsent) {
    return WalletsCompanion(
      id: Value(id),
      type: Value(type),
      initialCycleAmount: initialCycleAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(initialCycleAmount),
      currentBalance: Value(currentBalance),
      updatedAt: Value(updatedAt),
    );
  }

  factory Wallet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Wallet(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      initialCycleAmount: serializer.fromJson<int?>(json['initialCycleAmount']),
      currentBalance: serializer.fromJson<int>(json['currentBalance']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'initialCycleAmount': serializer.toJson<int?>(initialCycleAmount),
      'currentBalance': serializer.toJson<int>(currentBalance),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Wallet copyWith({
    int? id,
    String? type,
    Value<int?> initialCycleAmount = const Value.absent(),
    int? currentBalance,
    DateTime? updatedAt,
  }) => Wallet(
    id: id ?? this.id,
    type: type ?? this.type,
    initialCycleAmount: initialCycleAmount.present
        ? initialCycleAmount.value
        : this.initialCycleAmount,
    currentBalance: currentBalance ?? this.currentBalance,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Wallet copyWithCompanion(WalletsCompanion data) {
    return Wallet(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      initialCycleAmount: data.initialCycleAmount.present
          ? data.initialCycleAmount.value
          : this.initialCycleAmount,
      currentBalance: data.currentBalance.present
          ? data.currentBalance.value
          : this.currentBalance,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Wallet(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('initialCycleAmount: $initialCycleAmount, ')
          ..write('currentBalance: $currentBalance, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, type, initialCycleAmount, currentBalance, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Wallet &&
          other.id == this.id &&
          other.type == this.type &&
          other.initialCycleAmount == this.initialCycleAmount &&
          other.currentBalance == this.currentBalance &&
          other.updatedAt == this.updatedAt);
}

class WalletsCompanion extends UpdateCompanion<Wallet> {
  final Value<int> id;
  final Value<String> type;
  final Value<int?> initialCycleAmount;
  final Value<int> currentBalance;
  final Value<DateTime> updatedAt;
  const WalletsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.initialCycleAmount = const Value.absent(),
    this.currentBalance = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WalletsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.initialCycleAmount = const Value.absent(),
    required int currentBalance,
    this.updatedAt = const Value.absent(),
  }) : type = Value(type),
       currentBalance = Value(currentBalance);
  static Insertable<Wallet> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<int>? initialCycleAmount,
    Expression<int>? currentBalance,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (initialCycleAmount != null)
        'initial_cycle_amount': initialCycleAmount,
      if (currentBalance != null) 'current_balance': currentBalance,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WalletsCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<int?>? initialCycleAmount,
    Value<int>? currentBalance,
    Value<DateTime>? updatedAt,
  }) {
    return WalletsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      initialCycleAmount: initialCycleAmount ?? this.initialCycleAmount,
      currentBalance: currentBalance ?? this.currentBalance,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (initialCycleAmount.present) {
      map['initial_cycle_amount'] = Variable<int>(initialCycleAmount.value);
    }
    if (currentBalance.present) {
      map['current_balance'] = Variable<int>(currentBalance.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WalletsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('initialCycleAmount: $initialCycleAmount, ')
          ..write('currentBalance: $currentBalance, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _walletIdMeta = const VerificationMeta(
    'walletId',
  );
  @override
  late final GeneratedColumn<int> walletId = GeneratedColumn<int>(
    'wallet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES wallets (id)',
    ),
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<int> cycleId = GeneratedColumn<int>(
    'cycle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES monthly_cycles (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryTagMeta = const VerificationMeta(
    'categoryTag',
  );
  @override
  late final GeneratedColumn<String> categoryTag = GeneratedColumn<String>(
    'category_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('UNVERIFIED'),
      );
  static const VerificationMeta _receiptPathMeta = const VerificationMeta(
    'receiptPath',
  );
  @override
  late final GeneratedColumn<String> receiptPath = GeneratedColumn<String>(
    'receipt_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    walletId,
    cycleId,
    amount,
    type,
    categoryTag,
    note,
    verificationStatus,
    receiptPath,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('wallet_id')) {
      context.handle(
        _walletIdMeta,
        walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('category_tag')) {
      context.handle(
        _categoryTagMeta,
        categoryTag.isAcceptableOrUnknown(
          data['category_tag']!,
          _categoryTagMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoryTagMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    }
    if (data.containsKey('receipt_path')) {
      context.handle(
        _receiptPathMeta,
        receiptPath.isAcceptableOrUnknown(
          data['receipt_path']!,
          _receiptPathMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      walletId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wallet_id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_id'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      categoryTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_tag'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
      receiptPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final int walletId;
  final int? cycleId;
  final int amount;
  final String type;
  final String categoryTag;
  final String? note;
  final String verificationStatus;
  final String? receiptPath;
  final DateTime createdAt;
  const Transaction({
    required this.id,
    required this.walletId,
    this.cycleId,
    required this.amount,
    required this.type,
    required this.categoryTag,
    this.note,
    required this.verificationStatus,
    this.receiptPath,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['wallet_id'] = Variable<int>(walletId);
    if (!nullToAbsent || cycleId != null) {
      map['cycle_id'] = Variable<int>(cycleId);
    }
    map['amount'] = Variable<int>(amount);
    map['type'] = Variable<String>(type);
    map['category_tag'] = Variable<String>(categoryTag);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['verification_status'] = Variable<String>(verificationStatus);
    if (!nullToAbsent || receiptPath != null) {
      map['receipt_path'] = Variable<String>(receiptPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      walletId: Value(walletId),
      cycleId: cycleId == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleId),
      amount: Value(amount),
      type: Value(type),
      categoryTag: Value(categoryTag),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      verificationStatus: Value(verificationStatus),
      receiptPath: receiptPath == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptPath),
      createdAt: Value(createdAt),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      walletId: serializer.fromJson<int>(json['walletId']),
      cycleId: serializer.fromJson<int?>(json['cycleId']),
      amount: serializer.fromJson<int>(json['amount']),
      type: serializer.fromJson<String>(json['type']),
      categoryTag: serializer.fromJson<String>(json['categoryTag']),
      note: serializer.fromJson<String?>(json['note']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
      receiptPath: serializer.fromJson<String?>(json['receiptPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'walletId': serializer.toJson<int>(walletId),
      'cycleId': serializer.toJson<int?>(cycleId),
      'amount': serializer.toJson<int>(amount),
      'type': serializer.toJson<String>(type),
      'categoryTag': serializer.toJson<String>(categoryTag),
      'note': serializer.toJson<String?>(note),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
      'receiptPath': serializer.toJson<String?>(receiptPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Transaction copyWith({
    int? id,
    int? walletId,
    Value<int?> cycleId = const Value.absent(),
    int? amount,
    String? type,
    String? categoryTag,
    Value<String?> note = const Value.absent(),
    String? verificationStatus,
    Value<String?> receiptPath = const Value.absent(),
    DateTime? createdAt,
  }) => Transaction(
    id: id ?? this.id,
    walletId: walletId ?? this.walletId,
    cycleId: cycleId.present ? cycleId.value : this.cycleId,
    amount: amount ?? this.amount,
    type: type ?? this.type,
    categoryTag: categoryTag ?? this.categoryTag,
    note: note.present ? note.value : this.note,
    verificationStatus: verificationStatus ?? this.verificationStatus,
    receiptPath: receiptPath.present ? receiptPath.value : this.receiptPath,
    createdAt: createdAt ?? this.createdAt,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      amount: data.amount.present ? data.amount.value : this.amount,
      type: data.type.present ? data.type.value : this.type,
      categoryTag: data.categoryTag.present
          ? data.categoryTag.value
          : this.categoryTag,
      note: data.note.present ? data.note.value : this.note,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
      receiptPath: data.receiptPath.present
          ? data.receiptPath.value
          : this.receiptPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('walletId: $walletId, ')
          ..write('cycleId: $cycleId, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('categoryTag: $categoryTag, ')
          ..write('note: $note, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('receiptPath: $receiptPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    walletId,
    cycleId,
    amount,
    type,
    categoryTag,
    note,
    verificationStatus,
    receiptPath,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.walletId == this.walletId &&
          other.cycleId == this.cycleId &&
          other.amount == this.amount &&
          other.type == this.type &&
          other.categoryTag == this.categoryTag &&
          other.note == this.note &&
          other.verificationStatus == this.verificationStatus &&
          other.receiptPath == this.receiptPath &&
          other.createdAt == this.createdAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<int> walletId;
  final Value<int?> cycleId;
  final Value<int> amount;
  final Value<String> type;
  final Value<String> categoryTag;
  final Value<String?> note;
  final Value<String> verificationStatus;
  final Value<String?> receiptPath;
  final Value<DateTime> createdAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.walletId = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.amount = const Value.absent(),
    this.type = const Value.absent(),
    this.categoryTag = const Value.absent(),
    this.note = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.receiptPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int walletId,
    this.cycleId = const Value.absent(),
    required int amount,
    required String type,
    required String categoryTag,
    this.note = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.receiptPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : walletId = Value(walletId),
       amount = Value(amount),
       type = Value(type),
       categoryTag = Value(categoryTag);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<int>? walletId,
    Expression<int>? cycleId,
    Expression<int>? amount,
    Expression<String>? type,
    Expression<String>? categoryTag,
    Expression<String>? note,
    Expression<String>? verificationStatus,
    Expression<String>? receiptPath,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (walletId != null) 'wallet_id': walletId,
      if (cycleId != null) 'cycle_id': cycleId,
      if (amount != null) 'amount': amount,
      if (type != null) 'type': type,
      if (categoryTag != null) 'category_tag': categoryTag,
      if (note != null) 'note': note,
      if (verificationStatus != null) 'verification_status': verificationStatus,
      if (receiptPath != null) 'receipt_path': receiptPath,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<int>? walletId,
    Value<int?>? cycleId,
    Value<int>? amount,
    Value<String>? type,
    Value<String>? categoryTag,
    Value<String?>? note,
    Value<String>? verificationStatus,
    Value<String?>? receiptPath,
    Value<DateTime>? createdAt,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      walletId: walletId ?? this.walletId,
      cycleId: cycleId ?? this.cycleId,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      categoryTag: categoryTag ?? this.categoryTag,
      note: note ?? this.note,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      receiptPath: receiptPath ?? this.receiptPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<int>(walletId.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<int>(cycleId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (categoryTag.present) {
      map['category_tag'] = Variable<String>(categoryTag.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    if (receiptPath.present) {
      map['receipt_path'] = Variable<String>(receiptPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('walletId: $walletId, ')
          ..write('cycleId: $cycleId, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('categoryTag: $categoryTag, ')
          ..write('note: $note, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('receiptPath: $receiptPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $InternalDebtsTable extends InternalDebts
    with TableInfo<$InternalDebtsTable, InternalDebt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InternalDebtsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _borrowedInCycleIdMeta = const VerificationMeta(
    'borrowedInCycleId',
  );
  @override
  late final GeneratedColumn<int> borrowedInCycleId = GeneratedColumn<int>(
    'borrowed_in_cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES monthly_cycles (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UNPAID'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    borrowedInCycleId,
    amount,
    status,
    createdAt,
    paidAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'internal_debts';
  @override
  VerificationContext validateIntegrity(
    Insertable<InternalDebt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('borrowed_in_cycle_id')) {
      context.handle(
        _borrowedInCycleIdMeta,
        borrowedInCycleId.isAcceptableOrUnknown(
          data['borrowed_in_cycle_id']!,
          _borrowedInCycleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_borrowedInCycleIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InternalDebt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InternalDebt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      borrowedInCycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrowed_in_cycle_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      ),
    );
  }

  @override
  $InternalDebtsTable createAlias(String alias) {
    return $InternalDebtsTable(attachedDatabase, alias);
  }
}

class InternalDebt extends DataClass implements Insertable<InternalDebt> {
  final int id;
  final int borrowedInCycleId;
  final int amount;
  final String status;
  final DateTime createdAt;
  final DateTime? paidAt;
  const InternalDebt({
    required this.id,
    required this.borrowedInCycleId,
    required this.amount,
    required this.status,
    required this.createdAt,
    this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['borrowed_in_cycle_id'] = Variable<int>(borrowedInCycleId);
    map['amount'] = Variable<int>(amount);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<DateTime>(paidAt);
    }
    return map;
  }

  InternalDebtsCompanion toCompanion(bool nullToAbsent) {
    return InternalDebtsCompanion(
      id: Value(id),
      borrowedInCycleId: Value(borrowedInCycleId),
      amount: Value(amount),
      status: Value(status),
      createdAt: Value(createdAt),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
    );
  }

  factory InternalDebt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InternalDebt(
      id: serializer.fromJson<int>(json['id']),
      borrowedInCycleId: serializer.fromJson<int>(json['borrowedInCycleId']),
      amount: serializer.fromJson<int>(json['amount']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      paidAt: serializer.fromJson<DateTime?>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'borrowedInCycleId': serializer.toJson<int>(borrowedInCycleId),
      'amount': serializer.toJson<int>(amount),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'paidAt': serializer.toJson<DateTime?>(paidAt),
    };
  }

  InternalDebt copyWith({
    int? id,
    int? borrowedInCycleId,
    int? amount,
    String? status,
    DateTime? createdAt,
    Value<DateTime?> paidAt = const Value.absent(),
  }) => InternalDebt(
    id: id ?? this.id,
    borrowedInCycleId: borrowedInCycleId ?? this.borrowedInCycleId,
    amount: amount ?? this.amount,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
  );
  InternalDebt copyWithCompanion(InternalDebtsCompanion data) {
    return InternalDebt(
      id: data.id.present ? data.id.value : this.id,
      borrowedInCycleId: data.borrowedInCycleId.present
          ? data.borrowedInCycleId.value
          : this.borrowedInCycleId,
      amount: data.amount.present ? data.amount.value : this.amount,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InternalDebt(')
          ..write('id: $id, ')
          ..write('borrowedInCycleId: $borrowedInCycleId, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, borrowedInCycleId, amount, status, createdAt, paidAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InternalDebt &&
          other.id == this.id &&
          other.borrowedInCycleId == this.borrowedInCycleId &&
          other.amount == this.amount &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.paidAt == this.paidAt);
}

class InternalDebtsCompanion extends UpdateCompanion<InternalDebt> {
  final Value<int> id;
  final Value<int> borrowedInCycleId;
  final Value<int> amount;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> paidAt;
  const InternalDebtsCompanion({
    this.id = const Value.absent(),
    this.borrowedInCycleId = const Value.absent(),
    this.amount = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.paidAt = const Value.absent(),
  });
  InternalDebtsCompanion.insert({
    this.id = const Value.absent(),
    required int borrowedInCycleId,
    required int amount,
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.paidAt = const Value.absent(),
  }) : borrowedInCycleId = Value(borrowedInCycleId),
       amount = Value(amount);
  static Insertable<InternalDebt> custom({
    Expression<int>? id,
    Expression<int>? borrowedInCycleId,
    Expression<int>? amount,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? paidAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (borrowedInCycleId != null) 'borrowed_in_cycle_id': borrowedInCycleId,
      if (amount != null) 'amount': amount,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (paidAt != null) 'paid_at': paidAt,
    });
  }

  InternalDebtsCompanion copyWith({
    Value<int>? id,
    Value<int>? borrowedInCycleId,
    Value<int>? amount,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime?>? paidAt,
  }) {
    return InternalDebtsCompanion(
      id: id ?? this.id,
      borrowedInCycleId: borrowedInCycleId ?? this.borrowedInCycleId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (borrowedInCycleId.present) {
      map['borrowed_in_cycle_id'] = Variable<int>(borrowedInCycleId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InternalDebtsCompanion(')
          ..write('id: $id, ')
          ..write('borrowedInCycleId: $borrowedInCycleId, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }
}

class $DailyLogsTable extends DailyLogs
    with TableInfo<$DailyLogsTable, DailyLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<int> cycleId = GeneratedColumn<int>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES monthly_cycles (id)',
    ),
  );
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<String> logDate = GeneratedColumn<String>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalOperationalSpentMeta =
      const VerificationMeta('totalOperationalSpent');
  @override
  late final GeneratedColumn<int> totalOperationalSpent = GeneratedColumn<int>(
    'total_operational_spent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyLimitSnapshotMeta =
      const VerificationMeta('dailyLimitSnapshot');
  @override
  late final GeneratedColumn<int> dailyLimitSnapshot = GeneratedColumn<int>(
    'daily_limit_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cycleId,
    logDate,
    totalOperationalSpent,
    dailyLimitSnapshot,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('total_operational_spent')) {
      context.handle(
        _totalOperationalSpentMeta,
        totalOperationalSpent.isAcceptableOrUnknown(
          data['total_operational_spent']!,
          _totalOperationalSpentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalOperationalSpentMeta);
    }
    if (data.containsKey('daily_limit_snapshot')) {
      context.handle(
        _dailyLimitSnapshotMeta,
        dailyLimitSnapshot.isAcceptableOrUnknown(
          data['daily_limit_snapshot']!,
          _dailyLimitSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyLimitSnapshotMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_id'],
      )!,
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_date'],
      )!,
      totalOperationalSpent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_operational_spent'],
      )!,
      dailyLimitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_limit_snapshot'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $DailyLogsTable createAlias(String alias) {
    return $DailyLogsTable(attachedDatabase, alias);
  }
}

class DailyLog extends DataClass implements Insertable<DailyLog> {
  final int id;
  final int cycleId;
  final String logDate;
  final int totalOperationalSpent;
  final int dailyLimitSnapshot;
  final String status;
  const DailyLog({
    required this.id,
    required this.cycleId,
    required this.logDate,
    required this.totalOperationalSpent,
    required this.dailyLimitSnapshot,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cycle_id'] = Variable<int>(cycleId);
    map['log_date'] = Variable<String>(logDate);
    map['total_operational_spent'] = Variable<int>(totalOperationalSpent);
    map['daily_limit_snapshot'] = Variable<int>(dailyLimitSnapshot);
    map['status'] = Variable<String>(status);
    return map;
  }

  DailyLogsCompanion toCompanion(bool nullToAbsent) {
    return DailyLogsCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      logDate: Value(logDate),
      totalOperationalSpent: Value(totalOperationalSpent),
      dailyLimitSnapshot: Value(dailyLimitSnapshot),
      status: Value(status),
    );
  }

  factory DailyLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLog(
      id: serializer.fromJson<int>(json['id']),
      cycleId: serializer.fromJson<int>(json['cycleId']),
      logDate: serializer.fromJson<String>(json['logDate']),
      totalOperationalSpent: serializer.fromJson<int>(
        json['totalOperationalSpent'],
      ),
      dailyLimitSnapshot: serializer.fromJson<int>(json['dailyLimitSnapshot']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cycleId': serializer.toJson<int>(cycleId),
      'logDate': serializer.toJson<String>(logDate),
      'totalOperationalSpent': serializer.toJson<int>(totalOperationalSpent),
      'dailyLimitSnapshot': serializer.toJson<int>(dailyLimitSnapshot),
      'status': serializer.toJson<String>(status),
    };
  }

  DailyLog copyWith({
    int? id,
    int? cycleId,
    String? logDate,
    int? totalOperationalSpent,
    int? dailyLimitSnapshot,
    String? status,
  }) => DailyLog(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    logDate: logDate ?? this.logDate,
    totalOperationalSpent: totalOperationalSpent ?? this.totalOperationalSpent,
    dailyLimitSnapshot: dailyLimitSnapshot ?? this.dailyLimitSnapshot,
    status: status ?? this.status,
  );
  DailyLog copyWithCompanion(DailyLogsCompanion data) {
    return DailyLog(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      totalOperationalSpent: data.totalOperationalSpent.present
          ? data.totalOperationalSpent.value
          : this.totalOperationalSpent,
      dailyLimitSnapshot: data.dailyLimitSnapshot.present
          ? data.dailyLimitSnapshot.value
          : this.dailyLimitSnapshot,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLog(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('logDate: $logDate, ')
          ..write('totalOperationalSpent: $totalOperationalSpent, ')
          ..write('dailyLimitSnapshot: $dailyLimitSnapshot, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    logDate,
    totalOperationalSpent,
    dailyLimitSnapshot,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLog &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.logDate == this.logDate &&
          other.totalOperationalSpent == this.totalOperationalSpent &&
          other.dailyLimitSnapshot == this.dailyLimitSnapshot &&
          other.status == this.status);
}

class DailyLogsCompanion extends UpdateCompanion<DailyLog> {
  final Value<int> id;
  final Value<int> cycleId;
  final Value<String> logDate;
  final Value<int> totalOperationalSpent;
  final Value<int> dailyLimitSnapshot;
  final Value<String> status;
  const DailyLogsCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.logDate = const Value.absent(),
    this.totalOperationalSpent = const Value.absent(),
    this.dailyLimitSnapshot = const Value.absent(),
    this.status = const Value.absent(),
  });
  DailyLogsCompanion.insert({
    this.id = const Value.absent(),
    required int cycleId,
    required String logDate,
    required int totalOperationalSpent,
    required int dailyLimitSnapshot,
    this.status = const Value.absent(),
  }) : cycleId = Value(cycleId),
       logDate = Value(logDate),
       totalOperationalSpent = Value(totalOperationalSpent),
       dailyLimitSnapshot = Value(dailyLimitSnapshot);
  static Insertable<DailyLog> custom({
    Expression<int>? id,
    Expression<int>? cycleId,
    Expression<String>? logDate,
    Expression<int>? totalOperationalSpent,
    Expression<int>? dailyLimitSnapshot,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (logDate != null) 'log_date': logDate,
      if (totalOperationalSpent != null)
        'total_operational_spent': totalOperationalSpent,
      if (dailyLimitSnapshot != null)
        'daily_limit_snapshot': dailyLimitSnapshot,
      if (status != null) 'status': status,
    });
  }

  DailyLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? cycleId,
    Value<String>? logDate,
    Value<int>? totalOperationalSpent,
    Value<int>? dailyLimitSnapshot,
    Value<String>? status,
  }) {
    return DailyLogsCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      logDate: logDate ?? this.logDate,
      totalOperationalSpent:
          totalOperationalSpent ?? this.totalOperationalSpent,
      dailyLimitSnapshot: dailyLimitSnapshot ?? this.dailyLimitSnapshot,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<int>(cycleId.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<String>(logDate.value);
    }
    if (totalOperationalSpent.present) {
      map['total_operational_spent'] = Variable<int>(
        totalOperationalSpent.value,
      );
    }
    if (dailyLimitSnapshot.present) {
      map['daily_limit_snapshot'] = Variable<int>(dailyLimitSnapshot.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogsCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('logDate: $logDate, ')
          ..write('totalOperationalSpent: $totalOperationalSpent, ')
          ..write('dailyLimitSnapshot: $dailyLimitSnapshot, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $AppStatsTable extends AppStats with TableInfo<$AppStatsTable, AppStat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppStatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentStreakMeta = const VerificationMeta(
    'currentStreak',
  );
  @override
  late final GeneratedColumn<int> currentStreak = GeneratedColumn<int>(
    'current_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _longestStreakMeta = const VerificationMeta(
    'longestStreak',
  );
  @override
  late final GeneratedColumn<int> longestStreak = GeneratedColumn<int>(
    'longest_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastEvaluatedDateMeta = const VerificationMeta(
    'lastEvaluatedDate',
  );
  @override
  late final GeneratedColumn<String> lastEvaluatedDate =
      GeneratedColumn<String>(
        'last_evaluated_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    currentStreak,
    longestStreak,
    lastEvaluatedDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppStat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('current_streak')) {
      context.handle(
        _currentStreakMeta,
        currentStreak.isAcceptableOrUnknown(
          data['current_streak']!,
          _currentStreakMeta,
        ),
      );
    }
    if (data.containsKey('longest_streak')) {
      context.handle(
        _longestStreakMeta,
        longestStreak.isAcceptableOrUnknown(
          data['longest_streak']!,
          _longestStreakMeta,
        ),
      );
    }
    if (data.containsKey('last_evaluated_date')) {
      context.handle(
        _lastEvaluatedDateMeta,
        lastEvaluatedDate.isAcceptableOrUnknown(
          data['last_evaluated_date']!,
          _lastEvaluatedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEvaluatedDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppStat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppStat(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      currentStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_streak'],
      )!,
      longestStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}longest_streak'],
      )!,
      lastEvaluatedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_evaluated_date'],
      )!,
    );
  }

  @override
  $AppStatsTable createAlias(String alias) {
    return $AppStatsTable(attachedDatabase, alias);
  }
}

class AppStat extends DataClass implements Insertable<AppStat> {
  final int id;
  final int currentStreak;
  final int longestStreak;
  final String lastEvaluatedDate;
  const AppStat({
    required this.id,
    required this.currentStreak,
    required this.longestStreak,
    required this.lastEvaluatedDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['current_streak'] = Variable<int>(currentStreak);
    map['longest_streak'] = Variable<int>(longestStreak);
    map['last_evaluated_date'] = Variable<String>(lastEvaluatedDate);
    return map;
  }

  AppStatsCompanion toCompanion(bool nullToAbsent) {
    return AppStatsCompanion(
      id: Value(id),
      currentStreak: Value(currentStreak),
      longestStreak: Value(longestStreak),
      lastEvaluatedDate: Value(lastEvaluatedDate),
    );
  }

  factory AppStat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppStat(
      id: serializer.fromJson<int>(json['id']),
      currentStreak: serializer.fromJson<int>(json['currentStreak']),
      longestStreak: serializer.fromJson<int>(json['longestStreak']),
      lastEvaluatedDate: serializer.fromJson<String>(json['lastEvaluatedDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'currentStreak': serializer.toJson<int>(currentStreak),
      'longestStreak': serializer.toJson<int>(longestStreak),
      'lastEvaluatedDate': serializer.toJson<String>(lastEvaluatedDate),
    };
  }

  AppStat copyWith({
    int? id,
    int? currentStreak,
    int? longestStreak,
    String? lastEvaluatedDate,
  }) => AppStat(
    id: id ?? this.id,
    currentStreak: currentStreak ?? this.currentStreak,
    longestStreak: longestStreak ?? this.longestStreak,
    lastEvaluatedDate: lastEvaluatedDate ?? this.lastEvaluatedDate,
  );
  AppStat copyWithCompanion(AppStatsCompanion data) {
    return AppStat(
      id: data.id.present ? data.id.value : this.id,
      currentStreak: data.currentStreak.present
          ? data.currentStreak.value
          : this.currentStreak,
      longestStreak: data.longestStreak.present
          ? data.longestStreak.value
          : this.longestStreak,
      lastEvaluatedDate: data.lastEvaluatedDate.present
          ? data.lastEvaluatedDate.value
          : this.lastEvaluatedDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppStat(')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('lastEvaluatedDate: $lastEvaluatedDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, currentStreak, longestStreak, lastEvaluatedDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppStat &&
          other.id == this.id &&
          other.currentStreak == this.currentStreak &&
          other.longestStreak == this.longestStreak &&
          other.lastEvaluatedDate == this.lastEvaluatedDate);
}

class AppStatsCompanion extends UpdateCompanion<AppStat> {
  final Value<int> id;
  final Value<int> currentStreak;
  final Value<int> longestStreak;
  final Value<String> lastEvaluatedDate;
  const AppStatsCompanion({
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.lastEvaluatedDate = const Value.absent(),
  });
  AppStatsCompanion.insert({
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    required String lastEvaluatedDate,
  }) : lastEvaluatedDate = Value(lastEvaluatedDate);
  static Insertable<AppStat> custom({
    Expression<int>? id,
    Expression<int>? currentStreak,
    Expression<int>? longestStreak,
    Expression<String>? lastEvaluatedDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (currentStreak != null) 'current_streak': currentStreak,
      if (longestStreak != null) 'longest_streak': longestStreak,
      if (lastEvaluatedDate != null) 'last_evaluated_date': lastEvaluatedDate,
    });
  }

  AppStatsCompanion copyWith({
    Value<int>? id,
    Value<int>? currentStreak,
    Value<int>? longestStreak,
    Value<String>? lastEvaluatedDate,
  }) {
    return AppStatsCompanion(
      id: id ?? this.id,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastEvaluatedDate: lastEvaluatedDate ?? this.lastEvaluatedDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (currentStreak.present) {
      map['current_streak'] = Variable<int>(currentStreak.value);
    }
    if (longestStreak.present) {
      map['longest_streak'] = Variable<int>(longestStreak.value);
    }
    if (lastEvaluatedDate.present) {
      map['last_evaluated_date'] = Variable<String>(lastEvaluatedDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppStatsCompanion(')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('lastEvaluatedDate: $lastEvaluatedDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MasterVaultsTable masterVaults = $MasterVaultsTable(this);
  late final $MonthlyCyclesTable monthlyCycles = $MonthlyCyclesTable(this);
  late final $WalletsTable wallets = $WalletsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $InternalDebtsTable internalDebts = $InternalDebtsTable(this);
  late final $DailyLogsTable dailyLogs = $DailyLogsTable(this);
  late final $AppStatsTable appStats = $AppStatsTable(this);
  late final Index dailyLogsLogDateUnique = Index(
    'daily_logs_log_date_unique',
    'CREATE UNIQUE INDEX daily_logs_log_date_unique ON daily_logs (log_date)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    masterVaults,
    monthlyCycles,
    wallets,
    transactions,
    internalDebts,
    dailyLogs,
    appStats,
    dailyLogsLogDateUnique,
  ];
}

typedef $$MasterVaultsTableCreateCompanionBuilder =
    MasterVaultsCompanion Function({
      Value<int> id,
      required String name,
      required int totalAmount,
      required int remainingAmount,
      required int totalMonths,
      required int remainingMonths,
      Value<int> dormCost,
      required String dormScheme,
      Value<int> splitOperationalPct,
      Value<int> splitRewardPct,
      Value<int> splitSavingsPct,
      Value<DateTime> createdAt,
    });
typedef $$MasterVaultsTableUpdateCompanionBuilder =
    MasterVaultsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> totalAmount,
      Value<int> remainingAmount,
      Value<int> totalMonths,
      Value<int> remainingMonths,
      Value<int> dormCost,
      Value<String> dormScheme,
      Value<int> splitOperationalPct,
      Value<int> splitRewardPct,
      Value<int> splitSavingsPct,
      Value<DateTime> createdAt,
    });

final class $$MasterVaultsTableReferences
    extends BaseReferences<_$AppDatabase, $MasterVaultsTable, MasterVault> {
  $$MasterVaultsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MonthlyCyclesTable, List<MonthlyCycle>>
  _monthlyCyclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.monthlyCycles,
    aliasName: 'master_vaults__id__monthly_cycles__vault_id',
  );

  $$MonthlyCyclesTableProcessedTableManager get monthlyCyclesRefs {
    final manager = $$MonthlyCyclesTableTableManager(
      $_db,
      $_db.monthlyCycles,
    ).filter((f) => f.vaultId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_monthlyCyclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MasterVaultsTableFilterComposer
    extends Composer<_$AppDatabase, $MasterVaultsTable> {
  $$MasterVaultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remainingMonths => $composableBuilder(
    column: $table.remainingMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dormCost => $composableBuilder(
    column: $table.dormCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dormScheme => $composableBuilder(
    column: $table.dormScheme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitOperationalPct => $composableBuilder(
    column: $table.splitOperationalPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitRewardPct => $composableBuilder(
    column: $table.splitRewardPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitSavingsPct => $composableBuilder(
    column: $table.splitSavingsPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> monthlyCyclesRefs(
    Expression<bool> Function($$MonthlyCyclesTableFilterComposer f) f,
  ) {
    final $$MonthlyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.vaultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MasterVaultsTableOrderingComposer
    extends Composer<_$AppDatabase, $MasterVaultsTable> {
  $$MasterVaultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remainingMonths => $composableBuilder(
    column: $table.remainingMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dormCost => $composableBuilder(
    column: $table.dormCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dormScheme => $composableBuilder(
    column: $table.dormScheme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitOperationalPct => $composableBuilder(
    column: $table.splitOperationalPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitRewardPct => $composableBuilder(
    column: $table.splitRewardPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitSavingsPct => $composableBuilder(
    column: $table.splitSavingsPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MasterVaultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MasterVaultsTable> {
  $$MasterVaultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remainingMonths => $composableBuilder(
    column: $table.remainingMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dormCost =>
      $composableBuilder(column: $table.dormCost, builder: (column) => column);

  GeneratedColumn<String> get dormScheme => $composableBuilder(
    column: $table.dormScheme,
    builder: (column) => column,
  );

  GeneratedColumn<int> get splitOperationalPct => $composableBuilder(
    column: $table.splitOperationalPct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get splitRewardPct => $composableBuilder(
    column: $table.splitRewardPct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get splitSavingsPct => $composableBuilder(
    column: $table.splitSavingsPct,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> monthlyCyclesRefs<T extends Object>(
    Expression<T> Function($$MonthlyCyclesTableAnnotationComposer a) f,
  ) {
    final $$MonthlyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.vaultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MasterVaultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MasterVaultsTable,
          MasterVault,
          $$MasterVaultsTableFilterComposer,
          $$MasterVaultsTableOrderingComposer,
          $$MasterVaultsTableAnnotationComposer,
          $$MasterVaultsTableCreateCompanionBuilder,
          $$MasterVaultsTableUpdateCompanionBuilder,
          (MasterVault, $$MasterVaultsTableReferences),
          MasterVault,
          PrefetchHooks Function({bool monthlyCyclesRefs})
        > {
  $$MasterVaultsTableTableManager(_$AppDatabase db, $MasterVaultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MasterVaultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MasterVaultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MasterVaultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> totalAmount = const Value.absent(),
                Value<int> remainingAmount = const Value.absent(),
                Value<int> totalMonths = const Value.absent(),
                Value<int> remainingMonths = const Value.absent(),
                Value<int> dormCost = const Value.absent(),
                Value<String> dormScheme = const Value.absent(),
                Value<int> splitOperationalPct = const Value.absent(),
                Value<int> splitRewardPct = const Value.absent(),
                Value<int> splitSavingsPct = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MasterVaultsCompanion(
                id: id,
                name: name,
                totalAmount: totalAmount,
                remainingAmount: remainingAmount,
                totalMonths: totalMonths,
                remainingMonths: remainingMonths,
                dormCost: dormCost,
                dormScheme: dormScheme,
                splitOperationalPct: splitOperationalPct,
                splitRewardPct: splitRewardPct,
                splitSavingsPct: splitSavingsPct,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int totalAmount,
                required int remainingAmount,
                required int totalMonths,
                required int remainingMonths,
                Value<int> dormCost = const Value.absent(),
                required String dormScheme,
                Value<int> splitOperationalPct = const Value.absent(),
                Value<int> splitRewardPct = const Value.absent(),
                Value<int> splitSavingsPct = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MasterVaultsCompanion.insert(
                id: id,
                name: name,
                totalAmount: totalAmount,
                remainingAmount: remainingAmount,
                totalMonths: totalMonths,
                remainingMonths: remainingMonths,
                dormCost: dormCost,
                dormScheme: dormScheme,
                splitOperationalPct: splitOperationalPct,
                splitRewardPct: splitRewardPct,
                splitSavingsPct: splitSavingsPct,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MasterVaultsTable, MasterVault>(table),
                  $$MasterVaultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({monthlyCyclesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (monthlyCyclesRefs) db.monthlyCycles,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (monthlyCyclesRefs)
                    await $_getPrefetchedDataByColumns<
                      MasterVault,
                      $MasterVaultsTable,
                      MonthlyCycle,
                      $MonthlyCyclesTable
                    >(
                      currentTable: table,
                      referencedTable: $$MasterVaultsTableReferences
                          ._monthlyCyclesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MasterVaultsTableReferences(
                            db,
                            table,
                            p0,
                          ).monthlyCyclesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'vault_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MasterVaultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MasterVaultsTable,
      MasterVault,
      $$MasterVaultsTableFilterComposer,
      $$MasterVaultsTableOrderingComposer,
      $$MasterVaultsTableAnnotationComposer,
      $$MasterVaultsTableCreateCompanionBuilder,
      $$MasterVaultsTableUpdateCompanionBuilder,
      (MasterVault, $$MasterVaultsTableReferences),
      MasterVault,
      PrefetchHooks Function({bool monthlyCyclesRefs})
    >;
typedef $$MonthlyCyclesTableCreateCompanionBuilder =
    MonthlyCyclesCompanion Function({
      Value<int> id,
      required int vaultId,
      required DateTime startDate,
      required DateTime endDate,
      required int grossDripAmount,
      required int netAllocatedAmount,
      Value<int> streakFreezeAvailable,
      Value<String> status,
    });
typedef $$MonthlyCyclesTableUpdateCompanionBuilder =
    MonthlyCyclesCompanion Function({
      Value<int> id,
      Value<int> vaultId,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<int> grossDripAmount,
      Value<int> netAllocatedAmount,
      Value<int> streakFreezeAvailable,
      Value<String> status,
    });

final class $$MonthlyCyclesTableReferences
    extends BaseReferences<_$AppDatabase, $MonthlyCyclesTable, MonthlyCycle> {
  $$MonthlyCyclesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MasterVaultsTable _vaultIdTable(_$AppDatabase db) => db.masterVaults
      .createAlias('monthly_cycles__vault_id__master_vaults__id');

  $$MasterVaultsTableProcessedTableManager get vaultId {
    final $_column = $_itemColumn<int>('vault_id')!;

    final manager = $$MasterVaultsTableTableManager(
      $_db,
      $_db.masterVaults,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vaultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'monthly_cycles__id__transactions__cycle_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InternalDebtsTable, List<InternalDebt>>
  _internalDebtsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.internalDebts,
    aliasName: 'monthly_cycles__id__internal_debts__borrowed_in_cycle_id',
  );

  $$InternalDebtsTableProcessedTableManager get internalDebtsRefs {
    final manager = $$InternalDebtsTableTableManager(
      $_db,
      $_db.internalDebts,
    ).filter((f) => f.borrowedInCycleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_internalDebtsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DailyLogsTable, List<DailyLog>>
  _dailyLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dailyLogs,
    aliasName: 'monthly_cycles__id__daily_logs__cycle_id',
  );

  $$DailyLogsTableProcessedTableManager get dailyLogsRefs {
    final manager = $$DailyLogsTableTableManager(
      $_db,
      $_db.dailyLogs,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MonthlyCyclesTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyCyclesTable> {
  $$MonthlyCyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossDripAmount => $composableBuilder(
    column: $table.grossDripAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netAllocatedAmount => $composableBuilder(
    column: $table.netAllocatedAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streakFreezeAvailable => $composableBuilder(
    column: $table.streakFreezeAvailable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$MasterVaultsTableFilterComposer get vaultId {
    final $$MasterVaultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vaultId,
      referencedTable: $db.masterVaults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterVaultsTableFilterComposer(
            $db: $db,
            $table: $db.masterVaults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> internalDebtsRefs(
    Expression<bool> Function($$InternalDebtsTableFilterComposer f) f,
  ) {
    final $$InternalDebtsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.internalDebts,
      getReferencedColumn: (t) => t.borrowedInCycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InternalDebtsTableFilterComposer(
            $db: $db,
            $table: $db.internalDebts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dailyLogsRefs(
    Expression<bool> Function($$DailyLogsTableFilterComposer f) f,
  ) {
    final $$DailyLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyLogs,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyLogsTableFilterComposer(
            $db: $db,
            $table: $db.dailyLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MonthlyCyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyCyclesTable> {
  $$MonthlyCyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossDripAmount => $composableBuilder(
    column: $table.grossDripAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netAllocatedAmount => $composableBuilder(
    column: $table.netAllocatedAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streakFreezeAvailable => $composableBuilder(
    column: $table.streakFreezeAvailable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$MasterVaultsTableOrderingComposer get vaultId {
    final $$MasterVaultsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vaultId,
      referencedTable: $db.masterVaults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterVaultsTableOrderingComposer(
            $db: $db,
            $table: $db.masterVaults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MonthlyCyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyCyclesTable> {
  $$MonthlyCyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get grossDripAmount => $composableBuilder(
    column: $table.grossDripAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netAllocatedAmount => $composableBuilder(
    column: $table.netAllocatedAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get streakFreezeAvailable => $composableBuilder(
    column: $table.streakFreezeAvailable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$MasterVaultsTableAnnotationComposer get vaultId {
    final $$MasterVaultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vaultId,
      referencedTable: $db.masterVaults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MasterVaultsTableAnnotationComposer(
            $db: $db,
            $table: $db.masterVaults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> internalDebtsRefs<T extends Object>(
    Expression<T> Function($$InternalDebtsTableAnnotationComposer a) f,
  ) {
    final $$InternalDebtsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.internalDebts,
      getReferencedColumn: (t) => t.borrowedInCycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InternalDebtsTableAnnotationComposer(
            $db: $db,
            $table: $db.internalDebts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dailyLogsRefs<T extends Object>(
    Expression<T> Function($$DailyLogsTableAnnotationComposer a) f,
  ) {
    final $$DailyLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyLogs,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.dailyLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MonthlyCyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyCyclesTable,
          MonthlyCycle,
          $$MonthlyCyclesTableFilterComposer,
          $$MonthlyCyclesTableOrderingComposer,
          $$MonthlyCyclesTableAnnotationComposer,
          $$MonthlyCyclesTableCreateCompanionBuilder,
          $$MonthlyCyclesTableUpdateCompanionBuilder,
          (MonthlyCycle, $$MonthlyCyclesTableReferences),
          MonthlyCycle,
          PrefetchHooks Function({
            bool vaultId,
            bool transactionsRefs,
            bool internalDebtsRefs,
            bool dailyLogsRefs,
          })
        > {
  $$MonthlyCyclesTableTableManager(_$AppDatabase db, $MonthlyCyclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyCyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyCyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyCyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vaultId = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<int> grossDripAmount = const Value.absent(),
                Value<int> netAllocatedAmount = const Value.absent(),
                Value<int> streakFreezeAvailable = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => MonthlyCyclesCompanion(
                id: id,
                vaultId: vaultId,
                startDate: startDate,
                endDate: endDate,
                grossDripAmount: grossDripAmount,
                netAllocatedAmount: netAllocatedAmount,
                streakFreezeAvailable: streakFreezeAvailable,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vaultId,
                required DateTime startDate,
                required DateTime endDate,
                required int grossDripAmount,
                required int netAllocatedAmount,
                Value<int> streakFreezeAvailable = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => MonthlyCyclesCompanion.insert(
                id: id,
                vaultId: vaultId,
                startDate: startDate,
                endDate: endDate,
                grossDripAmount: grossDripAmount,
                netAllocatedAmount: netAllocatedAmount,
                streakFreezeAvailable: streakFreezeAvailable,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MonthlyCyclesTable, MonthlyCycle>(table),
                  $$MonthlyCyclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vaultId = false,
                transactionsRefs = false,
                internalDebtsRefs = false,
                dailyLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionsRefs) db.transactions,
                    if (internalDebtsRefs) db.internalDebts,
                    if (dailyLogsRefs) db.dailyLogs,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vaultId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.vaultId,
                            referencedTable: $$MonthlyCyclesTableReferences
                                ._vaultIdTable(db),
                            referencedColumn: $$MonthlyCyclesTableReferences
                                ._vaultIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MonthlyCycle,
                          $MonthlyCyclesTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MonthlyCyclesTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MonthlyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cycle_id',
                          typedResults: items,
                        ),
                      if (internalDebtsRefs)
                        await $_getPrefetchedDataByColumns<
                          MonthlyCycle,
                          $MonthlyCyclesTable,
                          InternalDebt,
                          $InternalDebtsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MonthlyCyclesTableReferences
                              ._internalDebtsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MonthlyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).internalDebtsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'borrowed_in_cycle_id',
                          typedResults: items,
                        ),
                      if (dailyLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          MonthlyCycle,
                          $MonthlyCyclesTable,
                          DailyLog,
                          $DailyLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MonthlyCyclesTableReferences
                              ._dailyLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MonthlyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).dailyLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cycle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MonthlyCyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyCyclesTable,
      MonthlyCycle,
      $$MonthlyCyclesTableFilterComposer,
      $$MonthlyCyclesTableOrderingComposer,
      $$MonthlyCyclesTableAnnotationComposer,
      $$MonthlyCyclesTableCreateCompanionBuilder,
      $$MonthlyCyclesTableUpdateCompanionBuilder,
      (MonthlyCycle, $$MonthlyCyclesTableReferences),
      MonthlyCycle,
      PrefetchHooks Function({
        bool vaultId,
        bool transactionsRefs,
        bool internalDebtsRefs,
        bool dailyLogsRefs,
      })
    >;
typedef $$WalletsTableCreateCompanionBuilder = WalletsCompanion Function({
  Value<int> id,
  required String type,
  Value<int?> initialCycleAmount,
  required int currentBalance,
  Value<DateTime> updatedAt,
});
typedef $$WalletsTableUpdateCompanionBuilder = WalletsCompanion Function({
  Value<int> id,
  Value<String> type,
  Value<int?> initialCycleAmount,
  Value<int> currentBalance,
  Value<DateTime> updatedAt,
});

final class $$WalletsTableReferences
    extends BaseReferences<_$AppDatabase, $WalletsTable, Wallet> {
  $$WalletsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'wallets__id__transactions__wallet_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.walletId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WalletsTableFilterComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialCycleAmount => $composableBuilder(
    column: $table.initialCycleAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentBalance => $composableBuilder(
    column: $table.currentBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.walletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WalletsTableOrderingComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialCycleAmount => $composableBuilder(
    column: $table.initialCycleAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentBalance => $composableBuilder(
    column: $table.currentBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WalletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get initialCycleAmount => $composableBuilder(
    column: $table.initialCycleAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentBalance => $composableBuilder(
    column: $table.currentBalance,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.walletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WalletsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WalletsTable,
          Wallet,
          $$WalletsTableFilterComposer,
          $$WalletsTableOrderingComposer,
          $$WalletsTableAnnotationComposer,
          $$WalletsTableCreateCompanionBuilder,
          $$WalletsTableUpdateCompanionBuilder,
          (Wallet, $$WalletsTableReferences),
          Wallet,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$WalletsTableTableManager(_$AppDatabase db, $WalletsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WalletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WalletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WalletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int?> initialCycleAmount = const Value.absent(),
                Value<int> currentBalance = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WalletsCompanion(
                id: id,
                type: type,
                initialCycleAmount: initialCycleAmount,
                currentBalance: currentBalance,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<int?> initialCycleAmount = const Value.absent(),
                required int currentBalance,
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WalletsCompanion.insert(
                id: id,
                type: type,
                initialCycleAmount: initialCycleAmount,
                currentBalance: currentBalance,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WalletsTable, Wallet>(table),
                  $$WalletsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      Wallet,
                      $WalletsTable,
                      Transaction,
                      $TransactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$WalletsTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$WalletsTableReferences(
                        db,
                        table,
                        p0,
                      ).transactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'wallet_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WalletsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WalletsTable,
      Wallet,
      $$WalletsTableFilterComposer,
      $$WalletsTableOrderingComposer,
      $$WalletsTableAnnotationComposer,
      $$WalletsTableCreateCompanionBuilder,
      $$WalletsTableUpdateCompanionBuilder,
      (Wallet, $$WalletsTableReferences),
      Wallet,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      required int walletId,
      Value<int?> cycleId,
      required int amount,
      required String type,
      required String categoryTag,
      Value<String?> note,
      Value<String> verificationStatus,
      Value<String?> receiptPath,
      Value<DateTime> createdAt,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int> walletId,
      Value<int?> cycleId,
      Value<int> amount,
      Value<String> type,
      Value<String> categoryTag,
      Value<String?> note,
      Value<String> verificationStatus,
      Value<String?> receiptPath,
      Value<DateTime> createdAt,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WalletsTable _walletIdTable(_$AppDatabase db) =>
      db.wallets.createAlias('transactions__wallet_id__wallets__id');

  $$WalletsTableProcessedTableManager get walletId {
    final $_column = $_itemColumn<int>('wallet_id')!;

    final manager = $$WalletsTableTableManager(
      $_db,
      $_db.wallets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_walletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MonthlyCyclesTable _cycleIdTable(_$AppDatabase db) => db.monthlyCycles
      .createAlias('transactions__cycle_id__monthly_cycles__id');

  $$MonthlyCyclesTableProcessedTableManager? get cycleId {
    final $_column = $_itemColumn<int>('cycle_id');
    if ($_column == null) return null;
    final manager = $$MonthlyCyclesTableTableManager(
      $_db,
      $_db.monthlyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryTag => $composableBuilder(
    column: $table.categoryTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptPath => $composableBuilder(
    column: $table.receiptPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$WalletsTableFilterComposer get walletId {
    final $$WalletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.walletId,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableFilterComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MonthlyCyclesTableFilterComposer get cycleId {
    final $$MonthlyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryTag => $composableBuilder(
    column: $table.categoryTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptPath => $composableBuilder(
    column: $table.receiptPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$WalletsTableOrderingComposer get walletId {
    final $$WalletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.walletId,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableOrderingComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MonthlyCyclesTableOrderingComposer get cycleId {
    final $$MonthlyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get categoryTag => $composableBuilder(
    column: $table.categoryTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiptPath => $composableBuilder(
    column: $table.receiptPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$WalletsTableAnnotationComposer get walletId {
    final $$WalletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.walletId,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableAnnotationComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MonthlyCyclesTableAnnotationComposer get cycleId {
    final $$MonthlyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({bool walletId, bool cycleId})
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> walletId = const Value.absent(),
                Value<int?> cycleId = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> categoryTag = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<String?> receiptPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                walletId: walletId,
                cycleId: cycleId,
                amount: amount,
                type: type,
                categoryTag: categoryTag,
                note: note,
                verificationStatus: verificationStatus,
                receiptPath: receiptPath,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int walletId,
                Value<int?> cycleId = const Value.absent(),
                required int amount,
                required String type,
                required String categoryTag,
                Value<String?> note = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<String?> receiptPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                walletId: walletId,
                cycleId: cycleId,
                amount: amount,
                type: type,
                categoryTag: categoryTag,
                note: note,
                verificationStatus: verificationStatus,
                receiptPath: receiptPath,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, Transaction>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({walletId = false, cycleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (walletId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.walletId,
                        referencedTable: $$TransactionsTableReferences
                            ._walletIdTable(db),
                        referencedColumn: $$TransactionsTableReferences
                            ._walletIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (cycleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.cycleId,
                        referencedTable: $$TransactionsTableReferences
                            ._cycleIdTable(db),
                        referencedColumn: $$TransactionsTableReferences
                            ._cycleIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({bool walletId, bool cycleId})
    >;
typedef $$InternalDebtsTableCreateCompanionBuilder =
    InternalDebtsCompanion Function({
      Value<int> id,
      required int borrowedInCycleId,
      required int amount,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime?> paidAt,
    });
typedef $$InternalDebtsTableUpdateCompanionBuilder =
    InternalDebtsCompanion Function({
      Value<int> id,
      Value<int> borrowedInCycleId,
      Value<int> amount,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime?> paidAt,
    });

final class $$InternalDebtsTableReferences
    extends BaseReferences<_$AppDatabase, $InternalDebtsTable, InternalDebt> {
  $$InternalDebtsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MonthlyCyclesTable _borrowedInCycleIdTable(_$AppDatabase db) => db
      .monthlyCycles
      .createAlias('internal_debts__borrowed_in_cycle_id__monthly_cycles__id');

  $$MonthlyCyclesTableProcessedTableManager get borrowedInCycleId {
    final $_column = $_itemColumn<int>('borrowed_in_cycle_id')!;

    final manager = $$MonthlyCyclesTableTableManager(
      $_db,
      $_db.monthlyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_borrowedInCycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InternalDebtsTableFilterComposer
    extends Composer<_$AppDatabase, $InternalDebtsTable> {
  $$InternalDebtsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MonthlyCyclesTableFilterComposer get borrowedInCycleId {
    final $$MonthlyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.borrowedInCycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InternalDebtsTableOrderingComposer
    extends Composer<_$AppDatabase, $InternalDebtsTable> {
  $$InternalDebtsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MonthlyCyclesTableOrderingComposer get borrowedInCycleId {
    final $$MonthlyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.borrowedInCycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InternalDebtsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InternalDebtsTable> {
  $$InternalDebtsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$MonthlyCyclesTableAnnotationComposer get borrowedInCycleId {
    final $$MonthlyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.borrowedInCycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InternalDebtsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InternalDebtsTable,
          InternalDebt,
          $$InternalDebtsTableFilterComposer,
          $$InternalDebtsTableOrderingComposer,
          $$InternalDebtsTableAnnotationComposer,
          $$InternalDebtsTableCreateCompanionBuilder,
          $$InternalDebtsTableUpdateCompanionBuilder,
          (InternalDebt, $$InternalDebtsTableReferences),
          InternalDebt,
          PrefetchHooks Function({bool borrowedInCycleId})
        > {
  $$InternalDebtsTableTableManager(_$AppDatabase db, $InternalDebtsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InternalDebtsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InternalDebtsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InternalDebtsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> borrowedInCycleId = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
              }) => InternalDebtsCompanion(
                id: id,
                borrowedInCycleId: borrowedInCycleId,
                amount: amount,
                status: status,
                createdAt: createdAt,
                paidAt: paidAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int borrowedInCycleId,
                required int amount,
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
              }) => InternalDebtsCompanion.insert(
                id: id,
                borrowedInCycleId: borrowedInCycleId,
                amount: amount,
                status: status,
                createdAt: createdAt,
                paidAt: paidAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InternalDebtsTable, InternalDebt>(table),
                  $$InternalDebtsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({borrowedInCycleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (borrowedInCycleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.borrowedInCycleId,
                        referencedTable: $$InternalDebtsTableReferences
                            ._borrowedInCycleIdTable(db),
                        referencedColumn: $$InternalDebtsTableReferences
                            ._borrowedInCycleIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InternalDebtsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InternalDebtsTable,
      InternalDebt,
      $$InternalDebtsTableFilterComposer,
      $$InternalDebtsTableOrderingComposer,
      $$InternalDebtsTableAnnotationComposer,
      $$InternalDebtsTableCreateCompanionBuilder,
      $$InternalDebtsTableUpdateCompanionBuilder,
      (InternalDebt, $$InternalDebtsTableReferences),
      InternalDebt,
      PrefetchHooks Function({bool borrowedInCycleId})
    >;
typedef $$DailyLogsTableCreateCompanionBuilder = DailyLogsCompanion Function({
  Value<int> id,
  required int cycleId,
  required String logDate,
  required int totalOperationalSpent,
  required int dailyLimitSnapshot,
  Value<String> status,
});
typedef $$DailyLogsTableUpdateCompanionBuilder = DailyLogsCompanion Function({
  Value<int> id,
  Value<int> cycleId,
  Value<String> logDate,
  Value<int> totalOperationalSpent,
  Value<int> dailyLimitSnapshot,
  Value<String> status,
});

final class $$DailyLogsTableReferences
    extends BaseReferences<_$AppDatabase, $DailyLogsTable, DailyLog> {
  $$DailyLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MonthlyCyclesTable _cycleIdTable(_$AppDatabase db) =>
      db.monthlyCycles.createAlias('daily_logs__cycle_id__monthly_cycles__id');

  $$MonthlyCyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<int>('cycle_id')!;

    final manager = $$MonthlyCyclesTableTableManager(
      $_db,
      $_db.monthlyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailyLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalOperationalSpent => $composableBuilder(
    column: $table.totalOperationalSpent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyLimitSnapshot => $composableBuilder(
    column: $table.dailyLimitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$MonthlyCyclesTableFilterComposer get cycleId {
    final $$MonthlyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalOperationalSpent => $composableBuilder(
    column: $table.totalOperationalSpent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyLimitSnapshot => $composableBuilder(
    column: $table.dailyLimitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$MonthlyCyclesTableOrderingComposer get cycleId {
    final $$MonthlyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<int> get totalOperationalSpent => $composableBuilder(
    column: $table.totalOperationalSpent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyLimitSnapshot => $composableBuilder(
    column: $table.dailyLimitSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$MonthlyCyclesTableAnnotationComposer get cycleId {
    final $$MonthlyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.monthlyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MonthlyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.monthlyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyLogsTable,
          DailyLog,
          $$DailyLogsTableFilterComposer,
          $$DailyLogsTableOrderingComposer,
          $$DailyLogsTableAnnotationComposer,
          $$DailyLogsTableCreateCompanionBuilder,
          $$DailyLogsTableUpdateCompanionBuilder,
          (DailyLog, $$DailyLogsTableReferences),
          DailyLog,
          PrefetchHooks Function({bool cycleId})
        > {
  $$DailyLogsTableTableManager(_$AppDatabase db, $DailyLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cycleId = const Value.absent(),
                Value<String> logDate = const Value.absent(),
                Value<int> totalOperationalSpent = const Value.absent(),
                Value<int> dailyLimitSnapshot = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => DailyLogsCompanion(
                id: id,
                cycleId: cycleId,
                logDate: logDate,
                totalOperationalSpent: totalOperationalSpent,
                dailyLimitSnapshot: dailyLimitSnapshot,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cycleId,
                required String logDate,
                required int totalOperationalSpent,
                required int dailyLimitSnapshot,
                Value<String> status = const Value.absent(),
              }) => DailyLogsCompanion.insert(
                id: id,
                cycleId: cycleId,
                logDate: logDate,
                totalOperationalSpent: totalOperationalSpent,
                dailyLimitSnapshot: dailyLimitSnapshot,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyLogsTable, DailyLog>(table),
                  $$DailyLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cycleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (cycleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.cycleId,
                        referencedTable: $$DailyLogsTableReferences
                            ._cycleIdTable(db),
                        referencedColumn: $$DailyLogsTableReferences
                            ._cycleIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DailyLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyLogsTable,
      DailyLog,
      $$DailyLogsTableFilterComposer,
      $$DailyLogsTableOrderingComposer,
      $$DailyLogsTableAnnotationComposer,
      $$DailyLogsTableCreateCompanionBuilder,
      $$DailyLogsTableUpdateCompanionBuilder,
      (DailyLog, $$DailyLogsTableReferences),
      DailyLog,
      PrefetchHooks Function({bool cycleId})
    >;
typedef $$AppStatsTableCreateCompanionBuilder = AppStatsCompanion Function({
  Value<int> id,
  Value<int> currentStreak,
  Value<int> longestStreak,
  required String lastEvaluatedDate,
});
typedef $$AppStatsTableUpdateCompanionBuilder = AppStatsCompanion Function({
  Value<int> id,
  Value<int> currentStreak,
  Value<int> longestStreak,
  Value<String> lastEvaluatedDate,
});

class $$AppStatsTableFilterComposer
    extends Composer<_$AppDatabase, $AppStatsTable> {
  $$AppStatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastEvaluatedDate => $composableBuilder(
    column: $table.lastEvaluatedDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppStatsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppStatsTable> {
  $$AppStatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastEvaluatedDate => $composableBuilder(
    column: $table.lastEvaluatedDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppStatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppStatsTable> {
  $$AppStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastEvaluatedDate => $composableBuilder(
    column: $table.lastEvaluatedDate,
    builder: (column) => column,
  );
}

class $$AppStatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppStatsTable,
          AppStat,
          $$AppStatsTableFilterComposer,
          $$AppStatsTableOrderingComposer,
          $$AppStatsTableAnnotationComposer,
          $$AppStatsTableCreateCompanionBuilder,
          $$AppStatsTableUpdateCompanionBuilder,
          (AppStat, BaseReferences<_$AppDatabase, $AppStatsTable, AppStat>),
          AppStat,
          PrefetchHooks Function()
        > {
  $$AppStatsTableTableManager(_$AppDatabase db, $AppStatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> longestStreak = const Value.absent(),
                Value<String> lastEvaluatedDate = const Value.absent(),
              }) => AppStatsCompanion(
                id: id,
                currentStreak: currentStreak,
                longestStreak: longestStreak,
                lastEvaluatedDate: lastEvaluatedDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> longestStreak = const Value.absent(),
                required String lastEvaluatedDate,
              }) => AppStatsCompanion.insert(
                id: id,
                currentStreak: currentStreak,
                longestStreak: longestStreak,
                lastEvaluatedDate: lastEvaluatedDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppStatsTable, AppStat>(table),
                  BaseReferences<_$AppDatabase, $AppStatsTable, AppStat>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppStatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppStatsTable,
      AppStat,
      $$AppStatsTableFilterComposer,
      $$AppStatsTableOrderingComposer,
      $$AppStatsTableAnnotationComposer,
      $$AppStatsTableCreateCompanionBuilder,
      $$AppStatsTableUpdateCompanionBuilder,
      (AppStat, BaseReferences<_$AppDatabase, $AppStatsTable, AppStat>),
      AppStat,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MasterVaultsTableTableManager get masterVaults =>
      $$MasterVaultsTableTableManager(_db, _db.masterVaults);
  $$MonthlyCyclesTableTableManager get monthlyCycles =>
      $$MonthlyCyclesTableTableManager(_db, _db.monthlyCycles);
  $$WalletsTableTableManager get wallets =>
      $$WalletsTableTableManager(_db, _db.wallets);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$InternalDebtsTableTableManager get internalDebts =>
      $$InternalDebtsTableTableManager(_db, _db.internalDebts);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db, _db.dailyLogs);
  $$AppStatsTableTableManager get appStats =>
      $$AppStatsTableTableManager(_db, _db.appStats);
}
