// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $OptionSetsTable extends OptionSets
    with TableInfo<$OptionSetsTable, OptionSetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OptionSetsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedKeyMeta = const VerificationMeta(
    'seedKey',
  );
  @override
  late final GeneratedColumn<String> seedKey = GeneratedColumn<String>(
    'seed_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    seedKey,
    sortOrder,
    createdAt,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'option_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<OptionSetRow> instance, {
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
    if (data.containsKey('seed_key')) {
      context.handle(
        _seedKeyMeta,
        seedKey.isAcceptableOrUnknown(data['seed_key']!, _seedKeyMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OptionSetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OptionSetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      seedKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seed_key'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $OptionSetsTable createAlias(String alias) {
    return $OptionSetsTable(attachedDatabase, alias);
  }
}

class OptionSetRow extends DataClass implements Insertable<OptionSetRow> {
  final int id;
  final String name;

  /// Identifies a seeded set so its name can be localized. Cleared the moment
  /// the user renames it, which makes their wording win in every language.
  final String? seedKey;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime? archivedAt;
  const OptionSetRow({
    required this.id,
    required this.name,
    this.seedKey,
    required this.sortOrder,
    required this.createdAt,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || seedKey != null) {
      map['seed_key'] = Variable<String>(seedKey);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  OptionSetsCompanion toCompanion(bool nullToAbsent) {
    return OptionSetsCompanion(
      id: Value(id),
      name: Value(name),
      seedKey: seedKey == null && nullToAbsent
          ? const Value.absent()
          : Value(seedKey),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory OptionSetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OptionSetRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      seedKey: serializer.fromJson<String?>(json['seedKey']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'seedKey': serializer.toJson<String?>(seedKey),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  OptionSetRow copyWith({
    int? id,
    String? name,
    Value<String?> seedKey = const Value.absent(),
    int? sortOrder,
    DateTime? createdAt,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => OptionSetRow(
    id: id ?? this.id,
    name: name ?? this.name,
    seedKey: seedKey.present ? seedKey.value : this.seedKey,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  OptionSetRow copyWithCompanion(OptionSetsCompanion data) {
    return OptionSetRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      seedKey: data.seedKey.present ? data.seedKey.value : this.seedKey,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OptionSetRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('seedKey: $seedKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, seedKey, sortOrder, createdAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OptionSetRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.seedKey == this.seedKey &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.archivedAt == this.archivedAt);
}

class OptionSetsCompanion extends UpdateCompanion<OptionSetRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> seedKey;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime?> archivedAt;
  const OptionSetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.seedKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  OptionSetsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.seedKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.archivedAt = const Value.absent(),
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<OptionSetRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? seedKey,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (seedKey != null) 'seed_key': seedKey,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  OptionSetsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? seedKey,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime?>? archivedAt,
  }) {
    return OptionSetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      seedKey: seedKey ?? this.seedKey,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      archivedAt: archivedAt ?? this.archivedAt,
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
    if (seedKey.present) {
      map['seed_key'] = Variable<String>(seedKey.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OptionSetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('seedKey: $seedKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $AmalsTable extends Amals with TableInfo<$AmalsTable, AmalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AmalsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Frequency, int> frequency =
      GeneratedColumn<int>(
        'frequency',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<Frequency>($AmalsTable.$converterfrequency);
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<int> target = GeneratedColumn<int>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _weeklyDayMeta = const VerificationMeta(
    'weeklyDay',
  );
  @override
  late final GeneratedColumn<int> weeklyDay = GeneratedColumn<int>(
    'weekly_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weeklyDaysMeta = const VerificationMeta(
    'weeklyDays',
  );
  @override
  late final GeneratedColumn<String> weeklyDays = GeneratedColumn<String>(
    'weekly_days',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monthlyDateMeta = const VerificationMeta(
    'monthlyDate',
  );
  @override
  late final GeneratedColumn<int> monthlyDate = GeneratedColumn<int>(
    'monthly_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monthlyDatesMeta = const VerificationMeta(
    'monthlyDates',
  );
  @override
  late final GeneratedColumn<String> monthlyDates = GeneratedColumn<String>(
    'monthly_dates',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _periodTargetMeta = const VerificationMeta(
    'periodTarget',
  );
  @override
  late final GeneratedColumn<int> periodTarget = GeneratedColumn<int>(
    'period_target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _defaultCheckedMeta = const VerificationMeta(
    'defaultChecked',
  );
  @override
  late final GeneratedColumn<bool> defaultChecked = GeneratedColumn<bool>(
    'default_checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("default_checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isSeedMeta = const VerificationMeta('isSeed');
  @override
  late final GeneratedColumn<bool> isSeed = GeneratedColumn<bool>(
    'is_seed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_seed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('⭐'),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _optionSetIdMeta = const VerificationMeta(
    'optionSetId',
  );
  @override
  late final GeneratedColumn<int> optionSetId = GeneratedColumn<int>(
    'option_set_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES option_sets (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _requireChoiceMeta = const VerificationMeta(
    'requireChoice',
  );
  @override
  late final GeneratedColumn<bool> requireChoice = GeneratedColumn<bool>(
    'require_choice',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("require_choice" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    frequency,
    target,
    weeklyDay,
    weeklyDays,
    monthlyDate,
    monthlyDates,
    periodTarget,
    defaultChecked,
    reminderTime,
    sortOrder,
    isSeed,
    icon,
    category,
    optionSetId,
    requireChoice,
    createdAt,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'amals';
  @override
  VerificationContext validateIntegrity(
    Insertable<AmalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    }
    if (data.containsKey('weekly_day')) {
      context.handle(
        _weeklyDayMeta,
        weeklyDay.isAcceptableOrUnknown(data['weekly_day']!, _weeklyDayMeta),
      );
    }
    if (data.containsKey('weekly_days')) {
      context.handle(
        _weeklyDaysMeta,
        weeklyDays.isAcceptableOrUnknown(data['weekly_days']!, _weeklyDaysMeta),
      );
    }
    if (data.containsKey('monthly_date')) {
      context.handle(
        _monthlyDateMeta,
        monthlyDate.isAcceptableOrUnknown(
          data['monthly_date']!,
          _monthlyDateMeta,
        ),
      );
    }
    if (data.containsKey('monthly_dates')) {
      context.handle(
        _monthlyDatesMeta,
        monthlyDates.isAcceptableOrUnknown(
          data['monthly_dates']!,
          _monthlyDatesMeta,
        ),
      );
    }
    if (data.containsKey('period_target')) {
      context.handle(
        _periodTargetMeta,
        periodTarget.isAcceptableOrUnknown(
          data['period_target']!,
          _periodTargetMeta,
        ),
      );
    }
    if (data.containsKey('default_checked')) {
      context.handle(
        _defaultCheckedMeta,
        defaultChecked.isAcceptableOrUnknown(
          data['default_checked']!,
          _defaultCheckedMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_seed')) {
      context.handle(
        _isSeedMeta,
        isSeed.isAcceptableOrUnknown(data['is_seed']!, _isSeedMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('option_set_id')) {
      context.handle(
        _optionSetIdMeta,
        optionSetId.isAcceptableOrUnknown(
          data['option_set_id']!,
          _optionSetIdMeta,
        ),
      );
    }
    if (data.containsKey('require_choice')) {
      context.handle(
        _requireChoiceMeta,
        requireChoice.isAcceptableOrUnknown(
          data['require_choice']!,
          _requireChoiceMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AmalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AmalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      frequency: $AmalsTable.$converterfrequency.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}frequency'],
        )!,
      ),
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target'],
      )!,
      weeklyDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_day'],
      ),
      weeklyDays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekly_days'],
      ),
      monthlyDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_date'],
      ),
      monthlyDates: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monthly_dates'],
      ),
      periodTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_target'],
      )!,
      defaultChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}default_checked'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isSeed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_seed'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      optionSetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}option_set_id'],
      ),
      requireChoice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}require_choice'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $AmalsTable createAlias(String alias) {
    return $AmalsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Frequency, int, int> $converterfrequency =
      const EnumIndexConverter<Frequency>(Frequency.values);
}

class AmalRow extends DataClass implements Insertable<AmalRow> {
  final int id;
  final String title;
  final Frequency frequency;

  /// 0 = no goal: any amount completes the day.
  final int target;
  final int? weeklyDay;
  final String? weeklyDays;
  final int? monthlyDate;
  final String? monthlyDates;
  final int periodTarget;
  final bool defaultChecked;
  final String? reminderTime;
  final int sortOrder;
  final bool isSeed;
  final String icon;
  final String? category;
  final int? optionSetId;
  final bool requireChoice;
  final DateTime createdAt;
  final DateTime? archivedAt;
  const AmalRow({
    required this.id,
    required this.title,
    required this.frequency,
    required this.target,
    this.weeklyDay,
    this.weeklyDays,
    this.monthlyDate,
    this.monthlyDates,
    required this.periodTarget,
    required this.defaultChecked,
    this.reminderTime,
    required this.sortOrder,
    required this.isSeed,
    required this.icon,
    this.category,
    this.optionSetId,
    required this.requireChoice,
    required this.createdAt,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    {
      map['frequency'] = Variable<int>(
        $AmalsTable.$converterfrequency.toSql(frequency),
      );
    }
    map['target'] = Variable<int>(target);
    if (!nullToAbsent || weeklyDay != null) {
      map['weekly_day'] = Variable<int>(weeklyDay);
    }
    if (!nullToAbsent || weeklyDays != null) {
      map['weekly_days'] = Variable<String>(weeklyDays);
    }
    if (!nullToAbsent || monthlyDate != null) {
      map['monthly_date'] = Variable<int>(monthlyDate);
    }
    if (!nullToAbsent || monthlyDates != null) {
      map['monthly_dates'] = Variable<String>(monthlyDates);
    }
    map['period_target'] = Variable<int>(periodTarget);
    map['default_checked'] = Variable<bool>(defaultChecked);
    if (!nullToAbsent || reminderTime != null) {
      map['reminder_time'] = Variable<String>(reminderTime);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_seed'] = Variable<bool>(isSeed);
    map['icon'] = Variable<String>(icon);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || optionSetId != null) {
      map['option_set_id'] = Variable<int>(optionSetId);
    }
    map['require_choice'] = Variable<bool>(requireChoice);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  AmalsCompanion toCompanion(bool nullToAbsent) {
    return AmalsCompanion(
      id: Value(id),
      title: Value(title),
      frequency: Value(frequency),
      target: Value(target),
      weeklyDay: weeklyDay == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyDay),
      weeklyDays: weeklyDays == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyDays),
      monthlyDate: monthlyDate == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyDate),
      monthlyDates: monthlyDates == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyDates),
      periodTarget: Value(periodTarget),
      defaultChecked: Value(defaultChecked),
      reminderTime: reminderTime == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderTime),
      sortOrder: Value(sortOrder),
      isSeed: Value(isSeed),
      icon: Value(icon),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      optionSetId: optionSetId == null && nullToAbsent
          ? const Value.absent()
          : Value(optionSetId),
      requireChoice: Value(requireChoice),
      createdAt: Value(createdAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory AmalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AmalRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      frequency: $AmalsTable.$converterfrequency.fromJson(
        serializer.fromJson<int>(json['frequency']),
      ),
      target: serializer.fromJson<int>(json['target']),
      weeklyDay: serializer.fromJson<int?>(json['weeklyDay']),
      weeklyDays: serializer.fromJson<String?>(json['weeklyDays']),
      monthlyDate: serializer.fromJson<int?>(json['monthlyDate']),
      monthlyDates: serializer.fromJson<String?>(json['monthlyDates']),
      periodTarget: serializer.fromJson<int>(json['periodTarget']),
      defaultChecked: serializer.fromJson<bool>(json['defaultChecked']),
      reminderTime: serializer.fromJson<String?>(json['reminderTime']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isSeed: serializer.fromJson<bool>(json['isSeed']),
      icon: serializer.fromJson<String>(json['icon']),
      category: serializer.fromJson<String?>(json['category']),
      optionSetId: serializer.fromJson<int?>(json['optionSetId']),
      requireChoice: serializer.fromJson<bool>(json['requireChoice']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'frequency': serializer.toJson<int>(
        $AmalsTable.$converterfrequency.toJson(frequency),
      ),
      'target': serializer.toJson<int>(target),
      'weeklyDay': serializer.toJson<int?>(weeklyDay),
      'weeklyDays': serializer.toJson<String?>(weeklyDays),
      'monthlyDate': serializer.toJson<int?>(monthlyDate),
      'monthlyDates': serializer.toJson<String?>(monthlyDates),
      'periodTarget': serializer.toJson<int>(periodTarget),
      'defaultChecked': serializer.toJson<bool>(defaultChecked),
      'reminderTime': serializer.toJson<String?>(reminderTime),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isSeed': serializer.toJson<bool>(isSeed),
      'icon': serializer.toJson<String>(icon),
      'category': serializer.toJson<String?>(category),
      'optionSetId': serializer.toJson<int?>(optionSetId),
      'requireChoice': serializer.toJson<bool>(requireChoice),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  AmalRow copyWith({
    int? id,
    String? title,
    Frequency? frequency,
    int? target,
    Value<int?> weeklyDay = const Value.absent(),
    Value<String?> weeklyDays = const Value.absent(),
    Value<int?> monthlyDate = const Value.absent(),
    Value<String?> monthlyDates = const Value.absent(),
    int? periodTarget,
    bool? defaultChecked,
    Value<String?> reminderTime = const Value.absent(),
    int? sortOrder,
    bool? isSeed,
    String? icon,
    Value<String?> category = const Value.absent(),
    Value<int?> optionSetId = const Value.absent(),
    bool? requireChoice,
    DateTime? createdAt,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => AmalRow(
    id: id ?? this.id,
    title: title ?? this.title,
    frequency: frequency ?? this.frequency,
    target: target ?? this.target,
    weeklyDay: weeklyDay.present ? weeklyDay.value : this.weeklyDay,
    weeklyDays: weeklyDays.present ? weeklyDays.value : this.weeklyDays,
    monthlyDate: monthlyDate.present ? monthlyDate.value : this.monthlyDate,
    monthlyDates: monthlyDates.present ? monthlyDates.value : this.monthlyDates,
    periodTarget: periodTarget ?? this.periodTarget,
    defaultChecked: defaultChecked ?? this.defaultChecked,
    reminderTime: reminderTime.present ? reminderTime.value : this.reminderTime,
    sortOrder: sortOrder ?? this.sortOrder,
    isSeed: isSeed ?? this.isSeed,
    icon: icon ?? this.icon,
    category: category.present ? category.value : this.category,
    optionSetId: optionSetId.present ? optionSetId.value : this.optionSetId,
    requireChoice: requireChoice ?? this.requireChoice,
    createdAt: createdAt ?? this.createdAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  AmalRow copyWithCompanion(AmalsCompanion data) {
    return AmalRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      target: data.target.present ? data.target.value : this.target,
      weeklyDay: data.weeklyDay.present ? data.weeklyDay.value : this.weeklyDay,
      weeklyDays: data.weeklyDays.present
          ? data.weeklyDays.value
          : this.weeklyDays,
      monthlyDate: data.monthlyDate.present
          ? data.monthlyDate.value
          : this.monthlyDate,
      monthlyDates: data.monthlyDates.present
          ? data.monthlyDates.value
          : this.monthlyDates,
      periodTarget: data.periodTarget.present
          ? data.periodTarget.value
          : this.periodTarget,
      defaultChecked: data.defaultChecked.present
          ? data.defaultChecked.value
          : this.defaultChecked,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isSeed: data.isSeed.present ? data.isSeed.value : this.isSeed,
      icon: data.icon.present ? data.icon.value : this.icon,
      category: data.category.present ? data.category.value : this.category,
      optionSetId: data.optionSetId.present
          ? data.optionSetId.value
          : this.optionSetId,
      requireChoice: data.requireChoice.present
          ? data.requireChoice.value
          : this.requireChoice,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AmalRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('frequency: $frequency, ')
          ..write('target: $target, ')
          ..write('weeklyDay: $weeklyDay, ')
          ..write('weeklyDays: $weeklyDays, ')
          ..write('monthlyDate: $monthlyDate, ')
          ..write('monthlyDates: $monthlyDates, ')
          ..write('periodTarget: $periodTarget, ')
          ..write('defaultChecked: $defaultChecked, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSeed: $isSeed, ')
          ..write('icon: $icon, ')
          ..write('category: $category, ')
          ..write('optionSetId: $optionSetId, ')
          ..write('requireChoice: $requireChoice, ')
          ..write('createdAt: $createdAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    frequency,
    target,
    weeklyDay,
    weeklyDays,
    monthlyDate,
    monthlyDates,
    periodTarget,
    defaultChecked,
    reminderTime,
    sortOrder,
    isSeed,
    icon,
    category,
    optionSetId,
    requireChoice,
    createdAt,
    archivedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AmalRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.frequency == this.frequency &&
          other.target == this.target &&
          other.weeklyDay == this.weeklyDay &&
          other.weeklyDays == this.weeklyDays &&
          other.monthlyDate == this.monthlyDate &&
          other.monthlyDates == this.monthlyDates &&
          other.periodTarget == this.periodTarget &&
          other.defaultChecked == this.defaultChecked &&
          other.reminderTime == this.reminderTime &&
          other.sortOrder == this.sortOrder &&
          other.isSeed == this.isSeed &&
          other.icon == this.icon &&
          other.category == this.category &&
          other.optionSetId == this.optionSetId &&
          other.requireChoice == this.requireChoice &&
          other.createdAt == this.createdAt &&
          other.archivedAt == this.archivedAt);
}

class AmalsCompanion extends UpdateCompanion<AmalRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<Frequency> frequency;
  final Value<int> target;
  final Value<int?> weeklyDay;
  final Value<String?> weeklyDays;
  final Value<int?> monthlyDate;
  final Value<String?> monthlyDates;
  final Value<int> periodTarget;
  final Value<bool> defaultChecked;
  final Value<String?> reminderTime;
  final Value<int> sortOrder;
  final Value<bool> isSeed;
  final Value<String> icon;
  final Value<String?> category;
  final Value<int?> optionSetId;
  final Value<bool> requireChoice;
  final Value<DateTime> createdAt;
  final Value<DateTime?> archivedAt;
  const AmalsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.frequency = const Value.absent(),
    this.target = const Value.absent(),
    this.weeklyDay = const Value.absent(),
    this.weeklyDays = const Value.absent(),
    this.monthlyDate = const Value.absent(),
    this.monthlyDates = const Value.absent(),
    this.periodTarget = const Value.absent(),
    this.defaultChecked = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isSeed = const Value.absent(),
    this.icon = const Value.absent(),
    this.category = const Value.absent(),
    this.optionSetId = const Value.absent(),
    this.requireChoice = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  AmalsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required Frequency frequency,
    this.target = const Value.absent(),
    this.weeklyDay = const Value.absent(),
    this.weeklyDays = const Value.absent(),
    this.monthlyDate = const Value.absent(),
    this.monthlyDates = const Value.absent(),
    this.periodTarget = const Value.absent(),
    this.defaultChecked = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isSeed = const Value.absent(),
    this.icon = const Value.absent(),
    this.category = const Value.absent(),
    this.optionSetId = const Value.absent(),
    this.requireChoice = const Value.absent(),
    required DateTime createdAt,
    this.archivedAt = const Value.absent(),
  }) : title = Value(title),
       frequency = Value(frequency),
       createdAt = Value(createdAt);
  static Insertable<AmalRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? frequency,
    Expression<int>? target,
    Expression<int>? weeklyDay,
    Expression<String>? weeklyDays,
    Expression<int>? monthlyDate,
    Expression<String>? monthlyDates,
    Expression<int>? periodTarget,
    Expression<bool>? defaultChecked,
    Expression<String>? reminderTime,
    Expression<int>? sortOrder,
    Expression<bool>? isSeed,
    Expression<String>? icon,
    Expression<String>? category,
    Expression<int>? optionSetId,
    Expression<bool>? requireChoice,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (frequency != null) 'frequency': frequency,
      if (target != null) 'target': target,
      if (weeklyDay != null) 'weekly_day': weeklyDay,
      if (weeklyDays != null) 'weekly_days': weeklyDays,
      if (monthlyDate != null) 'monthly_date': monthlyDate,
      if (monthlyDates != null) 'monthly_dates': monthlyDates,
      if (periodTarget != null) 'period_target': periodTarget,
      if (defaultChecked != null) 'default_checked': defaultChecked,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isSeed != null) 'is_seed': isSeed,
      if (icon != null) 'icon': icon,
      if (category != null) 'category': category,
      if (optionSetId != null) 'option_set_id': optionSetId,
      if (requireChoice != null) 'require_choice': requireChoice,
      if (createdAt != null) 'created_at': createdAt,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  AmalsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<Frequency>? frequency,
    Value<int>? target,
    Value<int?>? weeklyDay,
    Value<String?>? weeklyDays,
    Value<int?>? monthlyDate,
    Value<String?>? monthlyDates,
    Value<int>? periodTarget,
    Value<bool>? defaultChecked,
    Value<String?>? reminderTime,
    Value<int>? sortOrder,
    Value<bool>? isSeed,
    Value<String>? icon,
    Value<String?>? category,
    Value<int?>? optionSetId,
    Value<bool>? requireChoice,
    Value<DateTime>? createdAt,
    Value<DateTime?>? archivedAt,
  }) {
    return AmalsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      frequency: frequency ?? this.frequency,
      target: target ?? this.target,
      weeklyDay: weeklyDay ?? this.weeklyDay,
      weeklyDays: weeklyDays ?? this.weeklyDays,
      monthlyDate: monthlyDate ?? this.monthlyDate,
      monthlyDates: monthlyDates ?? this.monthlyDates,
      periodTarget: periodTarget ?? this.periodTarget,
      defaultChecked: defaultChecked ?? this.defaultChecked,
      reminderTime: reminderTime ?? this.reminderTime,
      sortOrder: sortOrder ?? this.sortOrder,
      isSeed: isSeed ?? this.isSeed,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      optionSetId: optionSetId ?? this.optionSetId,
      requireChoice: requireChoice ?? this.requireChoice,
      createdAt: createdAt ?? this.createdAt,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<int>(
        $AmalsTable.$converterfrequency.toSql(frequency.value),
      );
    }
    if (target.present) {
      map['target'] = Variable<int>(target.value);
    }
    if (weeklyDay.present) {
      map['weekly_day'] = Variable<int>(weeklyDay.value);
    }
    if (weeklyDays.present) {
      map['weekly_days'] = Variable<String>(weeklyDays.value);
    }
    if (monthlyDate.present) {
      map['monthly_date'] = Variable<int>(monthlyDate.value);
    }
    if (monthlyDates.present) {
      map['monthly_dates'] = Variable<String>(monthlyDates.value);
    }
    if (periodTarget.present) {
      map['period_target'] = Variable<int>(periodTarget.value);
    }
    if (defaultChecked.present) {
      map['default_checked'] = Variable<bool>(defaultChecked.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isSeed.present) {
      map['is_seed'] = Variable<bool>(isSeed.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (optionSetId.present) {
      map['option_set_id'] = Variable<int>(optionSetId.value);
    }
    if (requireChoice.present) {
      map['require_choice'] = Variable<bool>(requireChoice.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AmalsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('frequency: $frequency, ')
          ..write('target: $target, ')
          ..write('weeklyDay: $weeklyDay, ')
          ..write('weeklyDays: $weeklyDays, ')
          ..write('monthlyDate: $monthlyDate, ')
          ..write('monthlyDates: $monthlyDates, ')
          ..write('periodTarget: $periodTarget, ')
          ..write('defaultChecked: $defaultChecked, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSeed: $isSeed, ')
          ..write('icon: $icon, ')
          ..write('category: $category, ')
          ..write('optionSetId: $optionSetId, ')
          ..write('requireChoice: $requireChoice, ')
          ..write('createdAt: $createdAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $OptionSetItemsTable extends OptionSetItems
    with TableInfo<$OptionSetItemsTable, OptionSetItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OptionSetItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _setIdMeta = const VerificationMeta('setId');
  @override
  late final GeneratedColumn<int> setId = GeneratedColumn<int>(
    'set_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES option_sets (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedKeyMeta = const VerificationMeta(
    'seedKey',
  );
  @override
  late final GeneratedColumn<String> seedKey = GeneratedColumn<String>(
    'seed_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    setId,
    label,
    seedKey,
    sortOrder,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'option_set_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OptionSetItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('set_id')) {
      context.handle(
        _setIdMeta,
        setId.isAcceptableOrUnknown(data['set_id']!, _setIdMeta),
      );
    } else if (isInserting) {
      context.missing(_setIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('seed_key')) {
      context.handle(
        _seedKeyMeta,
        seedKey.isAcceptableOrUnknown(data['seed_key']!, _seedKeyMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OptionSetItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OptionSetItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      setId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      seedKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seed_key'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $OptionSetItemsTable createAlias(String alias) {
    return $OptionSetItemsTable(attachedDatabase, alias);
  }
}

class OptionSetItemRow extends DataClass
    implements Insertable<OptionSetItemRow> {
  final int id;
  final int setId;
  final String label;
  final String? seedKey;
  final int sortOrder;
  final DateTime? archivedAt;
  const OptionSetItemRow({
    required this.id,
    required this.setId,
    required this.label,
    this.seedKey,
    required this.sortOrder,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['set_id'] = Variable<int>(setId);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || seedKey != null) {
      map['seed_key'] = Variable<String>(seedKey);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  OptionSetItemsCompanion toCompanion(bool nullToAbsent) {
    return OptionSetItemsCompanion(
      id: Value(id),
      setId: Value(setId),
      label: Value(label),
      seedKey: seedKey == null && nullToAbsent
          ? const Value.absent()
          : Value(seedKey),
      sortOrder: Value(sortOrder),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory OptionSetItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OptionSetItemRow(
      id: serializer.fromJson<int>(json['id']),
      setId: serializer.fromJson<int>(json['setId']),
      label: serializer.fromJson<String>(json['label']),
      seedKey: serializer.fromJson<String?>(json['seedKey']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'setId': serializer.toJson<int>(setId),
      'label': serializer.toJson<String>(label),
      'seedKey': serializer.toJson<String?>(seedKey),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  OptionSetItemRow copyWith({
    int? id,
    int? setId,
    String? label,
    Value<String?> seedKey = const Value.absent(),
    int? sortOrder,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => OptionSetItemRow(
    id: id ?? this.id,
    setId: setId ?? this.setId,
    label: label ?? this.label,
    seedKey: seedKey.present ? seedKey.value : this.seedKey,
    sortOrder: sortOrder ?? this.sortOrder,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  OptionSetItemRow copyWithCompanion(OptionSetItemsCompanion data) {
    return OptionSetItemRow(
      id: data.id.present ? data.id.value : this.id,
      setId: data.setId.present ? data.setId.value : this.setId,
      label: data.label.present ? data.label.value : this.label,
      seedKey: data.seedKey.present ? data.seedKey.value : this.seedKey,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OptionSetItemRow(')
          ..write('id: $id, ')
          ..write('setId: $setId, ')
          ..write('label: $label, ')
          ..write('seedKey: $seedKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, setId, label, seedKey, sortOrder, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OptionSetItemRow &&
          other.id == this.id &&
          other.setId == this.setId &&
          other.label == this.label &&
          other.seedKey == this.seedKey &&
          other.sortOrder == this.sortOrder &&
          other.archivedAt == this.archivedAt);
}

class OptionSetItemsCompanion extends UpdateCompanion<OptionSetItemRow> {
  final Value<int> id;
  final Value<int> setId;
  final Value<String> label;
  final Value<String?> seedKey;
  final Value<int> sortOrder;
  final Value<DateTime?> archivedAt;
  const OptionSetItemsCompanion({
    this.id = const Value.absent(),
    this.setId = const Value.absent(),
    this.label = const Value.absent(),
    this.seedKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.archivedAt = const Value.absent(),
  });
  OptionSetItemsCompanion.insert({
    this.id = const Value.absent(),
    required int setId,
    required String label,
    this.seedKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.archivedAt = const Value.absent(),
  }) : setId = Value(setId),
       label = Value(label);
  static Insertable<OptionSetItemRow> custom({
    Expression<int>? id,
    Expression<int>? setId,
    Expression<String>? label,
    Expression<String>? seedKey,
    Expression<int>? sortOrder,
    Expression<DateTime>? archivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (setId != null) 'set_id': setId,
      if (label != null) 'label': label,
      if (seedKey != null) 'seed_key': seedKey,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (archivedAt != null) 'archived_at': archivedAt,
    });
  }

  OptionSetItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? setId,
    Value<String>? label,
    Value<String?>? seedKey,
    Value<int>? sortOrder,
    Value<DateTime?>? archivedAt,
  }) {
    return OptionSetItemsCompanion(
      id: id ?? this.id,
      setId: setId ?? this.setId,
      label: label ?? this.label,
      seedKey: seedKey ?? this.seedKey,
      sortOrder: sortOrder ?? this.sortOrder,
      archivedAt: archivedAt ?? this.archivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (setId.present) {
      map['set_id'] = Variable<int>(setId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (seedKey.present) {
      map['seed_key'] = Variable<String>(seedKey.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OptionSetItemsCompanion(')
          ..write('id: $id, ')
          ..write('setId: $setId, ')
          ..write('label: $label, ')
          ..write('seedKey: $seedKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }
}

class $CompletionsTable extends Completions
    with TableInfo<$CompletionsTable, CompletionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompletionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _amalIdMeta = const VerificationMeta('amalId');
  @override
  late final GeneratedColumn<int> amalId = GeneratedColumn<int>(
    'amal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES amals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _muhasabaDateMeta = const VerificationMeta(
    'muhasabaDate',
  );
  @override
  late final GeneratedColumn<DateTime> muhasabaDate = GeneratedColumn<DateTime>(
    'muhasaba_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<int> progress = GeneratedColumn<int>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _optionItemIdMeta = const VerificationMeta(
    'optionItemId',
  );
  @override
  late final GeneratedColumn<int> optionItemId = GeneratedColumn<int>(
    'option_item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES option_set_items (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    amalId,
    muhasabaDate,
    progress,
    note,
    optionItemId,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompletionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('amal_id')) {
      context.handle(
        _amalIdMeta,
        amalId.isAcceptableOrUnknown(data['amal_id']!, _amalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_amalIdMeta);
    }
    if (data.containsKey('muhasaba_date')) {
      context.handle(
        _muhasabaDateMeta,
        muhasabaDate.isAcceptableOrUnknown(
          data['muhasaba_date']!,
          _muhasabaDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_muhasabaDateMeta);
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('option_item_id')) {
      context.handle(
        _optionItemIdMeta,
        optionItemId.isAcceptableOrUnknown(
          data['option_item_id']!,
          _optionItemIdMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {amalId, muhasabaDate},
  ];
  @override
  CompletionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompletionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      amalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amal_id'],
      )!,
      muhasabaDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}muhasaba_date'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}progress'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      optionItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}option_item_id'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $CompletionsTable createAlias(String alias) {
    return $CompletionsTable(attachedDatabase, alias);
  }
}

class CompletionRow extends DataClass implements Insertable<CompletionRow> {
  final int id;
  final int amalId;
  final DateTime muhasabaDate;
  final int progress;
  final String? note;
  final int? optionItemId;
  final DateTime? completedAt;
  const CompletionRow({
    required this.id,
    required this.amalId,
    required this.muhasabaDate,
    required this.progress,
    this.note,
    this.optionItemId,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['amal_id'] = Variable<int>(amalId);
    map['muhasaba_date'] = Variable<DateTime>(muhasabaDate);
    map['progress'] = Variable<int>(progress);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || optionItemId != null) {
      map['option_item_id'] = Variable<int>(optionItemId);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  CompletionsCompanion toCompanion(bool nullToAbsent) {
    return CompletionsCompanion(
      id: Value(id),
      amalId: Value(amalId),
      muhasabaDate: Value(muhasabaDate),
      progress: Value(progress),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      optionItemId: optionItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(optionItemId),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory CompletionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompletionRow(
      id: serializer.fromJson<int>(json['id']),
      amalId: serializer.fromJson<int>(json['amalId']),
      muhasabaDate: serializer.fromJson<DateTime>(json['muhasabaDate']),
      progress: serializer.fromJson<int>(json['progress']),
      note: serializer.fromJson<String?>(json['note']),
      optionItemId: serializer.fromJson<int?>(json['optionItemId']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'amalId': serializer.toJson<int>(amalId),
      'muhasabaDate': serializer.toJson<DateTime>(muhasabaDate),
      'progress': serializer.toJson<int>(progress),
      'note': serializer.toJson<String?>(note),
      'optionItemId': serializer.toJson<int?>(optionItemId),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  CompletionRow copyWith({
    int? id,
    int? amalId,
    DateTime? muhasabaDate,
    int? progress,
    Value<String?> note = const Value.absent(),
    Value<int?> optionItemId = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
  }) => CompletionRow(
    id: id ?? this.id,
    amalId: amalId ?? this.amalId,
    muhasabaDate: muhasabaDate ?? this.muhasabaDate,
    progress: progress ?? this.progress,
    note: note.present ? note.value : this.note,
    optionItemId: optionItemId.present ? optionItemId.value : this.optionItemId,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  CompletionRow copyWithCompanion(CompletionsCompanion data) {
    return CompletionRow(
      id: data.id.present ? data.id.value : this.id,
      amalId: data.amalId.present ? data.amalId.value : this.amalId,
      muhasabaDate: data.muhasabaDate.present
          ? data.muhasabaDate.value
          : this.muhasabaDate,
      progress: data.progress.present ? data.progress.value : this.progress,
      note: data.note.present ? data.note.value : this.note,
      optionItemId: data.optionItemId.present
          ? data.optionItemId.value
          : this.optionItemId,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompletionRow(')
          ..write('id: $id, ')
          ..write('amalId: $amalId, ')
          ..write('muhasabaDate: $muhasabaDate, ')
          ..write('progress: $progress, ')
          ..write('note: $note, ')
          ..write('optionItemId: $optionItemId, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    amalId,
    muhasabaDate,
    progress,
    note,
    optionItemId,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompletionRow &&
          other.id == this.id &&
          other.amalId == this.amalId &&
          other.muhasabaDate == this.muhasabaDate &&
          other.progress == this.progress &&
          other.note == this.note &&
          other.optionItemId == this.optionItemId &&
          other.completedAt == this.completedAt);
}

class CompletionsCompanion extends UpdateCompanion<CompletionRow> {
  final Value<int> id;
  final Value<int> amalId;
  final Value<DateTime> muhasabaDate;
  final Value<int> progress;
  final Value<String?> note;
  final Value<int?> optionItemId;
  final Value<DateTime?> completedAt;
  const CompletionsCompanion({
    this.id = const Value.absent(),
    this.amalId = const Value.absent(),
    this.muhasabaDate = const Value.absent(),
    this.progress = const Value.absent(),
    this.note = const Value.absent(),
    this.optionItemId = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  CompletionsCompanion.insert({
    this.id = const Value.absent(),
    required int amalId,
    required DateTime muhasabaDate,
    this.progress = const Value.absent(),
    this.note = const Value.absent(),
    this.optionItemId = const Value.absent(),
    this.completedAt = const Value.absent(),
  }) : amalId = Value(amalId),
       muhasabaDate = Value(muhasabaDate);
  static Insertable<CompletionRow> custom({
    Expression<int>? id,
    Expression<int>? amalId,
    Expression<DateTime>? muhasabaDate,
    Expression<int>? progress,
    Expression<String>? note,
    Expression<int>? optionItemId,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amalId != null) 'amal_id': amalId,
      if (muhasabaDate != null) 'muhasaba_date': muhasabaDate,
      if (progress != null) 'progress': progress,
      if (note != null) 'note': note,
      if (optionItemId != null) 'option_item_id': optionItemId,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  CompletionsCompanion copyWith({
    Value<int>? id,
    Value<int>? amalId,
    Value<DateTime>? muhasabaDate,
    Value<int>? progress,
    Value<String?>? note,
    Value<int?>? optionItemId,
    Value<DateTime?>? completedAt,
  }) {
    return CompletionsCompanion(
      id: id ?? this.id,
      amalId: amalId ?? this.amalId,
      muhasabaDate: muhasabaDate ?? this.muhasabaDate,
      progress: progress ?? this.progress,
      note: note ?? this.note,
      optionItemId: optionItemId ?? this.optionItemId,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (amalId.present) {
      map['amal_id'] = Variable<int>(amalId.value);
    }
    if (muhasabaDate.present) {
      map['muhasaba_date'] = Variable<DateTime>(muhasabaDate.value);
    }
    if (progress.present) {
      map['progress'] = Variable<int>(progress.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (optionItemId.present) {
      map['option_item_id'] = Variable<int>(optionItemId.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompletionsCompanion(')
          ..write('id: $id, ')
          ..write('amalId: $amalId, ')
          ..write('muhasabaDate: $muhasabaDate, ')
          ..write('progress: $progress, ')
          ..write('note: $note, ')
          ..write('optionItemId: $optionItemId, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $HiddenDaysTable extends HiddenDays
    with TableInfo<$HiddenDaysTable, HiddenDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HiddenDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _amalIdMeta = const VerificationMeta('amalId');
  @override
  late final GeneratedColumn<int> amalId = GeneratedColumn<int>(
    'amal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES amals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _muhasabaDateMeta = const VerificationMeta(
    'muhasabaDate',
  );
  @override
  late final GeneratedColumn<DateTime> muhasabaDate = GeneratedColumn<DateTime>(
    'muhasaba_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [amalId, muhasabaDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hidden_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<HiddenDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('amal_id')) {
      context.handle(
        _amalIdMeta,
        amalId.isAcceptableOrUnknown(data['amal_id']!, _amalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_amalIdMeta);
    }
    if (data.containsKey('muhasaba_date')) {
      context.handle(
        _muhasabaDateMeta,
        muhasabaDate.isAcceptableOrUnknown(
          data['muhasaba_date']!,
          _muhasabaDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_muhasabaDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {amalId, muhasabaDate};
  @override
  HiddenDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HiddenDayRow(
      amalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amal_id'],
      )!,
      muhasabaDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}muhasaba_date'],
      )!,
    );
  }

  @override
  $HiddenDaysTable createAlias(String alias) {
    return $HiddenDaysTable(attachedDatabase, alias);
  }
}

class HiddenDayRow extends DataClass implements Insertable<HiddenDayRow> {
  final int amalId;
  final DateTime muhasabaDate;
  const HiddenDayRow({required this.amalId, required this.muhasabaDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['amal_id'] = Variable<int>(amalId);
    map['muhasaba_date'] = Variable<DateTime>(muhasabaDate);
    return map;
  }

  HiddenDaysCompanion toCompanion(bool nullToAbsent) {
    return HiddenDaysCompanion(
      amalId: Value(amalId),
      muhasabaDate: Value(muhasabaDate),
    );
  }

  factory HiddenDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HiddenDayRow(
      amalId: serializer.fromJson<int>(json['amalId']),
      muhasabaDate: serializer.fromJson<DateTime>(json['muhasabaDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'amalId': serializer.toJson<int>(amalId),
      'muhasabaDate': serializer.toJson<DateTime>(muhasabaDate),
    };
  }

  HiddenDayRow copyWith({int? amalId, DateTime? muhasabaDate}) => HiddenDayRow(
    amalId: amalId ?? this.amalId,
    muhasabaDate: muhasabaDate ?? this.muhasabaDate,
  );
  HiddenDayRow copyWithCompanion(HiddenDaysCompanion data) {
    return HiddenDayRow(
      amalId: data.amalId.present ? data.amalId.value : this.amalId,
      muhasabaDate: data.muhasabaDate.present
          ? data.muhasabaDate.value
          : this.muhasabaDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HiddenDayRow(')
          ..write('amalId: $amalId, ')
          ..write('muhasabaDate: $muhasabaDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(amalId, muhasabaDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HiddenDayRow &&
          other.amalId == this.amalId &&
          other.muhasabaDate == this.muhasabaDate);
}

class HiddenDaysCompanion extends UpdateCompanion<HiddenDayRow> {
  final Value<int> amalId;
  final Value<DateTime> muhasabaDate;
  final Value<int> rowid;
  const HiddenDaysCompanion({
    this.amalId = const Value.absent(),
    this.muhasabaDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HiddenDaysCompanion.insert({
    required int amalId,
    required DateTime muhasabaDate,
    this.rowid = const Value.absent(),
  }) : amalId = Value(amalId),
       muhasabaDate = Value(muhasabaDate);
  static Insertable<HiddenDayRow> custom({
    Expression<int>? amalId,
    Expression<DateTime>? muhasabaDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (amalId != null) 'amal_id': amalId,
      if (muhasabaDate != null) 'muhasaba_date': muhasabaDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HiddenDaysCompanion copyWith({
    Value<int>? amalId,
    Value<DateTime>? muhasabaDate,
    Value<int>? rowid,
  }) {
    return HiddenDaysCompanion(
      amalId: amalId ?? this.amalId,
      muhasabaDate: muhasabaDate ?? this.muhasabaDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (amalId.present) {
      map['amal_id'] = Variable<int>(amalId.value);
    }
    if (muhasabaDate.present) {
      map['muhasaba_date'] = Variable<DateTime>(muhasabaDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HiddenDaysCompanion(')
          ..write('amalId: $amalId, ')
          ..write('muhasabaDate: $muhasabaDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsKvTable extends SettingsKv
    with TableInfo<$SettingsKvTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsKvTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_kv';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsKvTable createAlias(String alias) {
    return $SettingsKvTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsKvCompanion toCompanion(bool nullToAbsent) {
    return SettingsKvCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingsKvCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsKvCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsKvCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsKvCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsKvCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsKvCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsKvCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [name, sortOrder, icon];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final String name;
  final int sortOrder;
  final String? icon;
  const CategoryRow({required this.name, required this.sortOrder, this.icon});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      name: Value(name),
      sortOrder: Value(sortOrder),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
    );
  }

  factory CategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      icon: serializer.fromJson<String?>(json['icon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'icon': serializer.toJson<String?>(icon),
    };
  }

  CategoryRow copyWith({
    String? name,
    int? sortOrder,
    Value<String?> icon = const Value.absent(),
  }) => CategoryRow(
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
    icon: icon.present ? icon.value : this.icon,
  );
  CategoryRow copyWithCompanion(CategoriesCompanion data) {
    return CategoryRow(
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      icon: data.icon.present ? data.icon.value : this.icon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('icon: $icon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, sortOrder, icon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.icon == this.icon);
}

class CategoriesCompanion extends UpdateCompanion<CategoryRow> {
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<String?> icon;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String name,
    this.sortOrder = const Value.absent(),
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CategoryRow> custom({
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<String>? icon,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (icon != null) 'icon': icon,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? name,
    Value<int>? sortOrder,
    Value<String?>? icon,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      icon: icon ?? this.icon,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('icon: $icon, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChallengesTable extends Challenges
    with TableInfo<$ChallengesTable, ChallengeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChallengesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('🚩'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ChallengeMode, int> mode =
      GeneratedColumn<int>(
        'mode',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<ChallengeMode>($ChallengesTable.$convertermode);
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<int> target = GeneratedColumn<int>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepSizeMeta = const VerificationMeta(
    'stepSize',
  );
  @override
  late final GeneratedColumn<int> stepSize = GeneratedColumn<int>(
    'step_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _endExclusiveMeta = const VerificationMeta(
    'endExclusive',
  );
  @override
  late final GeneratedColumn<DateTime> endExclusive = GeneratedColumn<DateTime>(
    'end_exclusive',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ChallengeStatus, int> status =
      GeneratedColumn<int>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<ChallengeStatus>($ChallengesTable.$converterstatus);
  static const VerificationMeta _expiryHandledMeta = const VerificationMeta(
    'expiryHandled',
  );
  @override
  late final GeneratedColumn<bool> expiryHandled = GeneratedColumn<bool>(
    'expiry_handled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("expiry_handled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completionSeenMeta = const VerificationMeta(
    'completionSeen',
  );
  @override
  late final GeneratedColumn<bool> completionSeen = GeneratedColumn<bool>(
    'completion_seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completion_seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    icon,
    mode,
    target,
    stepSize,
    unit,
    category,
    reminderTime,
    startDate,
    endExclusive,
    status,
    expiryHandled,
    createdAt,
    completedAt,
    sortOrder,
    completionSeen,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'challenges';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChallengeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('step_size')) {
      context.handle(
        _stepSizeMeta,
        stepSize.isAcceptableOrUnknown(data['step_size']!, _stepSizeMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_exclusive')) {
      context.handle(
        _endExclusiveMeta,
        endExclusive.isAcceptableOrUnknown(
          data['end_exclusive']!,
          _endExclusiveMeta,
        ),
      );
    }
    if (data.containsKey('expiry_handled')) {
      context.handle(
        _expiryHandledMeta,
        expiryHandled.isAcceptableOrUnknown(
          data['expiry_handled']!,
          _expiryHandledMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('completion_seen')) {
      context.handle(
        _completionSeenMeta,
        completionSeen.isAcceptableOrUnknown(
          data['completion_seen']!,
          _completionSeenMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChallengeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChallengeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      mode: $ChallengesTable.$convertermode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}mode'],
        )!,
      ),
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target'],
      )!,
      stepSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_size'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endExclusive: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_exclusive'],
      ),
      status: $ChallengesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status'],
        )!,
      ),
      expiryHandled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}expiry_handled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      completionSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completion_seen'],
      )!,
    );
  }

  @override
  $ChallengesTable createAlias(String alias) {
    return $ChallengesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ChallengeMode, int, int> $convertermode =
      const EnumIndexConverter<ChallengeMode>(ChallengeMode.values);
  static JsonTypeConverter2<ChallengeStatus, int, int> $converterstatus =
      const EnumIndexConverter<ChallengeStatus>(ChallengeStatus.values);
}

class ChallengeRow extends DataClass implements Insertable<ChallengeRow> {
  final int id;
  final String title;
  final String icon;
  final ChallengeMode mode;
  final int target;
  final int stepSize;
  final String? unit;
  final String? category;
  final String? reminderTime;
  final DateTime startDate;
  final DateTime? endExclusive;
  final ChallengeStatus status;
  final bool expiryHandled;
  final DateTime createdAt;
  final DateTime? completedAt;
  final int sortOrder;

  /// Whether the user has been shown that this challenge finished.
  final bool completionSeen;
  const ChallengeRow({
    required this.id,
    required this.title,
    required this.icon,
    required this.mode,
    required this.target,
    required this.stepSize,
    this.unit,
    this.category,
    this.reminderTime,
    required this.startDate,
    this.endExclusive,
    required this.status,
    required this.expiryHandled,
    required this.createdAt,
    this.completedAt,
    required this.sortOrder,
    required this.completionSeen,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['icon'] = Variable<String>(icon);
    {
      map['mode'] = Variable<int>($ChallengesTable.$convertermode.toSql(mode));
    }
    map['target'] = Variable<int>(target);
    map['step_size'] = Variable<int>(stepSize);
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || reminderTime != null) {
      map['reminder_time'] = Variable<String>(reminderTime);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endExclusive != null) {
      map['end_exclusive'] = Variable<DateTime>(endExclusive);
    }
    {
      map['status'] = Variable<int>(
        $ChallengesTable.$converterstatus.toSql(status),
      );
    }
    map['expiry_handled'] = Variable<bool>(expiryHandled);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['completion_seen'] = Variable<bool>(completionSeen);
    return map;
  }

  ChallengesCompanion toCompanion(bool nullToAbsent) {
    return ChallengesCompanion(
      id: Value(id),
      title: Value(title),
      icon: Value(icon),
      mode: Value(mode),
      target: Value(target),
      stepSize: Value(stepSize),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      reminderTime: reminderTime == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderTime),
      startDate: Value(startDate),
      endExclusive: endExclusive == null && nullToAbsent
          ? const Value.absent()
          : Value(endExclusive),
      status: Value(status),
      expiryHandled: Value(expiryHandled),
      createdAt: Value(createdAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      sortOrder: Value(sortOrder),
      completionSeen: Value(completionSeen),
    );
  }

  factory ChallengeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChallengeRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      icon: serializer.fromJson<String>(json['icon']),
      mode: $ChallengesTable.$convertermode.fromJson(
        serializer.fromJson<int>(json['mode']),
      ),
      target: serializer.fromJson<int>(json['target']),
      stepSize: serializer.fromJson<int>(json['stepSize']),
      unit: serializer.fromJson<String?>(json['unit']),
      category: serializer.fromJson<String?>(json['category']),
      reminderTime: serializer.fromJson<String?>(json['reminderTime']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endExclusive: serializer.fromJson<DateTime?>(json['endExclusive']),
      status: $ChallengesTable.$converterstatus.fromJson(
        serializer.fromJson<int>(json['status']),
      ),
      expiryHandled: serializer.fromJson<bool>(json['expiryHandled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      completionSeen: serializer.fromJson<bool>(json['completionSeen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'icon': serializer.toJson<String>(icon),
      'mode': serializer.toJson<int>(
        $ChallengesTable.$convertermode.toJson(mode),
      ),
      'target': serializer.toJson<int>(target),
      'stepSize': serializer.toJson<int>(stepSize),
      'unit': serializer.toJson<String?>(unit),
      'category': serializer.toJson<String?>(category),
      'reminderTime': serializer.toJson<String?>(reminderTime),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endExclusive': serializer.toJson<DateTime?>(endExclusive),
      'status': serializer.toJson<int>(
        $ChallengesTable.$converterstatus.toJson(status),
      ),
      'expiryHandled': serializer.toJson<bool>(expiryHandled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'completionSeen': serializer.toJson<bool>(completionSeen),
    };
  }

  ChallengeRow copyWith({
    int? id,
    String? title,
    String? icon,
    ChallengeMode? mode,
    int? target,
    int? stepSize,
    Value<String?> unit = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> reminderTime = const Value.absent(),
    DateTime? startDate,
    Value<DateTime?> endExclusive = const Value.absent(),
    ChallengeStatus? status,
    bool? expiryHandled,
    DateTime? createdAt,
    Value<DateTime?> completedAt = const Value.absent(),
    int? sortOrder,
    bool? completionSeen,
  }) => ChallengeRow(
    id: id ?? this.id,
    title: title ?? this.title,
    icon: icon ?? this.icon,
    mode: mode ?? this.mode,
    target: target ?? this.target,
    stepSize: stepSize ?? this.stepSize,
    unit: unit.present ? unit.value : this.unit,
    category: category.present ? category.value : this.category,
    reminderTime: reminderTime.present ? reminderTime.value : this.reminderTime,
    startDate: startDate ?? this.startDate,
    endExclusive: endExclusive.present ? endExclusive.value : this.endExclusive,
    status: status ?? this.status,
    expiryHandled: expiryHandled ?? this.expiryHandled,
    createdAt: createdAt ?? this.createdAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    sortOrder: sortOrder ?? this.sortOrder,
    completionSeen: completionSeen ?? this.completionSeen,
  );
  ChallengeRow copyWithCompanion(ChallengesCompanion data) {
    return ChallengeRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      icon: data.icon.present ? data.icon.value : this.icon,
      mode: data.mode.present ? data.mode.value : this.mode,
      target: data.target.present ? data.target.value : this.target,
      stepSize: data.stepSize.present ? data.stepSize.value : this.stepSize,
      unit: data.unit.present ? data.unit.value : this.unit,
      category: data.category.present ? data.category.value : this.category,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endExclusive: data.endExclusive.present
          ? data.endExclusive.value
          : this.endExclusive,
      status: data.status.present ? data.status.value : this.status,
      expiryHandled: data.expiryHandled.present
          ? data.expiryHandled.value
          : this.expiryHandled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      completionSeen: data.completionSeen.present
          ? data.completionSeen.value
          : this.completionSeen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('icon: $icon, ')
          ..write('mode: $mode, ')
          ..write('target: $target, ')
          ..write('stepSize: $stepSize, ')
          ..write('unit: $unit, ')
          ..write('category: $category, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('startDate: $startDate, ')
          ..write('endExclusive: $endExclusive, ')
          ..write('status: $status, ')
          ..write('expiryHandled: $expiryHandled, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('completionSeen: $completionSeen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    icon,
    mode,
    target,
    stepSize,
    unit,
    category,
    reminderTime,
    startDate,
    endExclusive,
    status,
    expiryHandled,
    createdAt,
    completedAt,
    sortOrder,
    completionSeen,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChallengeRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.icon == this.icon &&
          other.mode == this.mode &&
          other.target == this.target &&
          other.stepSize == this.stepSize &&
          other.unit == this.unit &&
          other.category == this.category &&
          other.reminderTime == this.reminderTime &&
          other.startDate == this.startDate &&
          other.endExclusive == this.endExclusive &&
          other.status == this.status &&
          other.expiryHandled == this.expiryHandled &&
          other.createdAt == this.createdAt &&
          other.completedAt == this.completedAt &&
          other.sortOrder == this.sortOrder &&
          other.completionSeen == this.completionSeen);
}

class ChallengesCompanion extends UpdateCompanion<ChallengeRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> icon;
  final Value<ChallengeMode> mode;
  final Value<int> target;
  final Value<int> stepSize;
  final Value<String?> unit;
  final Value<String?> category;
  final Value<String?> reminderTime;
  final Value<DateTime> startDate;
  final Value<DateTime?> endExclusive;
  final Value<ChallengeStatus> status;
  final Value<bool> expiryHandled;
  final Value<DateTime> createdAt;
  final Value<DateTime?> completedAt;
  final Value<int> sortOrder;
  final Value<bool> completionSeen;
  const ChallengesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.icon = const Value.absent(),
    this.mode = const Value.absent(),
    this.target = const Value.absent(),
    this.stepSize = const Value.absent(),
    this.unit = const Value.absent(),
    this.category = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endExclusive = const Value.absent(),
    this.status = const Value.absent(),
    this.expiryHandled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.completionSeen = const Value.absent(),
  });
  ChallengesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.icon = const Value.absent(),
    required ChallengeMode mode,
    required int target,
    this.stepSize = const Value.absent(),
    this.unit = const Value.absent(),
    this.category = const Value.absent(),
    this.reminderTime = const Value.absent(),
    required DateTime startDate,
    this.endExclusive = const Value.absent(),
    required ChallengeStatus status,
    this.expiryHandled = const Value.absent(),
    required DateTime createdAt,
    this.completedAt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.completionSeen = const Value.absent(),
  }) : title = Value(title),
       mode = Value(mode),
       target = Value(target),
       startDate = Value(startDate),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<ChallengeRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? icon,
    Expression<int>? mode,
    Expression<int>? target,
    Expression<int>? stepSize,
    Expression<String>? unit,
    Expression<String>? category,
    Expression<String>? reminderTime,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endExclusive,
    Expression<int>? status,
    Expression<bool>? expiryHandled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? completedAt,
    Expression<int>? sortOrder,
    Expression<bool>? completionSeen,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (icon != null) 'icon': icon,
      if (mode != null) 'mode': mode,
      if (target != null) 'target': target,
      if (stepSize != null) 'step_size': stepSize,
      if (unit != null) 'unit': unit,
      if (category != null) 'category': category,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (startDate != null) 'start_date': startDate,
      if (endExclusive != null) 'end_exclusive': endExclusive,
      if (status != null) 'status': status,
      if (expiryHandled != null) 'expiry_handled': expiryHandled,
      if (createdAt != null) 'created_at': createdAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (completionSeen != null) 'completion_seen': completionSeen,
    });
  }

  ChallengesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? icon,
    Value<ChallengeMode>? mode,
    Value<int>? target,
    Value<int>? stepSize,
    Value<String?>? unit,
    Value<String?>? category,
    Value<String?>? reminderTime,
    Value<DateTime>? startDate,
    Value<DateTime?>? endExclusive,
    Value<ChallengeStatus>? status,
    Value<bool>? expiryHandled,
    Value<DateTime>? createdAt,
    Value<DateTime?>? completedAt,
    Value<int>? sortOrder,
    Value<bool>? completionSeen,
  }) {
    return ChallengesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      mode: mode ?? this.mode,
      target: target ?? this.target,
      stepSize: stepSize ?? this.stepSize,
      unit: unit ?? this.unit,
      category: category ?? this.category,
      reminderTime: reminderTime ?? this.reminderTime,
      startDate: startDate ?? this.startDate,
      endExclusive: endExclusive ?? this.endExclusive,
      status: status ?? this.status,
      expiryHandled: expiryHandled ?? this.expiryHandled,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      sortOrder: sortOrder ?? this.sortOrder,
      completionSeen: completionSeen ?? this.completionSeen,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (mode.present) {
      map['mode'] = Variable<int>(
        $ChallengesTable.$convertermode.toSql(mode.value),
      );
    }
    if (target.present) {
      map['target'] = Variable<int>(target.value);
    }
    if (stepSize.present) {
      map['step_size'] = Variable<int>(stepSize.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endExclusive.present) {
      map['end_exclusive'] = Variable<DateTime>(endExclusive.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(
        $ChallengesTable.$converterstatus.toSql(status.value),
      );
    }
    if (expiryHandled.present) {
      map['expiry_handled'] = Variable<bool>(expiryHandled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (completionSeen.present) {
      map['completion_seen'] = Variable<bool>(completionSeen.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChallengesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('icon: $icon, ')
          ..write('mode: $mode, ')
          ..write('target: $target, ')
          ..write('stepSize: $stepSize, ')
          ..write('unit: $unit, ')
          ..write('category: $category, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('startDate: $startDate, ')
          ..write('endExclusive: $endExclusive, ')
          ..write('status: $status, ')
          ..write('expiryHandled: $expiryHandled, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('completionSeen: $completionSeen')
          ..write(')'))
        .toString();
  }
}

class $ChallengeEntriesTable extends ChallengeEntries
    with TableInfo<$ChallengeEntriesTable, ChallengeEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChallengeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  @override
  late final GeneratedColumn<int> challengeId = GeneratedColumn<int>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES challenges (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _muhasabaDateMeta = const VerificationMeta(
    'muhasabaDate',
  );
  @override
  late final GeneratedColumn<DateTime> muhasabaDate = GeneratedColumn<DateTime>(
    'muhasaba_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [challengeId, muhasabaDate, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'challenge_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChallengeEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    if (data.containsKey('muhasaba_date')) {
      context.handle(
        _muhasabaDateMeta,
        muhasabaDate.isAcceptableOrUnknown(
          data['muhasaba_date']!,
          _muhasabaDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_muhasabaDateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {challengeId, muhasabaDate};
  @override
  ChallengeEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChallengeEntryRow(
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}challenge_id'],
      )!,
      muhasabaDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}muhasaba_date'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
    );
  }

  @override
  $ChallengeEntriesTable createAlias(String alias) {
    return $ChallengeEntriesTable(attachedDatabase, alias);
  }
}

class ChallengeEntryRow extends DataClass
    implements Insertable<ChallengeEntryRow> {
  final int challengeId;
  final DateTime muhasabaDate;
  final int amount;
  const ChallengeEntryRow({
    required this.challengeId,
    required this.muhasabaDate,
    required this.amount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['challenge_id'] = Variable<int>(challengeId);
    map['muhasaba_date'] = Variable<DateTime>(muhasabaDate);
    map['amount'] = Variable<int>(amount);
    return map;
  }

  ChallengeEntriesCompanion toCompanion(bool nullToAbsent) {
    return ChallengeEntriesCompanion(
      challengeId: Value(challengeId),
      muhasabaDate: Value(muhasabaDate),
      amount: Value(amount),
    );
  }

  factory ChallengeEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChallengeEntryRow(
      challengeId: serializer.fromJson<int>(json['challengeId']),
      muhasabaDate: serializer.fromJson<DateTime>(json['muhasabaDate']),
      amount: serializer.fromJson<int>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'challengeId': serializer.toJson<int>(challengeId),
      'muhasabaDate': serializer.toJson<DateTime>(muhasabaDate),
      'amount': serializer.toJson<int>(amount),
    };
  }

  ChallengeEntryRow copyWith({
    int? challengeId,
    DateTime? muhasabaDate,
    int? amount,
  }) => ChallengeEntryRow(
    challengeId: challengeId ?? this.challengeId,
    muhasabaDate: muhasabaDate ?? this.muhasabaDate,
    amount: amount ?? this.amount,
  );
  ChallengeEntryRow copyWithCompanion(ChallengeEntriesCompanion data) {
    return ChallengeEntryRow(
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
      muhasabaDate: data.muhasabaDate.present
          ? data.muhasabaDate.value
          : this.muhasabaDate,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeEntryRow(')
          ..write('challengeId: $challengeId, ')
          ..write('muhasabaDate: $muhasabaDate, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(challengeId, muhasabaDate, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChallengeEntryRow &&
          other.challengeId == this.challengeId &&
          other.muhasabaDate == this.muhasabaDate &&
          other.amount == this.amount);
}

class ChallengeEntriesCompanion extends UpdateCompanion<ChallengeEntryRow> {
  final Value<int> challengeId;
  final Value<DateTime> muhasabaDate;
  final Value<int> amount;
  final Value<int> rowid;
  const ChallengeEntriesCompanion({
    this.challengeId = const Value.absent(),
    this.muhasabaDate = const Value.absent(),
    this.amount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChallengeEntriesCompanion.insert({
    required int challengeId,
    required DateTime muhasabaDate,
    this.amount = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : challengeId = Value(challengeId),
       muhasabaDate = Value(muhasabaDate);
  static Insertable<ChallengeEntryRow> custom({
    Expression<int>? challengeId,
    Expression<DateTime>? muhasabaDate,
    Expression<int>? amount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (challengeId != null) 'challenge_id': challengeId,
      if (muhasabaDate != null) 'muhasaba_date': muhasabaDate,
      if (amount != null) 'amount': amount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChallengeEntriesCompanion copyWith({
    Value<int>? challengeId,
    Value<DateTime>? muhasabaDate,
    Value<int>? amount,
    Value<int>? rowid,
  }) {
    return ChallengeEntriesCompanion(
      challengeId: challengeId ?? this.challengeId,
      muhasabaDate: muhasabaDate ?? this.muhasabaDate,
      amount: amount ?? this.amount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (challengeId.present) {
      map['challenge_id'] = Variable<int>(challengeId.value);
    }
    if (muhasabaDate.present) {
      map['muhasaba_date'] = Variable<DateTime>(muhasabaDate.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeEntriesCompanion(')
          ..write('challengeId: $challengeId, ')
          ..write('muhasabaDate: $muhasabaDate, ')
          ..write('amount: $amount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExcuseReasonsTable extends ExcuseReasons
    with TableInfo<$ExcuseReasonsTable, ExcuseReasonRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExcuseReasonsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _builtinKeyMeta = const VerificationMeta(
    'builtinKey',
  );
  @override
  late final GeneratedColumn<String> builtinKey = GeneratedColumn<String>(
    'builtin_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hiddenMeta = const VerificationMeta('hidden');
  @override
  late final GeneratedColumn<bool> hidden = GeneratedColumn<bool>(
    'hidden',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hidden" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    builtinKey,
    name,
    icon,
    hidden,
    sortOrder,
    createdAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'excuse_reasons';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExcuseReasonRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('builtin_key')) {
      context.handle(
        _builtinKeyMeta,
        builtinKey.isAcceptableOrUnknown(data['builtin_key']!, _builtinKeyMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('hidden')) {
      context.handle(
        _hiddenMeta,
        hidden.isAcceptableOrUnknown(data['hidden']!, _hiddenMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExcuseReasonRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExcuseReasonRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      builtinKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}builtin_key'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      hidden: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hidden'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ExcuseReasonsTable createAlias(String alias) {
    return $ExcuseReasonsTable(attachedDatabase, alias);
  }
}

class ExcuseReasonRow extends DataClass implements Insertable<ExcuseReasonRow> {
  final int id;

  /// `BuiltinReason.key`; null for a custom reason.
  final String? builtinKey;
  final String? name;
  final String icon;

  /// Left out of the Start sheet only.
  final bool hidden;
  final int sortOrder;
  final DateTime createdAt;

  /// A deleted reason keeps its row, lists and stretches so past stretches
  /// still show its name and still count.
  final DateTime? deletedAt;
  const ExcuseReasonRow({
    required this.id,
    this.builtinKey,
    this.name,
    required this.icon,
    required this.hidden,
    required this.sortOrder,
    required this.createdAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || builtinKey != null) {
      map['builtin_key'] = Variable<String>(builtinKey);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['icon'] = Variable<String>(icon);
    map['hidden'] = Variable<bool>(hidden);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ExcuseReasonsCompanion toCompanion(bool nullToAbsent) {
    return ExcuseReasonsCompanion(
      id: Value(id),
      builtinKey: builtinKey == null && nullToAbsent
          ? const Value.absent()
          : Value(builtinKey),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      icon: Value(icon),
      hidden: Value(hidden),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ExcuseReasonRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExcuseReasonRow(
      id: serializer.fromJson<int>(json['id']),
      builtinKey: serializer.fromJson<String?>(json['builtinKey']),
      name: serializer.fromJson<String?>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      hidden: serializer.fromJson<bool>(json['hidden']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'builtinKey': serializer.toJson<String?>(builtinKey),
      'name': serializer.toJson<String?>(name),
      'icon': serializer.toJson<String>(icon),
      'hidden': serializer.toJson<bool>(hidden),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ExcuseReasonRow copyWith({
    int? id,
    Value<String?> builtinKey = const Value.absent(),
    Value<String?> name = const Value.absent(),
    String? icon,
    bool? hidden,
    int? sortOrder,
    DateTime? createdAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ExcuseReasonRow(
    id: id ?? this.id,
    builtinKey: builtinKey.present ? builtinKey.value : this.builtinKey,
    name: name.present ? name.value : this.name,
    icon: icon ?? this.icon,
    hidden: hidden ?? this.hidden,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ExcuseReasonRow copyWithCompanion(ExcuseReasonsCompanion data) {
    return ExcuseReasonRow(
      id: data.id.present ? data.id.value : this.id,
      builtinKey: data.builtinKey.present
          ? data.builtinKey.value
          : this.builtinKey,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      hidden: data.hidden.present ? data.hidden.value : this.hidden,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExcuseReasonRow(')
          ..write('id: $id, ')
          ..write('builtinKey: $builtinKey, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('hidden: $hidden, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    builtinKey,
    name,
    icon,
    hidden,
    sortOrder,
    createdAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExcuseReasonRow &&
          other.id == this.id &&
          other.builtinKey == this.builtinKey &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.hidden == this.hidden &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.deletedAt == this.deletedAt);
}

class ExcuseReasonsCompanion extends UpdateCompanion<ExcuseReasonRow> {
  final Value<int> id;
  final Value<String?> builtinKey;
  final Value<String?> name;
  final Value<String> icon;
  final Value<bool> hidden;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deletedAt;
  const ExcuseReasonsCompanion({
    this.id = const Value.absent(),
    this.builtinKey = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.hidden = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
  });
  ExcuseReasonsCompanion.insert({
    this.id = const Value.absent(),
    this.builtinKey = const Value.absent(),
    this.name = const Value.absent(),
    required String icon,
    this.hidden = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.deletedAt = const Value.absent(),
  }) : icon = Value(icon),
       createdAt = Value(createdAt);
  static Insertable<ExcuseReasonRow> custom({
    Expression<int>? id,
    Expression<String>? builtinKey,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<bool>? hidden,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deletedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (builtinKey != null) 'builtin_key': builtinKey,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (hidden != null) 'hidden': hidden,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
    });
  }

  ExcuseReasonsCompanion copyWith({
    Value<int>? id,
    Value<String?>? builtinKey,
    Value<String?>? name,
    Value<String>? icon,
    Value<bool>? hidden,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime?>? deletedAt,
  }) {
    return ExcuseReasonsCompanion(
      id: id ?? this.id,
      builtinKey: builtinKey ?? this.builtinKey,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      hidden: hidden ?? this.hidden,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (builtinKey.present) {
      map['builtin_key'] = Variable<String>(builtinKey.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (hidden.present) {
      map['hidden'] = Variable<bool>(hidden.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExcuseReasonsCompanion(')
          ..write('id: $id, ')
          ..write('builtinKey: $builtinKey, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('hidden: $hidden, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }
}

class $ExcuseAmalPausesTable extends ExcuseAmalPauses
    with TableInfo<$ExcuseAmalPausesTable, ExcuseAmalPauseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExcuseAmalPausesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _reasonIdMeta = const VerificationMeta(
    'reasonId',
  );
  @override
  late final GeneratedColumn<int> reasonId = GeneratedColumn<int>(
    'reason_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES excuse_reasons (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amalIdMeta = const VerificationMeta('amalId');
  @override
  late final GeneratedColumn<int> amalId = GeneratedColumn<int>(
    'amal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES amals (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [reasonId, amalId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'excuse_amal_pauses';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExcuseAmalPauseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('reason_id')) {
      context.handle(
        _reasonIdMeta,
        reasonId.isAcceptableOrUnknown(data['reason_id']!, _reasonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonIdMeta);
    }
    if (data.containsKey('amal_id')) {
      context.handle(
        _amalIdMeta,
        amalId.isAcceptableOrUnknown(data['amal_id']!, _amalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_amalIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {reasonId, amalId};
  @override
  ExcuseAmalPauseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExcuseAmalPauseRow(
      reasonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reason_id'],
      )!,
      amalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amal_id'],
      )!,
    );
  }

  @override
  $ExcuseAmalPausesTable createAlias(String alias) {
    return $ExcuseAmalPausesTable(attachedDatabase, alias);
  }
}

class ExcuseAmalPauseRow extends DataClass
    implements Insertable<ExcuseAmalPauseRow> {
  final int reasonId;
  final int amalId;
  const ExcuseAmalPauseRow({required this.reasonId, required this.amalId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['reason_id'] = Variable<int>(reasonId);
    map['amal_id'] = Variable<int>(amalId);
    return map;
  }

  ExcuseAmalPausesCompanion toCompanion(bool nullToAbsent) {
    return ExcuseAmalPausesCompanion(
      reasonId: Value(reasonId),
      amalId: Value(amalId),
    );
  }

  factory ExcuseAmalPauseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExcuseAmalPauseRow(
      reasonId: serializer.fromJson<int>(json['reasonId']),
      amalId: serializer.fromJson<int>(json['amalId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'reasonId': serializer.toJson<int>(reasonId),
      'amalId': serializer.toJson<int>(amalId),
    };
  }

  ExcuseAmalPauseRow copyWith({int? reasonId, int? amalId}) =>
      ExcuseAmalPauseRow(
        reasonId: reasonId ?? this.reasonId,
        amalId: amalId ?? this.amalId,
      );
  ExcuseAmalPauseRow copyWithCompanion(ExcuseAmalPausesCompanion data) {
    return ExcuseAmalPauseRow(
      reasonId: data.reasonId.present ? data.reasonId.value : this.reasonId,
      amalId: data.amalId.present ? data.amalId.value : this.amalId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExcuseAmalPauseRow(')
          ..write('reasonId: $reasonId, ')
          ..write('amalId: $amalId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(reasonId, amalId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExcuseAmalPauseRow &&
          other.reasonId == this.reasonId &&
          other.amalId == this.amalId);
}

class ExcuseAmalPausesCompanion extends UpdateCompanion<ExcuseAmalPauseRow> {
  final Value<int> reasonId;
  final Value<int> amalId;
  final Value<int> rowid;
  const ExcuseAmalPausesCompanion({
    this.reasonId = const Value.absent(),
    this.amalId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExcuseAmalPausesCompanion.insert({
    required int reasonId,
    required int amalId,
    this.rowid = const Value.absent(),
  }) : reasonId = Value(reasonId),
       amalId = Value(amalId);
  static Insertable<ExcuseAmalPauseRow> custom({
    Expression<int>? reasonId,
    Expression<int>? amalId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (reasonId != null) 'reason_id': reasonId,
      if (amalId != null) 'amal_id': amalId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExcuseAmalPausesCompanion copyWith({
    Value<int>? reasonId,
    Value<int>? amalId,
    Value<int>? rowid,
  }) {
    return ExcuseAmalPausesCompanion(
      reasonId: reasonId ?? this.reasonId,
      amalId: amalId ?? this.amalId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (reasonId.present) {
      map['reason_id'] = Variable<int>(reasonId.value);
    }
    if (amalId.present) {
      map['amal_id'] = Variable<int>(amalId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExcuseAmalPausesCompanion(')
          ..write('reasonId: $reasonId, ')
          ..write('amalId: $amalId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExcuseChallengePausesTable extends ExcuseChallengePauses
    with TableInfo<$ExcuseChallengePausesTable, ExcuseChallengePauseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExcuseChallengePausesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _reasonIdMeta = const VerificationMeta(
    'reasonId',
  );
  @override
  late final GeneratedColumn<int> reasonId = GeneratedColumn<int>(
    'reason_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES excuse_reasons (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  @override
  late final GeneratedColumn<int> challengeId = GeneratedColumn<int>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES challenges (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [reasonId, challengeId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'excuse_challenge_pauses';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExcuseChallengePauseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('reason_id')) {
      context.handle(
        _reasonIdMeta,
        reasonId.isAcceptableOrUnknown(data['reason_id']!, _reasonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonIdMeta);
    }
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {reasonId, challengeId};
  @override
  ExcuseChallengePauseRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExcuseChallengePauseRow(
      reasonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reason_id'],
      )!,
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}challenge_id'],
      )!,
    );
  }

  @override
  $ExcuseChallengePausesTable createAlias(String alias) {
    return $ExcuseChallengePausesTable(attachedDatabase, alias);
  }
}

class ExcuseChallengePauseRow extends DataClass
    implements Insertable<ExcuseChallengePauseRow> {
  final int reasonId;
  final int challengeId;
  const ExcuseChallengePauseRow({
    required this.reasonId,
    required this.challengeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['reason_id'] = Variable<int>(reasonId);
    map['challenge_id'] = Variable<int>(challengeId);
    return map;
  }

  ExcuseChallengePausesCompanion toCompanion(bool nullToAbsent) {
    return ExcuseChallengePausesCompanion(
      reasonId: Value(reasonId),
      challengeId: Value(challengeId),
    );
  }

  factory ExcuseChallengePauseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExcuseChallengePauseRow(
      reasonId: serializer.fromJson<int>(json['reasonId']),
      challengeId: serializer.fromJson<int>(json['challengeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'reasonId': serializer.toJson<int>(reasonId),
      'challengeId': serializer.toJson<int>(challengeId),
    };
  }

  ExcuseChallengePauseRow copyWith({int? reasonId, int? challengeId}) =>
      ExcuseChallengePauseRow(
        reasonId: reasonId ?? this.reasonId,
        challengeId: challengeId ?? this.challengeId,
      );
  ExcuseChallengePauseRow copyWithCompanion(
    ExcuseChallengePausesCompanion data,
  ) {
    return ExcuseChallengePauseRow(
      reasonId: data.reasonId.present ? data.reasonId.value : this.reasonId,
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExcuseChallengePauseRow(')
          ..write('reasonId: $reasonId, ')
          ..write('challengeId: $challengeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(reasonId, challengeId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExcuseChallengePauseRow &&
          other.reasonId == this.reasonId &&
          other.challengeId == this.challengeId);
}

class ExcuseChallengePausesCompanion
    extends UpdateCompanion<ExcuseChallengePauseRow> {
  final Value<int> reasonId;
  final Value<int> challengeId;
  final Value<int> rowid;
  const ExcuseChallengePausesCompanion({
    this.reasonId = const Value.absent(),
    this.challengeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExcuseChallengePausesCompanion.insert({
    required int reasonId,
    required int challengeId,
    this.rowid = const Value.absent(),
  }) : reasonId = Value(reasonId),
       challengeId = Value(challengeId);
  static Insertable<ExcuseChallengePauseRow> custom({
    Expression<int>? reasonId,
    Expression<int>? challengeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (reasonId != null) 'reason_id': reasonId,
      if (challengeId != null) 'challenge_id': challengeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExcuseChallengePausesCompanion copyWith({
    Value<int>? reasonId,
    Value<int>? challengeId,
    Value<int>? rowid,
  }) {
    return ExcuseChallengePausesCompanion(
      reasonId: reasonId ?? this.reasonId,
      challengeId: challengeId ?? this.challengeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (reasonId.present) {
      map['reason_id'] = Variable<int>(reasonId.value);
    }
    if (challengeId.present) {
      map['challenge_id'] = Variable<int>(challengeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExcuseChallengePausesCompanion(')
          ..write('reasonId: $reasonId, ')
          ..write('challengeId: $challengeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExcusedSpansTable extends ExcusedSpans
    with TableInfo<$ExcusedSpansTable, ExcusedSpanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExcusedSpansTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _reasonIdMeta = const VerificationMeta(
    'reasonId',
  );
  @override
  late final GeneratedColumn<int> reasonId = GeneratedColumn<int>(
    'reason_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES excuse_reasons (id)',
    ),
  );
  static const VerificationMeta _firstDayMeta = const VerificationMeta(
    'firstDay',
  );
  @override
  late final GeneratedColumn<DateTime> firstDay = GeneratedColumn<DateTime>(
    'first_day',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastDayMeta = const VerificationMeta(
    'lastDay',
  );
  @override
  late final GeneratedColumn<DateTime> lastDay = GeneratedColumn<DateTime>(
    'last_day',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reasonId,
    firstDay,
    lastDay,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'excused_spans';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExcusedSpanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reason_id')) {
      context.handle(
        _reasonIdMeta,
        reasonId.isAcceptableOrUnknown(data['reason_id']!, _reasonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonIdMeta);
    }
    if (data.containsKey('first_day')) {
      context.handle(
        _firstDayMeta,
        firstDay.isAcceptableOrUnknown(data['first_day']!, _firstDayMeta),
      );
    } else if (isInserting) {
      context.missing(_firstDayMeta);
    }
    if (data.containsKey('last_day')) {
      context.handle(
        _lastDayMeta,
        lastDay.isAcceptableOrUnknown(data['last_day']!, _lastDayMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExcusedSpanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExcusedSpanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reasonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reason_id'],
      )!,
      firstDay: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_day'],
      )!,
      lastDay: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_day'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ExcusedSpansTable createAlias(String alias) {
    return $ExcusedSpansTable(attachedDatabase, alias);
  }
}

class ExcusedSpanRow extends DataClass implements Insertable<ExcusedSpanRow> {
  final int id;
  final int reasonId;
  final DateTime firstDay;
  final DateTime? lastDay;
  final DateTime createdAt;
  const ExcusedSpanRow({
    required this.id,
    required this.reasonId,
    required this.firstDay,
    this.lastDay,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reason_id'] = Variable<int>(reasonId);
    map['first_day'] = Variable<DateTime>(firstDay);
    if (!nullToAbsent || lastDay != null) {
      map['last_day'] = Variable<DateTime>(lastDay);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExcusedSpansCompanion toCompanion(bool nullToAbsent) {
    return ExcusedSpansCompanion(
      id: Value(id),
      reasonId: Value(reasonId),
      firstDay: Value(firstDay),
      lastDay: lastDay == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDay),
      createdAt: Value(createdAt),
    );
  }

  factory ExcusedSpanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExcusedSpanRow(
      id: serializer.fromJson<int>(json['id']),
      reasonId: serializer.fromJson<int>(json['reasonId']),
      firstDay: serializer.fromJson<DateTime>(json['firstDay']),
      lastDay: serializer.fromJson<DateTime?>(json['lastDay']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reasonId': serializer.toJson<int>(reasonId),
      'firstDay': serializer.toJson<DateTime>(firstDay),
      'lastDay': serializer.toJson<DateTime?>(lastDay),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ExcusedSpanRow copyWith({
    int? id,
    int? reasonId,
    DateTime? firstDay,
    Value<DateTime?> lastDay = const Value.absent(),
    DateTime? createdAt,
  }) => ExcusedSpanRow(
    id: id ?? this.id,
    reasonId: reasonId ?? this.reasonId,
    firstDay: firstDay ?? this.firstDay,
    lastDay: lastDay.present ? lastDay.value : this.lastDay,
    createdAt: createdAt ?? this.createdAt,
  );
  ExcusedSpanRow copyWithCompanion(ExcusedSpansCompanion data) {
    return ExcusedSpanRow(
      id: data.id.present ? data.id.value : this.id,
      reasonId: data.reasonId.present ? data.reasonId.value : this.reasonId,
      firstDay: data.firstDay.present ? data.firstDay.value : this.firstDay,
      lastDay: data.lastDay.present ? data.lastDay.value : this.lastDay,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExcusedSpanRow(')
          ..write('id: $id, ')
          ..write('reasonId: $reasonId, ')
          ..write('firstDay: $firstDay, ')
          ..write('lastDay: $lastDay, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reasonId, firstDay, lastDay, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExcusedSpanRow &&
          other.id == this.id &&
          other.reasonId == this.reasonId &&
          other.firstDay == this.firstDay &&
          other.lastDay == this.lastDay &&
          other.createdAt == this.createdAt);
}

class ExcusedSpansCompanion extends UpdateCompanion<ExcusedSpanRow> {
  final Value<int> id;
  final Value<int> reasonId;
  final Value<DateTime> firstDay;
  final Value<DateTime?> lastDay;
  final Value<DateTime> createdAt;
  const ExcusedSpansCompanion({
    this.id = const Value.absent(),
    this.reasonId = const Value.absent(),
    this.firstDay = const Value.absent(),
    this.lastDay = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ExcusedSpansCompanion.insert({
    this.id = const Value.absent(),
    required int reasonId,
    required DateTime firstDay,
    this.lastDay = const Value.absent(),
    required DateTime createdAt,
  }) : reasonId = Value(reasonId),
       firstDay = Value(firstDay),
       createdAt = Value(createdAt);
  static Insertable<ExcusedSpanRow> custom({
    Expression<int>? id,
    Expression<int>? reasonId,
    Expression<DateTime>? firstDay,
    Expression<DateTime>? lastDay,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reasonId != null) 'reason_id': reasonId,
      if (firstDay != null) 'first_day': firstDay,
      if (lastDay != null) 'last_day': lastDay,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ExcusedSpansCompanion copyWith({
    Value<int>? id,
    Value<int>? reasonId,
    Value<DateTime>? firstDay,
    Value<DateTime?>? lastDay,
    Value<DateTime>? createdAt,
  }) {
    return ExcusedSpansCompanion(
      id: id ?? this.id,
      reasonId: reasonId ?? this.reasonId,
      firstDay: firstDay ?? this.firstDay,
      lastDay: lastDay ?? this.lastDay,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reasonId.present) {
      map['reason_id'] = Variable<int>(reasonId.value);
    }
    if (firstDay.present) {
      map['first_day'] = Variable<DateTime>(firstDay.value);
    }
    if (lastDay.present) {
      map['last_day'] = Variable<DateTime>(lastDay.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExcusedSpansCompanion(')
          ..write('id: $id, ')
          ..write('reasonId: $reasonId, ')
          ..write('firstDay: $firstDay, ')
          ..write('lastDay: $lastDay, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ExcusedSpanLastDayTable extends ExcusedSpanLastDay
    with TableInfo<$ExcusedSpanLastDayTable, ExcusedSpanLastDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExcusedSpanLastDayTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _spanIdMeta = const VerificationMeta('spanId');
  @override
  late final GeneratedColumn<int> spanId = GeneratedColumn<int>(
    'span_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES excused_spans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amalIdMeta = const VerificationMeta('amalId');
  @override
  late final GeneratedColumn<int> amalId = GeneratedColumn<int>(
    'amal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES amals (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [spanId, amalId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'excused_span_last_day';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExcusedSpanLastDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('span_id')) {
      context.handle(
        _spanIdMeta,
        spanId.isAcceptableOrUnknown(data['span_id']!, _spanIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spanIdMeta);
    }
    if (data.containsKey('amal_id')) {
      context.handle(
        _amalIdMeta,
        amalId.isAcceptableOrUnknown(data['amal_id']!, _amalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_amalIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {spanId, amalId};
  @override
  ExcusedSpanLastDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExcusedSpanLastDayRow(
      spanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}span_id'],
      )!,
      amalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amal_id'],
      )!,
    );
  }

  @override
  $ExcusedSpanLastDayTable createAlias(String alias) {
    return $ExcusedSpanLastDayTable(attachedDatabase, alias);
  }
}

class ExcusedSpanLastDayRow extends DataClass
    implements Insertable<ExcusedSpanLastDayRow> {
  final int spanId;
  final int amalId;
  const ExcusedSpanLastDayRow({required this.spanId, required this.amalId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['span_id'] = Variable<int>(spanId);
    map['amal_id'] = Variable<int>(amalId);
    return map;
  }

  ExcusedSpanLastDayCompanion toCompanion(bool nullToAbsent) {
    return ExcusedSpanLastDayCompanion(
      spanId: Value(spanId),
      amalId: Value(amalId),
    );
  }

  factory ExcusedSpanLastDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExcusedSpanLastDayRow(
      spanId: serializer.fromJson<int>(json['spanId']),
      amalId: serializer.fromJson<int>(json['amalId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spanId': serializer.toJson<int>(spanId),
      'amalId': serializer.toJson<int>(amalId),
    };
  }

  ExcusedSpanLastDayRow copyWith({int? spanId, int? amalId}) =>
      ExcusedSpanLastDayRow(
        spanId: spanId ?? this.spanId,
        amalId: amalId ?? this.amalId,
      );
  ExcusedSpanLastDayRow copyWithCompanion(ExcusedSpanLastDayCompanion data) {
    return ExcusedSpanLastDayRow(
      spanId: data.spanId.present ? data.spanId.value : this.spanId,
      amalId: data.amalId.present ? data.amalId.value : this.amalId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExcusedSpanLastDayRow(')
          ..write('spanId: $spanId, ')
          ..write('amalId: $amalId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(spanId, amalId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExcusedSpanLastDayRow &&
          other.spanId == this.spanId &&
          other.amalId == this.amalId);
}

class ExcusedSpanLastDayCompanion
    extends UpdateCompanion<ExcusedSpanLastDayRow> {
  final Value<int> spanId;
  final Value<int> amalId;
  final Value<int> rowid;
  const ExcusedSpanLastDayCompanion({
    this.spanId = const Value.absent(),
    this.amalId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExcusedSpanLastDayCompanion.insert({
    required int spanId,
    required int amalId,
    this.rowid = const Value.absent(),
  }) : spanId = Value(spanId),
       amalId = Value(amalId);
  static Insertable<ExcusedSpanLastDayRow> custom({
    Expression<int>? spanId,
    Expression<int>? amalId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (spanId != null) 'span_id': spanId,
      if (amalId != null) 'amal_id': amalId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExcusedSpanLastDayCompanion copyWith({
    Value<int>? spanId,
    Value<int>? amalId,
    Value<int>? rowid,
  }) {
    return ExcusedSpanLastDayCompanion(
      spanId: spanId ?? this.spanId,
      amalId: amalId ?? this.amalId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (spanId.present) {
      map['span_id'] = Variable<int>(spanId.value);
    }
    if (amalId.present) {
      map['amal_id'] = Variable<int>(amalId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExcusedSpanLastDayCompanion(')
          ..write('spanId: $spanId, ')
          ..write('amalId: $amalId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $OptionSetsTable optionSets = $OptionSetsTable(this);
  late final $AmalsTable amals = $AmalsTable(this);
  late final $OptionSetItemsTable optionSetItems = $OptionSetItemsTable(this);
  late final $CompletionsTable completions = $CompletionsTable(this);
  late final $HiddenDaysTable hiddenDays = $HiddenDaysTable(this);
  late final $SettingsKvTable settingsKv = $SettingsKvTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $ChallengesTable challenges = $ChallengesTable(this);
  late final $ChallengeEntriesTable challengeEntries = $ChallengeEntriesTable(
    this,
  );
  late final $ExcuseReasonsTable excuseReasons = $ExcuseReasonsTable(this);
  late final $ExcuseAmalPausesTable excuseAmalPauses = $ExcuseAmalPausesTable(
    this,
  );
  late final $ExcuseChallengePausesTable excuseChallengePauses =
      $ExcuseChallengePausesTable(this);
  late final $ExcusedSpansTable excusedSpans = $ExcusedSpansTable(this);
  late final $ExcusedSpanLastDayTable excusedSpanLastDay =
      $ExcusedSpanLastDayTable(this);
  late final AmalDao amalDao = AmalDao(this as AppDatabase);
  late final CategoryDao categoryDao = CategoryDao(this as AppDatabase);
  late final CompletionDao completionDao = CompletionDao(this as AppDatabase);
  late final HiddenDayDao hiddenDayDao = HiddenDayDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final ChallengeDao challengeDao = ChallengeDao(this as AppDatabase);
  late final OptionSetDao optionSetDao = OptionSetDao(this as AppDatabase);
  late final ExcuseDao excuseDao = ExcuseDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    optionSets,
    amals,
    optionSetItems,
    completions,
    hiddenDays,
    settingsKv,
    categories,
    challenges,
    challengeEntries,
    excuseReasons,
    excuseAmalPauses,
    excuseChallengePauses,
    excusedSpans,
    excusedSpanLastDay,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'option_sets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('amals', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'option_sets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('option_set_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'amals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('completions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'option_set_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('completions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'amals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hidden_days', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'challenges',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('challenge_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'excuse_reasons',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('excuse_amal_pauses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'amals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('excuse_amal_pauses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'excuse_reasons',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('excuse_challenge_pauses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'challenges',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('excuse_challenge_pauses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'excused_spans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('excused_span_last_day', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'amals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('excused_span_last_day', kind: UpdateKind.delete)],
    ),
  ]);
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$OptionSetsTableCreateCompanionBuilder =
    OptionSetsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> seedKey,
      Value<int> sortOrder,
      required DateTime createdAt,
      Value<DateTime?> archivedAt,
    });
typedef $$OptionSetsTableUpdateCompanionBuilder =
    OptionSetsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> seedKey,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime?> archivedAt,
    });

final class $$OptionSetsTableReferences
    extends BaseReferences<_$AppDatabase, $OptionSetsTable, OptionSetRow> {
  $$OptionSetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AmalsTable, List<AmalRow>> _amalsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.amals,
    aliasName: $_aliasNameGenerator(db.optionSets.id, db.amals.optionSetId),
  );

  $$AmalsTableProcessedTableManager get amalsRefs {
    final manager = $$AmalsTableTableManager(
      $_db,
      $_db.amals,
    ).filter((f) => f.optionSetId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_amalsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OptionSetItemsTable, List<OptionSetItemRow>>
  _optionSetItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.optionSetItems,
    aliasName: $_aliasNameGenerator(db.optionSets.id, db.optionSetItems.setId),
  );

  $$OptionSetItemsTableProcessedTableManager get optionSetItemsRefs {
    final manager = $$OptionSetItemsTableTableManager(
      $_db,
      $_db.optionSetItems,
    ).filter((f) => f.setId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_optionSetItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OptionSetsTableFilterComposer
    extends Composer<_$AppDatabase, $OptionSetsTable> {
  $$OptionSetsTableFilterComposer({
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

  ColumnFilters<String> get seedKey => $composableBuilder(
    column: $table.seedKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> amalsRefs(
    Expression<bool> Function($$AmalsTableFilterComposer f) f,
  ) {
    final $$AmalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.optionSetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableFilterComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> optionSetItemsRefs(
    Expression<bool> Function($$OptionSetItemsTableFilterComposer f) f,
  ) {
    final $$OptionSetItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.optionSetItems,
      getReferencedColumn: (t) => t.setId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetItemsTableFilterComposer(
            $db: $db,
            $table: $db.optionSetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OptionSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $OptionSetsTable> {
  $$OptionSetsTableOrderingComposer({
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

  ColumnOrderings<String> get seedKey => $composableBuilder(
    column: $table.seedKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OptionSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OptionSetsTable> {
  $$OptionSetsTableAnnotationComposer({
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

  GeneratedColumn<String> get seedKey =>
      $composableBuilder(column: $table.seedKey, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  Expression<T> amalsRefs<T extends Object>(
    Expression<T> Function($$AmalsTableAnnotationComposer a) f,
  ) {
    final $$AmalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.optionSetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableAnnotationComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> optionSetItemsRefs<T extends Object>(
    Expression<T> Function($$OptionSetItemsTableAnnotationComposer a) f,
  ) {
    final $$OptionSetItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.optionSetItems,
      getReferencedColumn: (t) => t.setId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.optionSetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OptionSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OptionSetsTable,
          OptionSetRow,
          $$OptionSetsTableFilterComposer,
          $$OptionSetsTableOrderingComposer,
          $$OptionSetsTableAnnotationComposer,
          $$OptionSetsTableCreateCompanionBuilder,
          $$OptionSetsTableUpdateCompanionBuilder,
          (OptionSetRow, $$OptionSetsTableReferences),
          OptionSetRow,
          PrefetchHooks Function({bool amalsRefs, bool optionSetItemsRefs})
        > {
  $$OptionSetsTableTableManager(_$AppDatabase db, $OptionSetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OptionSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OptionSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OptionSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> seedKey = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => OptionSetsCompanion(
                id: id,
                name: name,
                seedKey: seedKey,
                sortOrder: sortOrder,
                createdAt: createdAt,
                archivedAt: archivedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> seedKey = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => OptionSetsCompanion.insert(
                id: id,
                name: name,
                seedKey: seedKey,
                sortOrder: sortOrder,
                createdAt: createdAt,
                archivedAt: archivedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$OptionSetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({amalsRefs = false, optionSetItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (amalsRefs) db.amals,
                    if (optionSetItemsRefs) db.optionSetItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (amalsRefs)
                        await $_getPrefetchedData<
                          OptionSetRow,
                          $OptionSetsTable,
                          AmalRow
                        >(
                          currentTable: table,
                          referencedTable: $$OptionSetsTableReferences
                              ._amalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OptionSetsTableReferences(
                                db,
                                table,
                                p0,
                              ).amalsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.optionSetId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (optionSetItemsRefs)
                        await $_getPrefetchedData<
                          OptionSetRow,
                          $OptionSetsTable,
                          OptionSetItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$OptionSetsTableReferences
                              ._optionSetItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OptionSetsTableReferences(
                                db,
                                table,
                                p0,
                              ).optionSetItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.setId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OptionSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OptionSetsTable,
      OptionSetRow,
      $$OptionSetsTableFilterComposer,
      $$OptionSetsTableOrderingComposer,
      $$OptionSetsTableAnnotationComposer,
      $$OptionSetsTableCreateCompanionBuilder,
      $$OptionSetsTableUpdateCompanionBuilder,
      (OptionSetRow, $$OptionSetsTableReferences),
      OptionSetRow,
      PrefetchHooks Function({bool amalsRefs, bool optionSetItemsRefs})
    >;
typedef $$AmalsTableCreateCompanionBuilder =
    AmalsCompanion Function({
      Value<int> id,
      required String title,
      required Frequency frequency,
      Value<int> target,
      Value<int?> weeklyDay,
      Value<String?> weeklyDays,
      Value<int?> monthlyDate,
      Value<String?> monthlyDates,
      Value<int> periodTarget,
      Value<bool> defaultChecked,
      Value<String?> reminderTime,
      Value<int> sortOrder,
      Value<bool> isSeed,
      Value<String> icon,
      Value<String?> category,
      Value<int?> optionSetId,
      Value<bool> requireChoice,
      required DateTime createdAt,
      Value<DateTime?> archivedAt,
    });
typedef $$AmalsTableUpdateCompanionBuilder =
    AmalsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<Frequency> frequency,
      Value<int> target,
      Value<int?> weeklyDay,
      Value<String?> weeklyDays,
      Value<int?> monthlyDate,
      Value<String?> monthlyDates,
      Value<int> periodTarget,
      Value<bool> defaultChecked,
      Value<String?> reminderTime,
      Value<int> sortOrder,
      Value<bool> isSeed,
      Value<String> icon,
      Value<String?> category,
      Value<int?> optionSetId,
      Value<bool> requireChoice,
      Value<DateTime> createdAt,
      Value<DateTime?> archivedAt,
    });

final class $$AmalsTableReferences
    extends BaseReferences<_$AppDatabase, $AmalsTable, AmalRow> {
  $$AmalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OptionSetsTable _optionSetIdTable(_$AppDatabase db) =>
      db.optionSets.createAlias(
        $_aliasNameGenerator(db.amals.optionSetId, db.optionSets.id),
      );

  $$OptionSetsTableProcessedTableManager? get optionSetId {
    final $_column = $_itemColumn<int>('option_set_id');
    if ($_column == null) return null;
    final manager = $$OptionSetsTableTableManager(
      $_db,
      $_db.optionSets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_optionSetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CompletionsTable, List<CompletionRow>>
  _completionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.completions,
    aliasName: $_aliasNameGenerator(db.amals.id, db.completions.amalId),
  );

  $$CompletionsTableProcessedTableManager get completionsRefs {
    final manager = $$CompletionsTableTableManager(
      $_db,
      $_db.completions,
    ).filter((f) => f.amalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_completionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HiddenDaysTable, List<HiddenDayRow>>
  _hiddenDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.hiddenDays,
    aliasName: $_aliasNameGenerator(db.amals.id, db.hiddenDays.amalId),
  );

  $$HiddenDaysTableProcessedTableManager get hiddenDaysRefs {
    final manager = $$HiddenDaysTableTableManager(
      $_db,
      $_db.hiddenDays,
    ).filter((f) => f.amalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_hiddenDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExcuseAmalPausesTable, List<ExcuseAmalPauseRow>>
  _excuseAmalPausesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.excuseAmalPauses,
    aliasName: $_aliasNameGenerator(db.amals.id, db.excuseAmalPauses.amalId),
  );

  $$ExcuseAmalPausesTableProcessedTableManager get excuseAmalPausesRefs {
    final manager = $$ExcuseAmalPausesTableTableManager(
      $_db,
      $_db.excuseAmalPauses,
    ).filter((f) => f.amalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _excuseAmalPausesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExcusedSpanLastDayTable,
    List<ExcusedSpanLastDayRow>
  >
  _excusedSpanLastDayRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.excusedSpanLastDay,
        aliasName: $_aliasNameGenerator(
          db.amals.id,
          db.excusedSpanLastDay.amalId,
        ),
      );

  $$ExcusedSpanLastDayTableProcessedTableManager get excusedSpanLastDayRefs {
    final manager = $$ExcusedSpanLastDayTableTableManager(
      $_db,
      $_db.excusedSpanLastDay,
    ).filter((f) => f.amalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _excusedSpanLastDayRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AmalsTableFilterComposer extends Composer<_$AppDatabase, $AmalsTable> {
  $$AmalsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Frequency, Frequency, int> get frequency =>
      $composableBuilder(
        column: $table.frequency,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyDay => $composableBuilder(
    column: $table.weeklyDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weeklyDays => $composableBuilder(
    column: $table.weeklyDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyDate => $composableBuilder(
    column: $table.monthlyDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monthlyDates => $composableBuilder(
    column: $table.monthlyDates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodTarget => $composableBuilder(
    column: $table.periodTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get defaultChecked => $composableBuilder(
    column: $table.defaultChecked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSeed => $composableBuilder(
    column: $table.isSeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requireChoice => $composableBuilder(
    column: $table.requireChoice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OptionSetsTableFilterComposer get optionSetId {
    final $$OptionSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionSetId,
      referencedTable: $db.optionSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetsTableFilterComposer(
            $db: $db,
            $table: $db.optionSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> completionsRefs(
    Expression<bool> Function($$CompletionsTableFilterComposer f) f,
  ) {
    final $$CompletionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.completions,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompletionsTableFilterComposer(
            $db: $db,
            $table: $db.completions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hiddenDaysRefs(
    Expression<bool> Function($$HiddenDaysTableFilterComposer f) f,
  ) {
    final $$HiddenDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hiddenDays,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HiddenDaysTableFilterComposer(
            $db: $db,
            $table: $db.hiddenDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> excuseAmalPausesRefs(
    Expression<bool> Function($$ExcuseAmalPausesTableFilterComposer f) f,
  ) {
    final $$ExcuseAmalPausesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excuseAmalPauses,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseAmalPausesTableFilterComposer(
            $db: $db,
            $table: $db.excuseAmalPauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> excusedSpanLastDayRefs(
    Expression<bool> Function($$ExcusedSpanLastDayTableFilterComposer f) f,
  ) {
    final $$ExcusedSpanLastDayTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excusedSpanLastDay,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpanLastDayTableFilterComposer(
            $db: $db,
            $table: $db.excusedSpanLastDay,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AmalsTableOrderingComposer
    extends Composer<_$AppDatabase, $AmalsTable> {
  $$AmalsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyDay => $composableBuilder(
    column: $table.weeklyDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weeklyDays => $composableBuilder(
    column: $table.weeklyDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyDate => $composableBuilder(
    column: $table.monthlyDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monthlyDates => $composableBuilder(
    column: $table.monthlyDates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodTarget => $composableBuilder(
    column: $table.periodTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get defaultChecked => $composableBuilder(
    column: $table.defaultChecked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSeed => $composableBuilder(
    column: $table.isSeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requireChoice => $composableBuilder(
    column: $table.requireChoice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OptionSetsTableOrderingComposer get optionSetId {
    final $$OptionSetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionSetId,
      referencedTable: $db.optionSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetsTableOrderingComposer(
            $db: $db,
            $table: $db.optionSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AmalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AmalsTable> {
  $$AmalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Frequency, int> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<int> get weeklyDay =>
      $composableBuilder(column: $table.weeklyDay, builder: (column) => column);

  GeneratedColumn<String> get weeklyDays => $composableBuilder(
    column: $table.weeklyDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthlyDate => $composableBuilder(
    column: $table.monthlyDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get monthlyDates => $composableBuilder(
    column: $table.monthlyDates,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodTarget => $composableBuilder(
    column: $table.periodTarget,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get defaultChecked => $composableBuilder(
    column: $table.defaultChecked,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isSeed =>
      $composableBuilder(column: $table.isSeed, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<bool> get requireChoice => $composableBuilder(
    column: $table.requireChoice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  $$OptionSetsTableAnnotationComposer get optionSetId {
    final $$OptionSetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionSetId,
      referencedTable: $db.optionSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetsTableAnnotationComposer(
            $db: $db,
            $table: $db.optionSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> completionsRefs<T extends Object>(
    Expression<T> Function($$CompletionsTableAnnotationComposer a) f,
  ) {
    final $$CompletionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.completions,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompletionsTableAnnotationComposer(
            $db: $db,
            $table: $db.completions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hiddenDaysRefs<T extends Object>(
    Expression<T> Function($$HiddenDaysTableAnnotationComposer a) f,
  ) {
    final $$HiddenDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hiddenDays,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HiddenDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.hiddenDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> excuseAmalPausesRefs<T extends Object>(
    Expression<T> Function($$ExcuseAmalPausesTableAnnotationComposer a) f,
  ) {
    final $$ExcuseAmalPausesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excuseAmalPauses,
      getReferencedColumn: (t) => t.amalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseAmalPausesTableAnnotationComposer(
            $db: $db,
            $table: $db.excuseAmalPauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> excusedSpanLastDayRefs<T extends Object>(
    Expression<T> Function($$ExcusedSpanLastDayTableAnnotationComposer a) f,
  ) {
    final $$ExcusedSpanLastDayTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.excusedSpanLastDay,
          getReferencedColumn: (t) => t.amalId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExcusedSpanLastDayTableAnnotationComposer(
                $db: $db,
                $table: $db.excusedSpanLastDay,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AmalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AmalsTable,
          AmalRow,
          $$AmalsTableFilterComposer,
          $$AmalsTableOrderingComposer,
          $$AmalsTableAnnotationComposer,
          $$AmalsTableCreateCompanionBuilder,
          $$AmalsTableUpdateCompanionBuilder,
          (AmalRow, $$AmalsTableReferences),
          AmalRow,
          PrefetchHooks Function({
            bool optionSetId,
            bool completionsRefs,
            bool hiddenDaysRefs,
            bool excuseAmalPausesRefs,
            bool excusedSpanLastDayRefs,
          })
        > {
  $$AmalsTableTableManager(_$AppDatabase db, $AmalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AmalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AmalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AmalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<Frequency> frequency = const Value.absent(),
                Value<int> target = const Value.absent(),
                Value<int?> weeklyDay = const Value.absent(),
                Value<String?> weeklyDays = const Value.absent(),
                Value<int?> monthlyDate = const Value.absent(),
                Value<String?> monthlyDates = const Value.absent(),
                Value<int> periodTarget = const Value.absent(),
                Value<bool> defaultChecked = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isSeed = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<int?> optionSetId = const Value.absent(),
                Value<bool> requireChoice = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => AmalsCompanion(
                id: id,
                title: title,
                frequency: frequency,
                target: target,
                weeklyDay: weeklyDay,
                weeklyDays: weeklyDays,
                monthlyDate: monthlyDate,
                monthlyDates: monthlyDates,
                periodTarget: periodTarget,
                defaultChecked: defaultChecked,
                reminderTime: reminderTime,
                sortOrder: sortOrder,
                isSeed: isSeed,
                icon: icon,
                category: category,
                optionSetId: optionSetId,
                requireChoice: requireChoice,
                createdAt: createdAt,
                archivedAt: archivedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required Frequency frequency,
                Value<int> target = const Value.absent(),
                Value<int?> weeklyDay = const Value.absent(),
                Value<String?> weeklyDays = const Value.absent(),
                Value<int?> monthlyDate = const Value.absent(),
                Value<String?> monthlyDates = const Value.absent(),
                Value<int> periodTarget = const Value.absent(),
                Value<bool> defaultChecked = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isSeed = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<int?> optionSetId = const Value.absent(),
                Value<bool> requireChoice = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => AmalsCompanion.insert(
                id: id,
                title: title,
                frequency: frequency,
                target: target,
                weeklyDay: weeklyDay,
                weeklyDays: weeklyDays,
                monthlyDate: monthlyDate,
                monthlyDates: monthlyDates,
                periodTarget: periodTarget,
                defaultChecked: defaultChecked,
                reminderTime: reminderTime,
                sortOrder: sortOrder,
                isSeed: isSeed,
                icon: icon,
                category: category,
                optionSetId: optionSetId,
                requireChoice: requireChoice,
                createdAt: createdAt,
                archivedAt: archivedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$AmalsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                optionSetId = false,
                completionsRefs = false,
                hiddenDaysRefs = false,
                excuseAmalPausesRefs = false,
                excusedSpanLastDayRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (completionsRefs) db.completions,
                    if (hiddenDaysRefs) db.hiddenDays,
                    if (excuseAmalPausesRefs) db.excuseAmalPauses,
                    if (excusedSpanLastDayRefs) db.excusedSpanLastDay,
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
                        if (optionSetId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.optionSetId,
                                    referencedTable: $$AmalsTableReferences
                                        ._optionSetIdTable(db),
                                    referencedColumn: $$AmalsTableReferences
                                        ._optionSetIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (completionsRefs)
                        await $_getPrefetchedData<
                          AmalRow,
                          $AmalsTable,
                          CompletionRow
                        >(
                          currentTable: table,
                          referencedTable: $$AmalsTableReferences
                              ._completionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AmalsTableReferences(
                                db,
                                table,
                                p0,
                              ).completionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.amalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hiddenDaysRefs)
                        await $_getPrefetchedData<
                          AmalRow,
                          $AmalsTable,
                          HiddenDayRow
                        >(
                          currentTable: table,
                          referencedTable: $$AmalsTableReferences
                              ._hiddenDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AmalsTableReferences(
                                db,
                                table,
                                p0,
                              ).hiddenDaysRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.amalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (excuseAmalPausesRefs)
                        await $_getPrefetchedData<
                          AmalRow,
                          $AmalsTable,
                          ExcuseAmalPauseRow
                        >(
                          currentTable: table,
                          referencedTable: $$AmalsTableReferences
                              ._excuseAmalPausesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AmalsTableReferences(
                                db,
                                table,
                                p0,
                              ).excuseAmalPausesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.amalId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (excusedSpanLastDayRefs)
                        await $_getPrefetchedData<
                          AmalRow,
                          $AmalsTable,
                          ExcusedSpanLastDayRow
                        >(
                          currentTable: table,
                          referencedTable: $$AmalsTableReferences
                              ._excusedSpanLastDayRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AmalsTableReferences(
                                db,
                                table,
                                p0,
                              ).excusedSpanLastDayRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.amalId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AmalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AmalsTable,
      AmalRow,
      $$AmalsTableFilterComposer,
      $$AmalsTableOrderingComposer,
      $$AmalsTableAnnotationComposer,
      $$AmalsTableCreateCompanionBuilder,
      $$AmalsTableUpdateCompanionBuilder,
      (AmalRow, $$AmalsTableReferences),
      AmalRow,
      PrefetchHooks Function({
        bool optionSetId,
        bool completionsRefs,
        bool hiddenDaysRefs,
        bool excuseAmalPausesRefs,
        bool excusedSpanLastDayRefs,
      })
    >;
typedef $$OptionSetItemsTableCreateCompanionBuilder =
    OptionSetItemsCompanion Function({
      Value<int> id,
      required int setId,
      required String label,
      Value<String?> seedKey,
      Value<int> sortOrder,
      Value<DateTime?> archivedAt,
    });
typedef $$OptionSetItemsTableUpdateCompanionBuilder =
    OptionSetItemsCompanion Function({
      Value<int> id,
      Value<int> setId,
      Value<String> label,
      Value<String?> seedKey,
      Value<int> sortOrder,
      Value<DateTime?> archivedAt,
    });

final class $$OptionSetItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $OptionSetItemsTable, OptionSetItemRow> {
  $$OptionSetItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OptionSetsTable _setIdTable(_$AppDatabase db) =>
      db.optionSets.createAlias(
        $_aliasNameGenerator(db.optionSetItems.setId, db.optionSets.id),
      );

  $$OptionSetsTableProcessedTableManager get setId {
    final $_column = $_itemColumn<int>('set_id')!;

    final manager = $$OptionSetsTableTableManager(
      $_db,
      $_db.optionSets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_setIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CompletionsTable, List<CompletionRow>>
  _completionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.completions,
    aliasName: $_aliasNameGenerator(
      db.optionSetItems.id,
      db.completions.optionItemId,
    ),
  );

  $$CompletionsTableProcessedTableManager get completionsRefs {
    final manager = $$CompletionsTableTableManager(
      $_db,
      $_db.completions,
    ).filter((f) => f.optionItemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_completionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OptionSetItemsTableFilterComposer
    extends Composer<_$AppDatabase, $OptionSetItemsTable> {
  $$OptionSetItemsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seedKey => $composableBuilder(
    column: $table.seedKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OptionSetsTableFilterComposer get setId {
    final $$OptionSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setId,
      referencedTable: $db.optionSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetsTableFilterComposer(
            $db: $db,
            $table: $db.optionSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> completionsRefs(
    Expression<bool> Function($$CompletionsTableFilterComposer f) f,
  ) {
    final $$CompletionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.completions,
      getReferencedColumn: (t) => t.optionItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompletionsTableFilterComposer(
            $db: $db,
            $table: $db.completions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OptionSetItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $OptionSetItemsTable> {
  $$OptionSetItemsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seedKey => $composableBuilder(
    column: $table.seedKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OptionSetsTableOrderingComposer get setId {
    final $$OptionSetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setId,
      referencedTable: $db.optionSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetsTableOrderingComposer(
            $db: $db,
            $table: $db.optionSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OptionSetItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OptionSetItemsTable> {
  $$OptionSetItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get seedKey =>
      $composableBuilder(column: $table.seedKey, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  $$OptionSetsTableAnnotationComposer get setId {
    final $$OptionSetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setId,
      referencedTable: $db.optionSets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetsTableAnnotationComposer(
            $db: $db,
            $table: $db.optionSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> completionsRefs<T extends Object>(
    Expression<T> Function($$CompletionsTableAnnotationComposer a) f,
  ) {
    final $$CompletionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.completions,
      getReferencedColumn: (t) => t.optionItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompletionsTableAnnotationComposer(
            $db: $db,
            $table: $db.completions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OptionSetItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OptionSetItemsTable,
          OptionSetItemRow,
          $$OptionSetItemsTableFilterComposer,
          $$OptionSetItemsTableOrderingComposer,
          $$OptionSetItemsTableAnnotationComposer,
          $$OptionSetItemsTableCreateCompanionBuilder,
          $$OptionSetItemsTableUpdateCompanionBuilder,
          (OptionSetItemRow, $$OptionSetItemsTableReferences),
          OptionSetItemRow,
          PrefetchHooks Function({bool setId, bool completionsRefs})
        > {
  $$OptionSetItemsTableTableManager(
    _$AppDatabase db,
    $OptionSetItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OptionSetItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OptionSetItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OptionSetItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> setId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> seedKey = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => OptionSetItemsCompanion(
                id: id,
                setId: setId,
                label: label,
                seedKey: seedKey,
                sortOrder: sortOrder,
                archivedAt: archivedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int setId,
                required String label,
                Value<String?> seedKey = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
              }) => OptionSetItemsCompanion.insert(
                id: id,
                setId: setId,
                label: label,
                seedKey: seedKey,
                sortOrder: sortOrder,
                archivedAt: archivedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$OptionSetItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({setId = false, completionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (completionsRefs) db.completions],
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
                    if (setId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.setId,
                                referencedTable: $$OptionSetItemsTableReferences
                                    ._setIdTable(db),
                                referencedColumn:
                                    $$OptionSetItemsTableReferences
                                        ._setIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (completionsRefs)
                    await $_getPrefetchedData<
                      OptionSetItemRow,
                      $OptionSetItemsTable,
                      CompletionRow
                    >(
                      currentTable: table,
                      referencedTable: $$OptionSetItemsTableReferences
                          ._completionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$OptionSetItemsTableReferences(
                            db,
                            table,
                            p0,
                          ).completionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.optionItemId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$OptionSetItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OptionSetItemsTable,
      OptionSetItemRow,
      $$OptionSetItemsTableFilterComposer,
      $$OptionSetItemsTableOrderingComposer,
      $$OptionSetItemsTableAnnotationComposer,
      $$OptionSetItemsTableCreateCompanionBuilder,
      $$OptionSetItemsTableUpdateCompanionBuilder,
      (OptionSetItemRow, $$OptionSetItemsTableReferences),
      OptionSetItemRow,
      PrefetchHooks Function({bool setId, bool completionsRefs})
    >;
typedef $$CompletionsTableCreateCompanionBuilder =
    CompletionsCompanion Function({
      Value<int> id,
      required int amalId,
      required DateTime muhasabaDate,
      Value<int> progress,
      Value<String?> note,
      Value<int?> optionItemId,
      Value<DateTime?> completedAt,
    });
typedef $$CompletionsTableUpdateCompanionBuilder =
    CompletionsCompanion Function({
      Value<int> id,
      Value<int> amalId,
      Value<DateTime> muhasabaDate,
      Value<int> progress,
      Value<String?> note,
      Value<int?> optionItemId,
      Value<DateTime?> completedAt,
    });

final class $$CompletionsTableReferences
    extends BaseReferences<_$AppDatabase, $CompletionsTable, CompletionRow> {
  $$CompletionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AmalsTable _amalIdTable(_$AppDatabase db) => db.amals.createAlias(
    $_aliasNameGenerator(db.completions.amalId, db.amals.id),
  );

  $$AmalsTableProcessedTableManager get amalId {
    final $_column = $_itemColumn<int>('amal_id')!;

    final manager = $$AmalsTableTableManager(
      $_db,
      $_db.amals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_amalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OptionSetItemsTable _optionItemIdTable(_$AppDatabase db) =>
      db.optionSetItems.createAlias(
        $_aliasNameGenerator(db.completions.optionItemId, db.optionSetItems.id),
      );

  $$OptionSetItemsTableProcessedTableManager? get optionItemId {
    final $_column = $_itemColumn<int>('option_item_id');
    if ($_column == null) return null;
    final manager = $$OptionSetItemsTableTableManager(
      $_db,
      $_db.optionSetItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_optionItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CompletionsTableFilterComposer
    extends Composer<_$AppDatabase, $CompletionsTable> {
  $$CompletionsTableFilterComposer({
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

  ColumnFilters<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AmalsTableFilterComposer get amalId {
    final $$AmalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableFilterComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OptionSetItemsTableFilterComposer get optionItemId {
    final $$OptionSetItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionItemId,
      referencedTable: $db.optionSetItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetItemsTableFilterComposer(
            $db: $db,
            $table: $db.optionSetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompletionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CompletionsTable> {
  $$CompletionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AmalsTableOrderingComposer get amalId {
    final $$AmalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableOrderingComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OptionSetItemsTableOrderingComposer get optionItemId {
    final $$OptionSetItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionItemId,
      referencedTable: $db.optionSetItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetItemsTableOrderingComposer(
            $db: $db,
            $table: $db.optionSetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompletionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompletionsTable> {
  $$CompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$AmalsTableAnnotationComposer get amalId {
    final $$AmalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableAnnotationComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OptionSetItemsTableAnnotationComposer get optionItemId {
    final $$OptionSetItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.optionItemId,
      referencedTable: $db.optionSetItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OptionSetItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.optionSetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompletionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompletionsTable,
          CompletionRow,
          $$CompletionsTableFilterComposer,
          $$CompletionsTableOrderingComposer,
          $$CompletionsTableAnnotationComposer,
          $$CompletionsTableCreateCompanionBuilder,
          $$CompletionsTableUpdateCompanionBuilder,
          (CompletionRow, $$CompletionsTableReferences),
          CompletionRow,
          PrefetchHooks Function({bool amalId, bool optionItemId})
        > {
  $$CompletionsTableTableManager(_$AppDatabase db, $CompletionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompletionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> amalId = const Value.absent(),
                Value<DateTime> muhasabaDate = const Value.absent(),
                Value<int> progress = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> optionItemId = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => CompletionsCompanion(
                id: id,
                amalId: amalId,
                muhasabaDate: muhasabaDate,
                progress: progress,
                note: note,
                optionItemId: optionItemId,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int amalId,
                required DateTime muhasabaDate,
                Value<int> progress = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> optionItemId = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => CompletionsCompanion.insert(
                id: id,
                amalId: amalId,
                muhasabaDate: muhasabaDate,
                progress: progress,
                note: note,
                optionItemId: optionItemId,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CompletionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({amalId = false, optionItemId = false}) {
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
                    if (amalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.amalId,
                                referencedTable: $$CompletionsTableReferences
                                    ._amalIdTable(db),
                                referencedColumn: $$CompletionsTableReferences
                                    ._amalIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (optionItemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.optionItemId,
                                referencedTable: $$CompletionsTableReferences
                                    ._optionItemIdTable(db),
                                referencedColumn: $$CompletionsTableReferences
                                    ._optionItemIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$CompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompletionsTable,
      CompletionRow,
      $$CompletionsTableFilterComposer,
      $$CompletionsTableOrderingComposer,
      $$CompletionsTableAnnotationComposer,
      $$CompletionsTableCreateCompanionBuilder,
      $$CompletionsTableUpdateCompanionBuilder,
      (CompletionRow, $$CompletionsTableReferences),
      CompletionRow,
      PrefetchHooks Function({bool amalId, bool optionItemId})
    >;
typedef $$HiddenDaysTableCreateCompanionBuilder =
    HiddenDaysCompanion Function({
      required int amalId,
      required DateTime muhasabaDate,
      Value<int> rowid,
    });
typedef $$HiddenDaysTableUpdateCompanionBuilder =
    HiddenDaysCompanion Function({
      Value<int> amalId,
      Value<DateTime> muhasabaDate,
      Value<int> rowid,
    });

final class $$HiddenDaysTableReferences
    extends BaseReferences<_$AppDatabase, $HiddenDaysTable, HiddenDayRow> {
  $$HiddenDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AmalsTable _amalIdTable(_$AppDatabase db) => db.amals.createAlias(
    $_aliasNameGenerator(db.hiddenDays.amalId, db.amals.id),
  );

  $$AmalsTableProcessedTableManager get amalId {
    final $_column = $_itemColumn<int>('amal_id')!;

    final manager = $$AmalsTableTableManager(
      $_db,
      $_db.amals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_amalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HiddenDaysTableFilterComposer
    extends Composer<_$AppDatabase, $HiddenDaysTable> {
  $$HiddenDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => ColumnFilters(column),
  );

  $$AmalsTableFilterComposer get amalId {
    final $$AmalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableFilterComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HiddenDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $HiddenDaysTable> {
  $$HiddenDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$AmalsTableOrderingComposer get amalId {
    final $$AmalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableOrderingComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HiddenDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $HiddenDaysTable> {
  $$HiddenDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => column,
  );

  $$AmalsTableAnnotationComposer get amalId {
    final $$AmalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableAnnotationComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HiddenDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HiddenDaysTable,
          HiddenDayRow,
          $$HiddenDaysTableFilterComposer,
          $$HiddenDaysTableOrderingComposer,
          $$HiddenDaysTableAnnotationComposer,
          $$HiddenDaysTableCreateCompanionBuilder,
          $$HiddenDaysTableUpdateCompanionBuilder,
          (HiddenDayRow, $$HiddenDaysTableReferences),
          HiddenDayRow,
          PrefetchHooks Function({bool amalId})
        > {
  $$HiddenDaysTableTableManager(_$AppDatabase db, $HiddenDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HiddenDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HiddenDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HiddenDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> amalId = const Value.absent(),
                Value<DateTime> muhasabaDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HiddenDaysCompanion(
                amalId: amalId,
                muhasabaDate: muhasabaDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int amalId,
                required DateTime muhasabaDate,
                Value<int> rowid = const Value.absent(),
              }) => HiddenDaysCompanion.insert(
                amalId: amalId,
                muhasabaDate: muhasabaDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HiddenDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({amalId = false}) {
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
                    if (amalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.amalId,
                                referencedTable: $$HiddenDaysTableReferences
                                    ._amalIdTable(db),
                                referencedColumn: $$HiddenDaysTableReferences
                                    ._amalIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$HiddenDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HiddenDaysTable,
      HiddenDayRow,
      $$HiddenDaysTableFilterComposer,
      $$HiddenDaysTableOrderingComposer,
      $$HiddenDaysTableAnnotationComposer,
      $$HiddenDaysTableCreateCompanionBuilder,
      $$HiddenDaysTableUpdateCompanionBuilder,
      (HiddenDayRow, $$HiddenDaysTableReferences),
      HiddenDayRow,
      PrefetchHooks Function({bool amalId})
    >;
typedef $$SettingsKvTableCreateCompanionBuilder =
    SettingsKvCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SettingsKvTableUpdateCompanionBuilder =
    SettingsKvCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SettingsKvTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsKvTable> {
  $$SettingsKvTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsKvTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsKvTable> {
  $$SettingsKvTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsKvTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsKvTable> {
  $$SettingsKvTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsKvTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsKvTable,
          SettingRow,
          $$SettingsKvTableFilterComposer,
          $$SettingsKvTableOrderingComposer,
          $$SettingsKvTableAnnotationComposer,
          $$SettingsKvTableCreateCompanionBuilder,
          $$SettingsKvTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsKvTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsKvTableTableManager(_$AppDatabase db, $SettingsKvTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsKvTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsKvTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsKvTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsKvCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SettingsKvCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsKvTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsKvTable,
      SettingRow,
      $$SettingsKvTableFilterComposer,
      $$SettingsKvTableOrderingComposer,
      $$SettingsKvTableAnnotationComposer,
      $$SettingsKvTableCreateCompanionBuilder,
      $$SettingsKvTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsKvTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      required String name,
      Value<int> sortOrder,
      Value<String?> icon,
      Value<int> rowid,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<String> name,
      Value<int> sortOrder,
      Value<String?> icon,
      Value<int> rowid,
    });

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryRow,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (
            CategoryRow,
            BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>,
          ),
          CategoryRow,
          PrefetchHooks Function()
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                name: name,
                sortOrder: sortOrder,
                icon: icon,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String name,
                Value<int> sortOrder = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                name: name,
                sortOrder: sortOrder,
                icon: icon,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryRow,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (
        CategoryRow,
        BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow>,
      ),
      CategoryRow,
      PrefetchHooks Function()
    >;
typedef $$ChallengesTableCreateCompanionBuilder =
    ChallengesCompanion Function({
      Value<int> id,
      required String title,
      Value<String> icon,
      required ChallengeMode mode,
      required int target,
      Value<int> stepSize,
      Value<String?> unit,
      Value<String?> category,
      Value<String?> reminderTime,
      required DateTime startDate,
      Value<DateTime?> endExclusive,
      required ChallengeStatus status,
      Value<bool> expiryHandled,
      required DateTime createdAt,
      Value<DateTime?> completedAt,
      Value<int> sortOrder,
      Value<bool> completionSeen,
    });
typedef $$ChallengesTableUpdateCompanionBuilder =
    ChallengesCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> icon,
      Value<ChallengeMode> mode,
      Value<int> target,
      Value<int> stepSize,
      Value<String?> unit,
      Value<String?> category,
      Value<String?> reminderTime,
      Value<DateTime> startDate,
      Value<DateTime?> endExclusive,
      Value<ChallengeStatus> status,
      Value<bool> expiryHandled,
      Value<DateTime> createdAt,
      Value<DateTime?> completedAt,
      Value<int> sortOrder,
      Value<bool> completionSeen,
    });

final class $$ChallengesTableReferences
    extends BaseReferences<_$AppDatabase, $ChallengesTable, ChallengeRow> {
  $$ChallengesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ChallengeEntriesTable, List<ChallengeEntryRow>>
  _challengeEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.challengeEntries,
    aliasName: $_aliasNameGenerator(
      db.challenges.id,
      db.challengeEntries.challengeId,
    ),
  );

  $$ChallengeEntriesTableProcessedTableManager get challengeEntriesRefs {
    final manager = $$ChallengeEntriesTableTableManager(
      $_db,
      $_db.challengeEntries,
    ).filter((f) => f.challengeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _challengeEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExcuseChallengePausesTable,
    List<ExcuseChallengePauseRow>
  >
  _excuseChallengePausesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.excuseChallengePauses,
        aliasName: $_aliasNameGenerator(
          db.challenges.id,
          db.excuseChallengePauses.challengeId,
        ),
      );

  $$ExcuseChallengePausesTableProcessedTableManager
  get excuseChallengePausesRefs {
    final manager = $$ExcuseChallengePausesTableTableManager(
      $_db,
      $_db.excuseChallengePauses,
    ).filter((f) => f.challengeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _excuseChallengePausesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChallengesTableFilterComposer
    extends Composer<_$AppDatabase, $ChallengesTable> {
  $$ChallengesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ChallengeMode, ChallengeMode, int> get mode =>
      $composableBuilder(
        column: $table.mode,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepSize => $composableBuilder(
    column: $table.stepSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endExclusive => $composableBuilder(
    column: $table.endExclusive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ChallengeStatus, ChallengeStatus, int>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get expiryHandled => $composableBuilder(
    column: $table.expiryHandled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completionSeen => $composableBuilder(
    column: $table.completionSeen,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> challengeEntriesRefs(
    Expression<bool> Function($$ChallengeEntriesTableFilterComposer f) f,
  ) {
    final $$ChallengeEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeEntries,
      getReferencedColumn: (t) => t.challengeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengeEntriesTableFilterComposer(
            $db: $db,
            $table: $db.challengeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> excuseChallengePausesRefs(
    Expression<bool> Function($$ExcuseChallengePausesTableFilterComposer f) f,
  ) {
    final $$ExcuseChallengePausesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.excuseChallengePauses,
          getReferencedColumn: (t) => t.challengeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExcuseChallengePausesTableFilterComposer(
                $db: $db,
                $table: $db.excuseChallengePauses,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ChallengesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChallengesTable> {
  $$ChallengesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepSize => $composableBuilder(
    column: $table.stepSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endExclusive => $composableBuilder(
    column: $table.endExclusive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get expiryHandled => $composableBuilder(
    column: $table.expiryHandled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completionSeen => $composableBuilder(
    column: $table.completionSeen,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChallengesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChallengesTable> {
  $$ChallengesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ChallengeMode, int> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<int> get stepSize =>
      $composableBuilder(column: $table.stepSize, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endExclusive => $composableBuilder(
    column: $table.endExclusive,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ChallengeStatus, int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get expiryHandled => $composableBuilder(
    column: $table.expiryHandled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get completionSeen => $composableBuilder(
    column: $table.completionSeen,
    builder: (column) => column,
  );

  Expression<T> challengeEntriesRefs<T extends Object>(
    Expression<T> Function($$ChallengeEntriesTableAnnotationComposer a) f,
  ) {
    final $$ChallengeEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.challengeEntries,
      getReferencedColumn: (t) => t.challengeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengeEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.challengeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> excuseChallengePausesRefs<T extends Object>(
    Expression<T> Function($$ExcuseChallengePausesTableAnnotationComposer a) f,
  ) {
    final $$ExcuseChallengePausesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.excuseChallengePauses,
          getReferencedColumn: (t) => t.challengeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExcuseChallengePausesTableAnnotationComposer(
                $db: $db,
                $table: $db.excuseChallengePauses,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ChallengesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChallengesTable,
          ChallengeRow,
          $$ChallengesTableFilterComposer,
          $$ChallengesTableOrderingComposer,
          $$ChallengesTableAnnotationComposer,
          $$ChallengesTableCreateCompanionBuilder,
          $$ChallengesTableUpdateCompanionBuilder,
          (ChallengeRow, $$ChallengesTableReferences),
          ChallengeRow,
          PrefetchHooks Function({
            bool challengeEntriesRefs,
            bool excuseChallengePausesRefs,
          })
        > {
  $$ChallengesTableTableManager(_$AppDatabase db, $ChallengesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChallengesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChallengesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChallengesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<ChallengeMode> mode = const Value.absent(),
                Value<int> target = const Value.absent(),
                Value<int> stepSize = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endExclusive = const Value.absent(),
                Value<ChallengeStatus> status = const Value.absent(),
                Value<bool> expiryHandled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> completionSeen = const Value.absent(),
              }) => ChallengesCompanion(
                id: id,
                title: title,
                icon: icon,
                mode: mode,
                target: target,
                stepSize: stepSize,
                unit: unit,
                category: category,
                reminderTime: reminderTime,
                startDate: startDate,
                endExclusive: endExclusive,
                status: status,
                expiryHandled: expiryHandled,
                createdAt: createdAt,
                completedAt: completedAt,
                sortOrder: sortOrder,
                completionSeen: completionSeen,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String> icon = const Value.absent(),
                required ChallengeMode mode,
                required int target,
                Value<int> stepSize = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endExclusive = const Value.absent(),
                required ChallengeStatus status,
                Value<bool> expiryHandled = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> completionSeen = const Value.absent(),
              }) => ChallengesCompanion.insert(
                id: id,
                title: title,
                icon: icon,
                mode: mode,
                target: target,
                stepSize: stepSize,
                unit: unit,
                category: category,
                reminderTime: reminderTime,
                startDate: startDate,
                endExclusive: endExclusive,
                status: status,
                expiryHandled: expiryHandled,
                createdAt: createdAt,
                completedAt: completedAt,
                sortOrder: sortOrder,
                completionSeen: completionSeen,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChallengesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                challengeEntriesRefs = false,
                excuseChallengePausesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (challengeEntriesRefs) db.challengeEntries,
                    if (excuseChallengePausesRefs) db.excuseChallengePauses,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (challengeEntriesRefs)
                        await $_getPrefetchedData<
                          ChallengeRow,
                          $ChallengesTable,
                          ChallengeEntryRow
                        >(
                          currentTable: table,
                          referencedTable: $$ChallengesTableReferences
                              ._challengeEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChallengesTableReferences(
                                db,
                                table,
                                p0,
                              ).challengeEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.challengeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (excuseChallengePausesRefs)
                        await $_getPrefetchedData<
                          ChallengeRow,
                          $ChallengesTable,
                          ExcuseChallengePauseRow
                        >(
                          currentTable: table,
                          referencedTable: $$ChallengesTableReferences
                              ._excuseChallengePausesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChallengesTableReferences(
                                db,
                                table,
                                p0,
                              ).excuseChallengePausesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.challengeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChallengesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChallengesTable,
      ChallengeRow,
      $$ChallengesTableFilterComposer,
      $$ChallengesTableOrderingComposer,
      $$ChallengesTableAnnotationComposer,
      $$ChallengesTableCreateCompanionBuilder,
      $$ChallengesTableUpdateCompanionBuilder,
      (ChallengeRow, $$ChallengesTableReferences),
      ChallengeRow,
      PrefetchHooks Function({
        bool challengeEntriesRefs,
        bool excuseChallengePausesRefs,
      })
    >;
typedef $$ChallengeEntriesTableCreateCompanionBuilder =
    ChallengeEntriesCompanion Function({
      required int challengeId,
      required DateTime muhasabaDate,
      Value<int> amount,
      Value<int> rowid,
    });
typedef $$ChallengeEntriesTableUpdateCompanionBuilder =
    ChallengeEntriesCompanion Function({
      Value<int> challengeId,
      Value<DateTime> muhasabaDate,
      Value<int> amount,
      Value<int> rowid,
    });

final class $$ChallengeEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ChallengeEntriesTable,
          ChallengeEntryRow
        > {
  $$ChallengeEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ChallengesTable _challengeIdTable(_$AppDatabase db) =>
      db.challenges.createAlias(
        $_aliasNameGenerator(db.challengeEntries.challengeId, db.challenges.id),
      );

  $$ChallengesTableProcessedTableManager get challengeId {
    final $_column = $_itemColumn<int>('challenge_id')!;

    final manager = $$ChallengesTableTableManager(
      $_db,
      $_db.challenges,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_challengeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChallengeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ChallengeEntriesTable> {
  $$ChallengeEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  $$ChallengesTableFilterComposer get challengeId {
    final $$ChallengesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenges,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengesTableFilterComposer(
            $db: $db,
            $table: $db.challenges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChallengeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChallengeEntriesTable> {
  $$ChallengeEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChallengesTableOrderingComposer get challengeId {
    final $$ChallengesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenges,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengesTableOrderingComposer(
            $db: $db,
            $table: $db.challenges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChallengeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChallengeEntriesTable> {
  $$ChallengeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get muhasabaDate => $composableBuilder(
    column: $table.muhasabaDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$ChallengesTableAnnotationComposer get challengeId {
    final $$ChallengesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenges,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengesTableAnnotationComposer(
            $db: $db,
            $table: $db.challenges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChallengeEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChallengeEntriesTable,
          ChallengeEntryRow,
          $$ChallengeEntriesTableFilterComposer,
          $$ChallengeEntriesTableOrderingComposer,
          $$ChallengeEntriesTableAnnotationComposer,
          $$ChallengeEntriesTableCreateCompanionBuilder,
          $$ChallengeEntriesTableUpdateCompanionBuilder,
          (ChallengeEntryRow, $$ChallengeEntriesTableReferences),
          ChallengeEntryRow,
          PrefetchHooks Function({bool challengeId})
        > {
  $$ChallengeEntriesTableTableManager(
    _$AppDatabase db,
    $ChallengeEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChallengeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChallengeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChallengeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> challengeId = const Value.absent(),
                Value<DateTime> muhasabaDate = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChallengeEntriesCompanion(
                challengeId: challengeId,
                muhasabaDate: muhasabaDate,
                amount: amount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int challengeId,
                required DateTime muhasabaDate,
                Value<int> amount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChallengeEntriesCompanion.insert(
                challengeId: challengeId,
                muhasabaDate: muhasabaDate,
                amount: amount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChallengeEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({challengeId = false}) {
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
                    if (challengeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.challengeId,
                                referencedTable:
                                    $$ChallengeEntriesTableReferences
                                        ._challengeIdTable(db),
                                referencedColumn:
                                    $$ChallengeEntriesTableReferences
                                        ._challengeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ChallengeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChallengeEntriesTable,
      ChallengeEntryRow,
      $$ChallengeEntriesTableFilterComposer,
      $$ChallengeEntriesTableOrderingComposer,
      $$ChallengeEntriesTableAnnotationComposer,
      $$ChallengeEntriesTableCreateCompanionBuilder,
      $$ChallengeEntriesTableUpdateCompanionBuilder,
      (ChallengeEntryRow, $$ChallengeEntriesTableReferences),
      ChallengeEntryRow,
      PrefetchHooks Function({bool challengeId})
    >;
typedef $$ExcuseReasonsTableCreateCompanionBuilder =
    ExcuseReasonsCompanion Function({
      Value<int> id,
      Value<String?> builtinKey,
      Value<String?> name,
      required String icon,
      Value<bool> hidden,
      Value<int> sortOrder,
      required DateTime createdAt,
      Value<DateTime?> deletedAt,
    });
typedef $$ExcuseReasonsTableUpdateCompanionBuilder =
    ExcuseReasonsCompanion Function({
      Value<int> id,
      Value<String?> builtinKey,
      Value<String?> name,
      Value<String> icon,
      Value<bool> hidden,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime?> deletedAt,
    });

final class $$ExcuseReasonsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ExcuseReasonsTable, ExcuseReasonRow> {
  $$ExcuseReasonsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ExcuseAmalPausesTable, List<ExcuseAmalPauseRow>>
  _excuseAmalPausesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.excuseAmalPauses,
    aliasName: $_aliasNameGenerator(
      db.excuseReasons.id,
      db.excuseAmalPauses.reasonId,
    ),
  );

  $$ExcuseAmalPausesTableProcessedTableManager get excuseAmalPausesRefs {
    final manager = $$ExcuseAmalPausesTableTableManager(
      $_db,
      $_db.excuseAmalPauses,
    ).filter((f) => f.reasonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _excuseAmalPausesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExcuseChallengePausesTable,
    List<ExcuseChallengePauseRow>
  >
  _excuseChallengePausesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.excuseChallengePauses,
        aliasName: $_aliasNameGenerator(
          db.excuseReasons.id,
          db.excuseChallengePauses.reasonId,
        ),
      );

  $$ExcuseChallengePausesTableProcessedTableManager
  get excuseChallengePausesRefs {
    final manager = $$ExcuseChallengePausesTableTableManager(
      $_db,
      $_db.excuseChallengePauses,
    ).filter((f) => f.reasonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _excuseChallengePausesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExcusedSpansTable, List<ExcusedSpanRow>>
  _excusedSpansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.excusedSpans,
    aliasName: $_aliasNameGenerator(
      db.excuseReasons.id,
      db.excusedSpans.reasonId,
    ),
  );

  $$ExcusedSpansTableProcessedTableManager get excusedSpansRefs {
    final manager = $$ExcusedSpansTableTableManager(
      $_db,
      $_db.excusedSpans,
    ).filter((f) => f.reasonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_excusedSpansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExcuseReasonsTableFilterComposer
    extends Composer<_$AppDatabase, $ExcuseReasonsTable> {
  $$ExcuseReasonsTableFilterComposer({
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

  ColumnFilters<String> get builtinKey => $composableBuilder(
    column: $table.builtinKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hidden => $composableBuilder(
    column: $table.hidden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> excuseAmalPausesRefs(
    Expression<bool> Function($$ExcuseAmalPausesTableFilterComposer f) f,
  ) {
    final $$ExcuseAmalPausesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excuseAmalPauses,
      getReferencedColumn: (t) => t.reasonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseAmalPausesTableFilterComposer(
            $db: $db,
            $table: $db.excuseAmalPauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> excuseChallengePausesRefs(
    Expression<bool> Function($$ExcuseChallengePausesTableFilterComposer f) f,
  ) {
    final $$ExcuseChallengePausesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.excuseChallengePauses,
          getReferencedColumn: (t) => t.reasonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExcuseChallengePausesTableFilterComposer(
                $db: $db,
                $table: $db.excuseChallengePauses,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> excusedSpansRefs(
    Expression<bool> Function($$ExcusedSpansTableFilterComposer f) f,
  ) {
    final $$ExcusedSpansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excusedSpans,
      getReferencedColumn: (t) => t.reasonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpansTableFilterComposer(
            $db: $db,
            $table: $db.excusedSpans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExcuseReasonsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExcuseReasonsTable> {
  $$ExcuseReasonsTableOrderingComposer({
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

  ColumnOrderings<String> get builtinKey => $composableBuilder(
    column: $table.builtinKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hidden => $composableBuilder(
    column: $table.hidden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExcuseReasonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExcuseReasonsTable> {
  $$ExcuseReasonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get builtinKey => $composableBuilder(
    column: $table.builtinKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<bool> get hidden =>
      $composableBuilder(column: $table.hidden, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> excuseAmalPausesRefs<T extends Object>(
    Expression<T> Function($$ExcuseAmalPausesTableAnnotationComposer a) f,
  ) {
    final $$ExcuseAmalPausesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excuseAmalPauses,
      getReferencedColumn: (t) => t.reasonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseAmalPausesTableAnnotationComposer(
            $db: $db,
            $table: $db.excuseAmalPauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> excuseChallengePausesRefs<T extends Object>(
    Expression<T> Function($$ExcuseChallengePausesTableAnnotationComposer a) f,
  ) {
    final $$ExcuseChallengePausesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.excuseChallengePauses,
          getReferencedColumn: (t) => t.reasonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExcuseChallengePausesTableAnnotationComposer(
                $db: $db,
                $table: $db.excuseChallengePauses,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> excusedSpansRefs<T extends Object>(
    Expression<T> Function($$ExcusedSpansTableAnnotationComposer a) f,
  ) {
    final $$ExcusedSpansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excusedSpans,
      getReferencedColumn: (t) => t.reasonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpansTableAnnotationComposer(
            $db: $db,
            $table: $db.excusedSpans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExcuseReasonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExcuseReasonsTable,
          ExcuseReasonRow,
          $$ExcuseReasonsTableFilterComposer,
          $$ExcuseReasonsTableOrderingComposer,
          $$ExcuseReasonsTableAnnotationComposer,
          $$ExcuseReasonsTableCreateCompanionBuilder,
          $$ExcuseReasonsTableUpdateCompanionBuilder,
          (ExcuseReasonRow, $$ExcuseReasonsTableReferences),
          ExcuseReasonRow,
          PrefetchHooks Function({
            bool excuseAmalPausesRefs,
            bool excuseChallengePausesRefs,
            bool excusedSpansRefs,
          })
        > {
  $$ExcuseReasonsTableTableManager(_$AppDatabase db, $ExcuseReasonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExcuseReasonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExcuseReasonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExcuseReasonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> builtinKey = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<bool> hidden = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
              }) => ExcuseReasonsCompanion(
                id: id,
                builtinKey: builtinKey,
                name: name,
                icon: icon,
                hidden: hidden,
                sortOrder: sortOrder,
                createdAt: createdAt,
                deletedAt: deletedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> builtinKey = const Value.absent(),
                Value<String?> name = const Value.absent(),
                required String icon,
                Value<bool> hidden = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> deletedAt = const Value.absent(),
              }) => ExcuseReasonsCompanion.insert(
                id: id,
                builtinKey: builtinKey,
                name: name,
                icon: icon,
                hidden: hidden,
                sortOrder: sortOrder,
                createdAt: createdAt,
                deletedAt: deletedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExcuseReasonsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                excuseAmalPausesRefs = false,
                excuseChallengePausesRefs = false,
                excusedSpansRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (excuseAmalPausesRefs) db.excuseAmalPauses,
                    if (excuseChallengePausesRefs) db.excuseChallengePauses,
                    if (excusedSpansRefs) db.excusedSpans,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (excuseAmalPausesRefs)
                        await $_getPrefetchedData<
                          ExcuseReasonRow,
                          $ExcuseReasonsTable,
                          ExcuseAmalPauseRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExcuseReasonsTableReferences
                              ._excuseAmalPausesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExcuseReasonsTableReferences(
                                db,
                                table,
                                p0,
                              ).excuseAmalPausesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.reasonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (excuseChallengePausesRefs)
                        await $_getPrefetchedData<
                          ExcuseReasonRow,
                          $ExcuseReasonsTable,
                          ExcuseChallengePauseRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExcuseReasonsTableReferences
                              ._excuseChallengePausesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExcuseReasonsTableReferences(
                                db,
                                table,
                                p0,
                              ).excuseChallengePausesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.reasonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (excusedSpansRefs)
                        await $_getPrefetchedData<
                          ExcuseReasonRow,
                          $ExcuseReasonsTable,
                          ExcusedSpanRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExcuseReasonsTableReferences
                              ._excusedSpansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExcuseReasonsTableReferences(
                                db,
                                table,
                                p0,
                              ).excusedSpansRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.reasonId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExcuseReasonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExcuseReasonsTable,
      ExcuseReasonRow,
      $$ExcuseReasonsTableFilterComposer,
      $$ExcuseReasonsTableOrderingComposer,
      $$ExcuseReasonsTableAnnotationComposer,
      $$ExcuseReasonsTableCreateCompanionBuilder,
      $$ExcuseReasonsTableUpdateCompanionBuilder,
      (ExcuseReasonRow, $$ExcuseReasonsTableReferences),
      ExcuseReasonRow,
      PrefetchHooks Function({
        bool excuseAmalPausesRefs,
        bool excuseChallengePausesRefs,
        bool excusedSpansRefs,
      })
    >;
typedef $$ExcuseAmalPausesTableCreateCompanionBuilder =
    ExcuseAmalPausesCompanion Function({
      required int reasonId,
      required int amalId,
      Value<int> rowid,
    });
typedef $$ExcuseAmalPausesTableUpdateCompanionBuilder =
    ExcuseAmalPausesCompanion Function({
      Value<int> reasonId,
      Value<int> amalId,
      Value<int> rowid,
    });

final class $$ExcuseAmalPausesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExcuseAmalPausesTable,
          ExcuseAmalPauseRow
        > {
  $$ExcuseAmalPausesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExcuseReasonsTable _reasonIdTable(_$AppDatabase db) =>
      db.excuseReasons.createAlias(
        $_aliasNameGenerator(db.excuseAmalPauses.reasonId, db.excuseReasons.id),
      );

  $$ExcuseReasonsTableProcessedTableManager get reasonId {
    final $_column = $_itemColumn<int>('reason_id')!;

    final manager = $$ExcuseReasonsTableTableManager(
      $_db,
      $_db.excuseReasons,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reasonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AmalsTable _amalIdTable(_$AppDatabase db) => db.amals.createAlias(
    $_aliasNameGenerator(db.excuseAmalPauses.amalId, db.amals.id),
  );

  $$AmalsTableProcessedTableManager get amalId {
    final $_column = $_itemColumn<int>('amal_id')!;

    final manager = $$AmalsTableTableManager(
      $_db,
      $_db.amals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_amalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExcuseAmalPausesTableFilterComposer
    extends Composer<_$AppDatabase, $ExcuseAmalPausesTable> {
  $$ExcuseAmalPausesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcuseReasonsTableFilterComposer get reasonId {
    final $$ExcuseReasonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableFilterComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AmalsTableFilterComposer get amalId {
    final $$AmalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableFilterComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcuseAmalPausesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExcuseAmalPausesTable> {
  $$ExcuseAmalPausesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcuseReasonsTableOrderingComposer get reasonId {
    final $$ExcuseReasonsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableOrderingComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AmalsTableOrderingComposer get amalId {
    final $$AmalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableOrderingComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcuseAmalPausesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExcuseAmalPausesTable> {
  $$ExcuseAmalPausesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcuseReasonsTableAnnotationComposer get reasonId {
    final $$ExcuseReasonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableAnnotationComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AmalsTableAnnotationComposer get amalId {
    final $$AmalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableAnnotationComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcuseAmalPausesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExcuseAmalPausesTable,
          ExcuseAmalPauseRow,
          $$ExcuseAmalPausesTableFilterComposer,
          $$ExcuseAmalPausesTableOrderingComposer,
          $$ExcuseAmalPausesTableAnnotationComposer,
          $$ExcuseAmalPausesTableCreateCompanionBuilder,
          $$ExcuseAmalPausesTableUpdateCompanionBuilder,
          (ExcuseAmalPauseRow, $$ExcuseAmalPausesTableReferences),
          ExcuseAmalPauseRow,
          PrefetchHooks Function({bool reasonId, bool amalId})
        > {
  $$ExcuseAmalPausesTableTableManager(
    _$AppDatabase db,
    $ExcuseAmalPausesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExcuseAmalPausesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExcuseAmalPausesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExcuseAmalPausesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> reasonId = const Value.absent(),
                Value<int> amalId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExcuseAmalPausesCompanion(
                reasonId: reasonId,
                amalId: amalId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int reasonId,
                required int amalId,
                Value<int> rowid = const Value.absent(),
              }) => ExcuseAmalPausesCompanion.insert(
                reasonId: reasonId,
                amalId: amalId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExcuseAmalPausesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reasonId = false, amalId = false}) {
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
                    if (reasonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.reasonId,
                                referencedTable:
                                    $$ExcuseAmalPausesTableReferences
                                        ._reasonIdTable(db),
                                referencedColumn:
                                    $$ExcuseAmalPausesTableReferences
                                        ._reasonIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (amalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.amalId,
                                referencedTable:
                                    $$ExcuseAmalPausesTableReferences
                                        ._amalIdTable(db),
                                referencedColumn:
                                    $$ExcuseAmalPausesTableReferences
                                        ._amalIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ExcuseAmalPausesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExcuseAmalPausesTable,
      ExcuseAmalPauseRow,
      $$ExcuseAmalPausesTableFilterComposer,
      $$ExcuseAmalPausesTableOrderingComposer,
      $$ExcuseAmalPausesTableAnnotationComposer,
      $$ExcuseAmalPausesTableCreateCompanionBuilder,
      $$ExcuseAmalPausesTableUpdateCompanionBuilder,
      (ExcuseAmalPauseRow, $$ExcuseAmalPausesTableReferences),
      ExcuseAmalPauseRow,
      PrefetchHooks Function({bool reasonId, bool amalId})
    >;
typedef $$ExcuseChallengePausesTableCreateCompanionBuilder =
    ExcuseChallengePausesCompanion Function({
      required int reasonId,
      required int challengeId,
      Value<int> rowid,
    });
typedef $$ExcuseChallengePausesTableUpdateCompanionBuilder =
    ExcuseChallengePausesCompanion Function({
      Value<int> reasonId,
      Value<int> challengeId,
      Value<int> rowid,
    });

final class $$ExcuseChallengePausesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExcuseChallengePausesTable,
          ExcuseChallengePauseRow
        > {
  $$ExcuseChallengePausesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExcuseReasonsTable _reasonIdTable(_$AppDatabase db) =>
      db.excuseReasons.createAlias(
        $_aliasNameGenerator(
          db.excuseChallengePauses.reasonId,
          db.excuseReasons.id,
        ),
      );

  $$ExcuseReasonsTableProcessedTableManager get reasonId {
    final $_column = $_itemColumn<int>('reason_id')!;

    final manager = $$ExcuseReasonsTableTableManager(
      $_db,
      $_db.excuseReasons,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reasonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ChallengesTable _challengeIdTable(_$AppDatabase db) =>
      db.challenges.createAlias(
        $_aliasNameGenerator(
          db.excuseChallengePauses.challengeId,
          db.challenges.id,
        ),
      );

  $$ChallengesTableProcessedTableManager get challengeId {
    final $_column = $_itemColumn<int>('challenge_id')!;

    final manager = $$ChallengesTableTableManager(
      $_db,
      $_db.challenges,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_challengeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExcuseChallengePausesTableFilterComposer
    extends Composer<_$AppDatabase, $ExcuseChallengePausesTable> {
  $$ExcuseChallengePausesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcuseReasonsTableFilterComposer get reasonId {
    final $$ExcuseReasonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableFilterComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChallengesTableFilterComposer get challengeId {
    final $$ChallengesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenges,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengesTableFilterComposer(
            $db: $db,
            $table: $db.challenges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcuseChallengePausesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExcuseChallengePausesTable> {
  $$ExcuseChallengePausesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcuseReasonsTableOrderingComposer get reasonId {
    final $$ExcuseReasonsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableOrderingComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChallengesTableOrderingComposer get challengeId {
    final $$ChallengesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenges,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengesTableOrderingComposer(
            $db: $db,
            $table: $db.challenges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcuseChallengePausesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExcuseChallengePausesTable> {
  $$ExcuseChallengePausesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcuseReasonsTableAnnotationComposer get reasonId {
    final $$ExcuseReasonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableAnnotationComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChallengesTableAnnotationComposer get challengeId {
    final $$ChallengesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.challengeId,
      referencedTable: $db.challenges,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChallengesTableAnnotationComposer(
            $db: $db,
            $table: $db.challenges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcuseChallengePausesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExcuseChallengePausesTable,
          ExcuseChallengePauseRow,
          $$ExcuseChallengePausesTableFilterComposer,
          $$ExcuseChallengePausesTableOrderingComposer,
          $$ExcuseChallengePausesTableAnnotationComposer,
          $$ExcuseChallengePausesTableCreateCompanionBuilder,
          $$ExcuseChallengePausesTableUpdateCompanionBuilder,
          (ExcuseChallengePauseRow, $$ExcuseChallengePausesTableReferences),
          ExcuseChallengePauseRow,
          PrefetchHooks Function({bool reasonId, bool challengeId})
        > {
  $$ExcuseChallengePausesTableTableManager(
    _$AppDatabase db,
    $ExcuseChallengePausesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExcuseChallengePausesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExcuseChallengePausesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExcuseChallengePausesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> reasonId = const Value.absent(),
                Value<int> challengeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExcuseChallengePausesCompanion(
                reasonId: reasonId,
                challengeId: challengeId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int reasonId,
                required int challengeId,
                Value<int> rowid = const Value.absent(),
              }) => ExcuseChallengePausesCompanion.insert(
                reasonId: reasonId,
                challengeId: challengeId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExcuseChallengePausesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reasonId = false, challengeId = false}) {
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
                    if (reasonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.reasonId,
                                referencedTable:
                                    $$ExcuseChallengePausesTableReferences
                                        ._reasonIdTable(db),
                                referencedColumn:
                                    $$ExcuseChallengePausesTableReferences
                                        ._reasonIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (challengeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.challengeId,
                                referencedTable:
                                    $$ExcuseChallengePausesTableReferences
                                        ._challengeIdTable(db),
                                referencedColumn:
                                    $$ExcuseChallengePausesTableReferences
                                        ._challengeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ExcuseChallengePausesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExcuseChallengePausesTable,
      ExcuseChallengePauseRow,
      $$ExcuseChallengePausesTableFilterComposer,
      $$ExcuseChallengePausesTableOrderingComposer,
      $$ExcuseChallengePausesTableAnnotationComposer,
      $$ExcuseChallengePausesTableCreateCompanionBuilder,
      $$ExcuseChallengePausesTableUpdateCompanionBuilder,
      (ExcuseChallengePauseRow, $$ExcuseChallengePausesTableReferences),
      ExcuseChallengePauseRow,
      PrefetchHooks Function({bool reasonId, bool challengeId})
    >;
typedef $$ExcusedSpansTableCreateCompanionBuilder =
    ExcusedSpansCompanion Function({
      Value<int> id,
      required int reasonId,
      required DateTime firstDay,
      Value<DateTime?> lastDay,
      required DateTime createdAt,
    });
typedef $$ExcusedSpansTableUpdateCompanionBuilder =
    ExcusedSpansCompanion Function({
      Value<int> id,
      Value<int> reasonId,
      Value<DateTime> firstDay,
      Value<DateTime?> lastDay,
      Value<DateTime> createdAt,
    });

final class $$ExcusedSpansTableReferences
    extends BaseReferences<_$AppDatabase, $ExcusedSpansTable, ExcusedSpanRow> {
  $$ExcusedSpansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExcuseReasonsTable _reasonIdTable(_$AppDatabase db) =>
      db.excuseReasons.createAlias(
        $_aliasNameGenerator(db.excusedSpans.reasonId, db.excuseReasons.id),
      );

  $$ExcuseReasonsTableProcessedTableManager get reasonId {
    final $_column = $_itemColumn<int>('reason_id')!;

    final manager = $$ExcuseReasonsTableTableManager(
      $_db,
      $_db.excuseReasons,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reasonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ExcusedSpanLastDayTable,
    List<ExcusedSpanLastDayRow>
  >
  _excusedSpanLastDayRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.excusedSpanLastDay,
        aliasName: $_aliasNameGenerator(
          db.excusedSpans.id,
          db.excusedSpanLastDay.spanId,
        ),
      );

  $$ExcusedSpanLastDayTableProcessedTableManager get excusedSpanLastDayRefs {
    final manager = $$ExcusedSpanLastDayTableTableManager(
      $_db,
      $_db.excusedSpanLastDay,
    ).filter((f) => f.spanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _excusedSpanLastDayRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExcusedSpansTableFilterComposer
    extends Composer<_$AppDatabase, $ExcusedSpansTable> {
  $$ExcusedSpansTableFilterComposer({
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

  ColumnFilters<DateTime> get firstDay => $composableBuilder(
    column: $table.firstDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDay => $composableBuilder(
    column: $table.lastDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ExcuseReasonsTableFilterComposer get reasonId {
    final $$ExcuseReasonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableFilterComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> excusedSpanLastDayRefs(
    Expression<bool> Function($$ExcusedSpanLastDayTableFilterComposer f) f,
  ) {
    final $$ExcusedSpanLastDayTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.excusedSpanLastDay,
      getReferencedColumn: (t) => t.spanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpanLastDayTableFilterComposer(
            $db: $db,
            $table: $db.excusedSpanLastDay,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExcusedSpansTableOrderingComposer
    extends Composer<_$AppDatabase, $ExcusedSpansTable> {
  $$ExcusedSpansTableOrderingComposer({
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

  ColumnOrderings<DateTime> get firstDay => $composableBuilder(
    column: $table.firstDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDay => $composableBuilder(
    column: $table.lastDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExcuseReasonsTableOrderingComposer get reasonId {
    final $$ExcuseReasonsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableOrderingComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcusedSpansTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExcusedSpansTable> {
  $$ExcusedSpansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get firstDay =>
      $composableBuilder(column: $table.firstDay, builder: (column) => column);

  GeneratedColumn<DateTime> get lastDay =>
      $composableBuilder(column: $table.lastDay, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ExcuseReasonsTableAnnotationComposer get reasonId {
    final $$ExcuseReasonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reasonId,
      referencedTable: $db.excuseReasons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcuseReasonsTableAnnotationComposer(
            $db: $db,
            $table: $db.excuseReasons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> excusedSpanLastDayRefs<T extends Object>(
    Expression<T> Function($$ExcusedSpanLastDayTableAnnotationComposer a) f,
  ) {
    final $$ExcusedSpanLastDayTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.excusedSpanLastDay,
          getReferencedColumn: (t) => t.spanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExcusedSpanLastDayTableAnnotationComposer(
                $db: $db,
                $table: $db.excusedSpanLastDay,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExcusedSpansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExcusedSpansTable,
          ExcusedSpanRow,
          $$ExcusedSpansTableFilterComposer,
          $$ExcusedSpansTableOrderingComposer,
          $$ExcusedSpansTableAnnotationComposer,
          $$ExcusedSpansTableCreateCompanionBuilder,
          $$ExcusedSpansTableUpdateCompanionBuilder,
          (ExcusedSpanRow, $$ExcusedSpansTableReferences),
          ExcusedSpanRow,
          PrefetchHooks Function({bool reasonId, bool excusedSpanLastDayRefs})
        > {
  $$ExcusedSpansTableTableManager(_$AppDatabase db, $ExcusedSpansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExcusedSpansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExcusedSpansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExcusedSpansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> reasonId = const Value.absent(),
                Value<DateTime> firstDay = const Value.absent(),
                Value<DateTime?> lastDay = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExcusedSpansCompanion(
                id: id,
                reasonId: reasonId,
                firstDay: firstDay,
                lastDay: lastDay,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int reasonId,
                required DateTime firstDay,
                Value<DateTime?> lastDay = const Value.absent(),
                required DateTime createdAt,
              }) => ExcusedSpansCompanion.insert(
                id: id,
                reasonId: reasonId,
                firstDay: firstDay,
                lastDay: lastDay,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExcusedSpansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({reasonId = false, excusedSpanLastDayRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (excusedSpanLastDayRefs) db.excusedSpanLastDay,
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
                        if (reasonId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.reasonId,
                                    referencedTable:
                                        $$ExcusedSpansTableReferences
                                            ._reasonIdTable(db),
                                    referencedColumn:
                                        $$ExcusedSpansTableReferences
                                            ._reasonIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (excusedSpanLastDayRefs)
                        await $_getPrefetchedData<
                          ExcusedSpanRow,
                          $ExcusedSpansTable,
                          ExcusedSpanLastDayRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExcusedSpansTableReferences
                              ._excusedSpanLastDayRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExcusedSpansTableReferences(
                                db,
                                table,
                                p0,
                              ).excusedSpanLastDayRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.spanId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExcusedSpansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExcusedSpansTable,
      ExcusedSpanRow,
      $$ExcusedSpansTableFilterComposer,
      $$ExcusedSpansTableOrderingComposer,
      $$ExcusedSpansTableAnnotationComposer,
      $$ExcusedSpansTableCreateCompanionBuilder,
      $$ExcusedSpansTableUpdateCompanionBuilder,
      (ExcusedSpanRow, $$ExcusedSpansTableReferences),
      ExcusedSpanRow,
      PrefetchHooks Function({bool reasonId, bool excusedSpanLastDayRefs})
    >;
typedef $$ExcusedSpanLastDayTableCreateCompanionBuilder =
    ExcusedSpanLastDayCompanion Function({
      required int spanId,
      required int amalId,
      Value<int> rowid,
    });
typedef $$ExcusedSpanLastDayTableUpdateCompanionBuilder =
    ExcusedSpanLastDayCompanion Function({
      Value<int> spanId,
      Value<int> amalId,
      Value<int> rowid,
    });

final class $$ExcusedSpanLastDayTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExcusedSpanLastDayTable,
          ExcusedSpanLastDayRow
        > {
  $$ExcusedSpanLastDayTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExcusedSpansTable _spanIdTable(_$AppDatabase db) =>
      db.excusedSpans.createAlias(
        $_aliasNameGenerator(db.excusedSpanLastDay.spanId, db.excusedSpans.id),
      );

  $$ExcusedSpansTableProcessedTableManager get spanId {
    final $_column = $_itemColumn<int>('span_id')!;

    final manager = $$ExcusedSpansTableTableManager(
      $_db,
      $_db.excusedSpans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_spanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AmalsTable _amalIdTable(_$AppDatabase db) => db.amals.createAlias(
    $_aliasNameGenerator(db.excusedSpanLastDay.amalId, db.amals.id),
  );

  $$AmalsTableProcessedTableManager get amalId {
    final $_column = $_itemColumn<int>('amal_id')!;

    final manager = $$AmalsTableTableManager(
      $_db,
      $_db.amals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_amalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExcusedSpanLastDayTableFilterComposer
    extends Composer<_$AppDatabase, $ExcusedSpanLastDayTable> {
  $$ExcusedSpanLastDayTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcusedSpansTableFilterComposer get spanId {
    final $$ExcusedSpansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.spanId,
      referencedTable: $db.excusedSpans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpansTableFilterComposer(
            $db: $db,
            $table: $db.excusedSpans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AmalsTableFilterComposer get amalId {
    final $$AmalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableFilterComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcusedSpanLastDayTableOrderingComposer
    extends Composer<_$AppDatabase, $ExcusedSpanLastDayTable> {
  $$ExcusedSpanLastDayTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcusedSpansTableOrderingComposer get spanId {
    final $$ExcusedSpansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.spanId,
      referencedTable: $db.excusedSpans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpansTableOrderingComposer(
            $db: $db,
            $table: $db.excusedSpans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AmalsTableOrderingComposer get amalId {
    final $$AmalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableOrderingComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcusedSpanLastDayTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExcusedSpanLastDayTable> {
  $$ExcusedSpanLastDayTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExcusedSpansTableAnnotationComposer get spanId {
    final $$ExcusedSpansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.spanId,
      referencedTable: $db.excusedSpans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExcusedSpansTableAnnotationComposer(
            $db: $db,
            $table: $db.excusedSpans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AmalsTableAnnotationComposer get amalId {
    final $$AmalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.amalId,
      referencedTable: $db.amals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AmalsTableAnnotationComposer(
            $db: $db,
            $table: $db.amals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExcusedSpanLastDayTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExcusedSpanLastDayTable,
          ExcusedSpanLastDayRow,
          $$ExcusedSpanLastDayTableFilterComposer,
          $$ExcusedSpanLastDayTableOrderingComposer,
          $$ExcusedSpanLastDayTableAnnotationComposer,
          $$ExcusedSpanLastDayTableCreateCompanionBuilder,
          $$ExcusedSpanLastDayTableUpdateCompanionBuilder,
          (ExcusedSpanLastDayRow, $$ExcusedSpanLastDayTableReferences),
          ExcusedSpanLastDayRow,
          PrefetchHooks Function({bool spanId, bool amalId})
        > {
  $$ExcusedSpanLastDayTableTableManager(
    _$AppDatabase db,
    $ExcusedSpanLastDayTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExcusedSpanLastDayTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExcusedSpanLastDayTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExcusedSpanLastDayTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> spanId = const Value.absent(),
                Value<int> amalId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExcusedSpanLastDayCompanion(
                spanId: spanId,
                amalId: amalId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int spanId,
                required int amalId,
                Value<int> rowid = const Value.absent(),
              }) => ExcusedSpanLastDayCompanion.insert(
                spanId: spanId,
                amalId: amalId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExcusedSpanLastDayTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({spanId = false, amalId = false}) {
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
                    if (spanId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.spanId,
                                referencedTable:
                                    $$ExcusedSpanLastDayTableReferences
                                        ._spanIdTable(db),
                                referencedColumn:
                                    $$ExcusedSpanLastDayTableReferences
                                        ._spanIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (amalId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.amalId,
                                referencedTable:
                                    $$ExcusedSpanLastDayTableReferences
                                        ._amalIdTable(db),
                                referencedColumn:
                                    $$ExcusedSpanLastDayTableReferences
                                        ._amalIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ExcusedSpanLastDayTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExcusedSpanLastDayTable,
      ExcusedSpanLastDayRow,
      $$ExcusedSpanLastDayTableFilterComposer,
      $$ExcusedSpanLastDayTableOrderingComposer,
      $$ExcusedSpanLastDayTableAnnotationComposer,
      $$ExcusedSpanLastDayTableCreateCompanionBuilder,
      $$ExcusedSpanLastDayTableUpdateCompanionBuilder,
      (ExcusedSpanLastDayRow, $$ExcusedSpanLastDayTableReferences),
      ExcusedSpanLastDayRow,
      PrefetchHooks Function({bool spanId, bool amalId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$OptionSetsTableTableManager get optionSets =>
      $$OptionSetsTableTableManager(_db, _db.optionSets);
  $$AmalsTableTableManager get amals =>
      $$AmalsTableTableManager(_db, _db.amals);
  $$OptionSetItemsTableTableManager get optionSetItems =>
      $$OptionSetItemsTableTableManager(_db, _db.optionSetItems);
  $$CompletionsTableTableManager get completions =>
      $$CompletionsTableTableManager(_db, _db.completions);
  $$HiddenDaysTableTableManager get hiddenDays =>
      $$HiddenDaysTableTableManager(_db, _db.hiddenDays);
  $$SettingsKvTableTableManager get settingsKv =>
      $$SettingsKvTableTableManager(_db, _db.settingsKv);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$ChallengesTableTableManager get challenges =>
      $$ChallengesTableTableManager(_db, _db.challenges);
  $$ChallengeEntriesTableTableManager get challengeEntries =>
      $$ChallengeEntriesTableTableManager(_db, _db.challengeEntries);
  $$ExcuseReasonsTableTableManager get excuseReasons =>
      $$ExcuseReasonsTableTableManager(_db, _db.excuseReasons);
  $$ExcuseAmalPausesTableTableManager get excuseAmalPauses =>
      $$ExcuseAmalPausesTableTableManager(_db, _db.excuseAmalPauses);
  $$ExcuseChallengePausesTableTableManager get excuseChallengePauses =>
      $$ExcuseChallengePausesTableTableManager(_db, _db.excuseChallengePauses);
  $$ExcusedSpansTableTableManager get excusedSpans =>
      $$ExcusedSpansTableTableManager(_db, _db.excusedSpans);
  $$ExcusedSpanLastDayTableTableManager get excusedSpanLastDay =>
      $$ExcusedSpanLastDayTableTableManager(_db, _db.excusedSpanLastDay);
}
