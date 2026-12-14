// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClinicalSystemsTable extends ClinicalSystems
    with TableInfo<$ClinicalSystemsTable, ClinicalSystemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClinicalSystemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, summary, iconKey, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clinical_systems';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClinicalSystemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClinicalSystemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClinicalSystemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ClinicalSystemsTable createAlias(String alias) {
    return $ClinicalSystemsTable(attachedDatabase, alias);
  }
}

class ClinicalSystemRow extends DataClass
    implements Insertable<ClinicalSystemRow> {
  final String id;
  final String name;
  final String summary;
  final String iconKey;
  final int sortOrder;
  const ClinicalSystemRow({
    required this.id,
    required this.name,
    required this.summary,
    required this.iconKey,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['summary'] = Variable<String>(summary);
    map['icon_key'] = Variable<String>(iconKey);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ClinicalSystemsCompanion toCompanion(bool nullToAbsent) {
    return ClinicalSystemsCompanion(
      id: Value(id),
      name: Value(name),
      summary: Value(summary),
      iconKey: Value(iconKey),
      sortOrder: Value(sortOrder),
    );
  }

  factory ClinicalSystemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClinicalSystemRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      summary: serializer.fromJson<String>(json['summary']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'summary': serializer.toJson<String>(summary),
      'iconKey': serializer.toJson<String>(iconKey),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ClinicalSystemRow copyWith({
    String? id,
    String? name,
    String? summary,
    String? iconKey,
    int? sortOrder,
  }) => ClinicalSystemRow(
    id: id ?? this.id,
    name: name ?? this.name,
    summary: summary ?? this.summary,
    iconKey: iconKey ?? this.iconKey,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ClinicalSystemRow copyWithCompanion(ClinicalSystemsCompanion data) {
    return ClinicalSystemRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      summary: data.summary.present ? data.summary.value : this.summary,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalSystemRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('summary: $summary, ')
          ..write('iconKey: $iconKey, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, summary, iconKey, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClinicalSystemRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.summary == this.summary &&
          other.iconKey == this.iconKey &&
          other.sortOrder == this.sortOrder);
}

class ClinicalSystemsCompanion extends UpdateCompanion<ClinicalSystemRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> summary;
  final Value<String> iconKey;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ClinicalSystemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.summary = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClinicalSystemsCompanion.insert({
    required String id,
    required String name,
    required String summary,
    required String iconKey,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       summary = Value(summary),
       iconKey = Value(iconKey),
       sortOrder = Value(sortOrder);
  static Insertable<ClinicalSystemRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? summary,
    Expression<String>? iconKey,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (summary != null) 'summary': summary,
      if (iconKey != null) 'icon_key': iconKey,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClinicalSystemsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? summary,
    Value<String>? iconKey,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ClinicalSystemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      summary: summary ?? this.summary,
      iconKey: iconKey ?? this.iconKey,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalSystemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('summary: $summary, ')
          ..write('iconKey: $iconKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExaminationsTable extends Examinations
    with TableInfo<$ExaminationsTable, ExaminationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExaminationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _systemIdMeta = const VerificationMeta(
    'systemId',
  );
  @override
  late final GeneratedColumn<String> systemId = GeneratedColumn<String>(
    'system_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clinical_systems (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clinicalPurposeMeta = const VerificationMeta(
    'clinicalPurpose',
  );
  @override
  late final GeneratedColumn<String> clinicalPurpose = GeneratedColumn<String>(
    'clinical_purpose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimatedMinutesMeta = const VerificationMeta(
    'estimatedMinutes',
  );
  @override
  late final GeneratedColumn<int> estimatedMinutes = GeneratedColumn<int>(
    'estimated_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Difficulty, String> difficulty =
      GeneratedColumn<String>(
        'difficulty',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Difficulty>($ExaminationsTable.$converterdifficulty);
  static const VerificationMeta _isFocusedMeta = const VerificationMeta(
    'isFocused',
  );
  @override
  late final GeneratedColumn<bool> isFocused = GeneratedColumn<bool>(
    'is_focused',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_focused" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> equipment =
      GeneratedColumn<String>(
        'equipment',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($ExaminationsTable.$converterequipment);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  completionSteps = GeneratedColumn<String>(
    'completion_steps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ExaminationsTable.$convertercompletionSteps);
  @override
  late final GeneratedColumnWithTypeConverter<ReviewStatus, String>
  reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ReviewStatus>($ExaminationsTable.$converterreviewStatus);
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    systemId,
    title,
    description,
    clinicalPurpose,
    estimatedMinutes,
    difficulty,
    isFocused,
    equipment,
    completionSteps,
    reviewStatus,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'examinations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExaminationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('system_id')) {
      context.handle(
        _systemIdMeta,
        systemId.isAcceptableOrUnknown(data['system_id']!, _systemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_systemIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('clinical_purpose')) {
      context.handle(
        _clinicalPurposeMeta,
        clinicalPurpose.isAcceptableOrUnknown(
          data['clinical_purpose']!,
          _clinicalPurposeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clinicalPurposeMeta);
    }
    if (data.containsKey('estimated_minutes')) {
      context.handle(
        _estimatedMinutesMeta,
        estimatedMinutes.isAcceptableOrUnknown(
          data['estimated_minutes']!,
          _estimatedMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_estimatedMinutesMeta);
    }
    if (data.containsKey('is_focused')) {
      context.handle(
        _isFocusedMeta,
        isFocused.isAcceptableOrUnknown(data['is_focused']!, _isFocusedMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExaminationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExaminationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      systemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}system_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      clinicalPurpose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinical_purpose'],
      )!,
      estimatedMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_minutes'],
      )!,
      difficulty: $ExaminationsTable.$converterdifficulty.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}difficulty'],
        )!,
      ),
      isFocused: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_focused'],
      )!,
      equipment: $ExaminationsTable.$converterequipment.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}equipment'],
        )!,
      ),
      completionSteps: $ExaminationsTable.$convertercompletionSteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}completion_steps'],
        )!,
      ),
      reviewStatus: $ExaminationsTable.$converterreviewStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}review_status'],
        )!,
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ExaminationsTable createAlias(String alias) {
    return $ExaminationsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Difficulty, String, String> $converterdifficulty =
      const EnumNameConverter<Difficulty>(Difficulty.values);
  static TypeConverter<List<String>, String> $converterequipment =
      const StringListConverter();
  static TypeConverter<List<String>, String> $convertercompletionSteps =
      const StringListConverter();
  static JsonTypeConverter2<ReviewStatus, String, String>
  $converterreviewStatus = const EnumNameConverter<ReviewStatus>(
    ReviewStatus.values,
  );
}

class ExaminationRow extends DataClass implements Insertable<ExaminationRow> {
  final String id;
  final String systemId;
  final String title;
  final String description;
  final String clinicalPurpose;
  final int estimatedMinutes;
  final Difficulty difficulty;
  final bool isFocused;
  final List<String> equipment;
  final List<String> completionSteps;
  final ReviewStatus reviewStatus;
  final int sortOrder;
  const ExaminationRow({
    required this.id,
    required this.systemId,
    required this.title,
    required this.description,
    required this.clinicalPurpose,
    required this.estimatedMinutes,
    required this.difficulty,
    required this.isFocused,
    required this.equipment,
    required this.completionSteps,
    required this.reviewStatus,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['system_id'] = Variable<String>(systemId);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['clinical_purpose'] = Variable<String>(clinicalPurpose);
    map['estimated_minutes'] = Variable<int>(estimatedMinutes);
    {
      map['difficulty'] = Variable<String>(
        $ExaminationsTable.$converterdifficulty.toSql(difficulty),
      );
    }
    map['is_focused'] = Variable<bool>(isFocused);
    {
      map['equipment'] = Variable<String>(
        $ExaminationsTable.$converterequipment.toSql(equipment),
      );
    }
    {
      map['completion_steps'] = Variable<String>(
        $ExaminationsTable.$convertercompletionSteps.toSql(completionSteps),
      );
    }
    {
      map['review_status'] = Variable<String>(
        $ExaminationsTable.$converterreviewStatus.toSql(reviewStatus),
      );
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ExaminationsCompanion toCompanion(bool nullToAbsent) {
    return ExaminationsCompanion(
      id: Value(id),
      systemId: Value(systemId),
      title: Value(title),
      description: Value(description),
      clinicalPurpose: Value(clinicalPurpose),
      estimatedMinutes: Value(estimatedMinutes),
      difficulty: Value(difficulty),
      isFocused: Value(isFocused),
      equipment: Value(equipment),
      completionSteps: Value(completionSteps),
      reviewStatus: Value(reviewStatus),
      sortOrder: Value(sortOrder),
    );
  }

  factory ExaminationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExaminationRow(
      id: serializer.fromJson<String>(json['id']),
      systemId: serializer.fromJson<String>(json['systemId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      clinicalPurpose: serializer.fromJson<String>(json['clinicalPurpose']),
      estimatedMinutes: serializer.fromJson<int>(json['estimatedMinutes']),
      difficulty: $ExaminationsTable.$converterdifficulty.fromJson(
        serializer.fromJson<String>(json['difficulty']),
      ),
      isFocused: serializer.fromJson<bool>(json['isFocused']),
      equipment: serializer.fromJson<List<String>>(json['equipment']),
      completionSteps: serializer.fromJson<List<String>>(
        json['completionSteps'],
      ),
      reviewStatus: $ExaminationsTable.$converterreviewStatus.fromJson(
        serializer.fromJson<String>(json['reviewStatus']),
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'systemId': serializer.toJson<String>(systemId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'clinicalPurpose': serializer.toJson<String>(clinicalPurpose),
      'estimatedMinutes': serializer.toJson<int>(estimatedMinutes),
      'difficulty': serializer.toJson<String>(
        $ExaminationsTable.$converterdifficulty.toJson(difficulty),
      ),
      'isFocused': serializer.toJson<bool>(isFocused),
      'equipment': serializer.toJson<List<String>>(equipment),
      'completionSteps': serializer.toJson<List<String>>(completionSteps),
      'reviewStatus': serializer.toJson<String>(
        $ExaminationsTable.$converterreviewStatus.toJson(reviewStatus),
      ),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ExaminationRow copyWith({
    String? id,
    String? systemId,
    String? title,
    String? description,
    String? clinicalPurpose,
    int? estimatedMinutes,
    Difficulty? difficulty,
    bool? isFocused,
    List<String>? equipment,
    List<String>? completionSteps,
    ReviewStatus? reviewStatus,
    int? sortOrder,
  }) => ExaminationRow(
    id: id ?? this.id,
    systemId: systemId ?? this.systemId,
    title: title ?? this.title,
    description: description ?? this.description,
    clinicalPurpose: clinicalPurpose ?? this.clinicalPurpose,
    estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    difficulty: difficulty ?? this.difficulty,
    isFocused: isFocused ?? this.isFocused,
    equipment: equipment ?? this.equipment,
    completionSteps: completionSteps ?? this.completionSteps,
    reviewStatus: reviewStatus ?? this.reviewStatus,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ExaminationRow copyWithCompanion(ExaminationsCompanion data) {
    return ExaminationRow(
      id: data.id.present ? data.id.value : this.id,
      systemId: data.systemId.present ? data.systemId.value : this.systemId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      clinicalPurpose: data.clinicalPurpose.present
          ? data.clinicalPurpose.value
          : this.clinicalPurpose,
      estimatedMinutes: data.estimatedMinutes.present
          ? data.estimatedMinutes.value
          : this.estimatedMinutes,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      isFocused: data.isFocused.present ? data.isFocused.value : this.isFocused,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      completionSteps: data.completionSteps.present
          ? data.completionSteps.value
          : this.completionSteps,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationRow(')
          ..write('id: $id, ')
          ..write('systemId: $systemId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('clinicalPurpose: $clinicalPurpose, ')
          ..write('estimatedMinutes: $estimatedMinutes, ')
          ..write('difficulty: $difficulty, ')
          ..write('isFocused: $isFocused, ')
          ..write('equipment: $equipment, ')
          ..write('completionSteps: $completionSteps, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    systemId,
    title,
    description,
    clinicalPurpose,
    estimatedMinutes,
    difficulty,
    isFocused,
    equipment,
    completionSteps,
    reviewStatus,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExaminationRow &&
          other.id == this.id &&
          other.systemId == this.systemId &&
          other.title == this.title &&
          other.description == this.description &&
          other.clinicalPurpose == this.clinicalPurpose &&
          other.estimatedMinutes == this.estimatedMinutes &&
          other.difficulty == this.difficulty &&
          other.isFocused == this.isFocused &&
          other.equipment == this.equipment &&
          other.completionSteps == this.completionSteps &&
          other.reviewStatus == this.reviewStatus &&
          other.sortOrder == this.sortOrder);
}

class ExaminationsCompanion extends UpdateCompanion<ExaminationRow> {
  final Value<String> id;
  final Value<String> systemId;
  final Value<String> title;
  final Value<String> description;
  final Value<String> clinicalPurpose;
  final Value<int> estimatedMinutes;
  final Value<Difficulty> difficulty;
  final Value<bool> isFocused;
  final Value<List<String>> equipment;
  final Value<List<String>> completionSteps;
  final Value<ReviewStatus> reviewStatus;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ExaminationsCompanion({
    this.id = const Value.absent(),
    this.systemId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.clinicalPurpose = const Value.absent(),
    this.estimatedMinutes = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.isFocused = const Value.absent(),
    this.equipment = const Value.absent(),
    this.completionSteps = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExaminationsCompanion.insert({
    required String id,
    required String systemId,
    required String title,
    required String description,
    required String clinicalPurpose,
    required int estimatedMinutes,
    required Difficulty difficulty,
    this.isFocused = const Value.absent(),
    this.equipment = const Value.absent(),
    required List<String> completionSteps,
    required ReviewStatus reviewStatus,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       systemId = Value(systemId),
       title = Value(title),
       description = Value(description),
       clinicalPurpose = Value(clinicalPurpose),
       estimatedMinutes = Value(estimatedMinutes),
       difficulty = Value(difficulty),
       completionSteps = Value(completionSteps),
       reviewStatus = Value(reviewStatus),
       sortOrder = Value(sortOrder);
  static Insertable<ExaminationRow> custom({
    Expression<String>? id,
    Expression<String>? systemId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? clinicalPurpose,
    Expression<int>? estimatedMinutes,
    Expression<String>? difficulty,
    Expression<bool>? isFocused,
    Expression<String>? equipment,
    Expression<String>? completionSteps,
    Expression<String>? reviewStatus,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (systemId != null) 'system_id': systemId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (clinicalPurpose != null) 'clinical_purpose': clinicalPurpose,
      if (estimatedMinutes != null) 'estimated_minutes': estimatedMinutes,
      if (difficulty != null) 'difficulty': difficulty,
      if (isFocused != null) 'is_focused': isFocused,
      if (equipment != null) 'equipment': equipment,
      if (completionSteps != null) 'completion_steps': completionSteps,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExaminationsCompanion copyWith({
    Value<String>? id,
    Value<String>? systemId,
    Value<String>? title,
    Value<String>? description,
    Value<String>? clinicalPurpose,
    Value<int>? estimatedMinutes,
    Value<Difficulty>? difficulty,
    Value<bool>? isFocused,
    Value<List<String>>? equipment,
    Value<List<String>>? completionSteps,
    Value<ReviewStatus>? reviewStatus,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ExaminationsCompanion(
      id: id ?? this.id,
      systemId: systemId ?? this.systemId,
      title: title ?? this.title,
      description: description ?? this.description,
      clinicalPurpose: clinicalPurpose ?? this.clinicalPurpose,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      difficulty: difficulty ?? this.difficulty,
      isFocused: isFocused ?? this.isFocused,
      equipment: equipment ?? this.equipment,
      completionSteps: completionSteps ?? this.completionSteps,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (systemId.present) {
      map['system_id'] = Variable<String>(systemId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (clinicalPurpose.present) {
      map['clinical_purpose'] = Variable<String>(clinicalPurpose.value);
    }
    if (estimatedMinutes.present) {
      map['estimated_minutes'] = Variable<int>(estimatedMinutes.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(
        $ExaminationsTable.$converterdifficulty.toSql(difficulty.value),
      );
    }
    if (isFocused.present) {
      map['is_focused'] = Variable<bool>(isFocused.value);
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(
        $ExaminationsTable.$converterequipment.toSql(equipment.value),
      );
    }
    if (completionSteps.present) {
      map['completion_steps'] = Variable<String>(
        $ExaminationsTable.$convertercompletionSteps.toSql(
          completionSteps.value,
        ),
      );
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(
        $ExaminationsTable.$converterreviewStatus.toSql(reviewStatus.value),
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationsCompanion(')
          ..write('id: $id, ')
          ..write('systemId: $systemId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('clinicalPurpose: $clinicalPurpose, ')
          ..write('estimatedMinutes: $estimatedMinutes, ')
          ..write('difficulty: $difficulty, ')
          ..write('isFocused: $isFocused, ')
          ..write('equipment: $equipment, ')
          ..write('completionSteps: $completionSteps, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LearningObjectivesTable extends LearningObjectives
    with TableInfo<$LearningObjectivesTable, LearningObjectiveRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearningObjectivesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examinations (id)',
    ),
  );
  static const VerificationMeta _objectiveMeta = const VerificationMeta(
    'objective',
  );
  @override
  late final GeneratedColumn<String> objective = GeneratedColumn<String>(
    'objective',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    examinationId,
    objective,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learning_objectives';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearningObjectiveRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    if (data.containsKey('objective')) {
      context.handle(
        _objectiveMeta,
        objective.isAcceptableOrUnknown(data['objective']!, _objectiveMeta),
      );
    } else if (isInserting) {
      context.missing(_objectiveMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearningObjectiveRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearningObjectiveRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
      objective: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}objective'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $LearningObjectivesTable createAlias(String alias) {
    return $LearningObjectivesTable(attachedDatabase, alias);
  }
}

class LearningObjectiveRow extends DataClass
    implements Insertable<LearningObjectiveRow> {
  final String id;
  final String examinationId;
  final String objective;
  final int sortOrder;
  const LearningObjectiveRow({
    required this.id,
    required this.examinationId,
    required this.objective,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['examination_id'] = Variable<String>(examinationId);
    map['objective'] = Variable<String>(objective);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  LearningObjectivesCompanion toCompanion(bool nullToAbsent) {
    return LearningObjectivesCompanion(
      id: Value(id),
      examinationId: Value(examinationId),
      objective: Value(objective),
      sortOrder: Value(sortOrder),
    );
  }

  factory LearningObjectiveRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearningObjectiveRow(
      id: serializer.fromJson<String>(json['id']),
      examinationId: serializer.fromJson<String>(json['examinationId']),
      objective: serializer.fromJson<String>(json['objective']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'examinationId': serializer.toJson<String>(examinationId),
      'objective': serializer.toJson<String>(objective),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  LearningObjectiveRow copyWith({
    String? id,
    String? examinationId,
    String? objective,
    int? sortOrder,
  }) => LearningObjectiveRow(
    id: id ?? this.id,
    examinationId: examinationId ?? this.examinationId,
    objective: objective ?? this.objective,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  LearningObjectiveRow copyWithCompanion(LearningObjectivesCompanion data) {
    return LearningObjectiveRow(
      id: data.id.present ? data.id.value : this.id,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      objective: data.objective.present ? data.objective.value : this.objective,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearningObjectiveRow(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('objective: $objective, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, examinationId, objective, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearningObjectiveRow &&
          other.id == this.id &&
          other.examinationId == this.examinationId &&
          other.objective == this.objective &&
          other.sortOrder == this.sortOrder);
}

class LearningObjectivesCompanion
    extends UpdateCompanion<LearningObjectiveRow> {
  final Value<String> id;
  final Value<String> examinationId;
  final Value<String> objective;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const LearningObjectivesCompanion({
    this.id = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.objective = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearningObjectivesCompanion.insert({
    required String id,
    required String examinationId,
    required String objective,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       examinationId = Value(examinationId),
       objective = Value(objective),
       sortOrder = Value(sortOrder);
  static Insertable<LearningObjectiveRow> custom({
    Expression<String>? id,
    Expression<String>? examinationId,
    Expression<String>? objective,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (examinationId != null) 'examination_id': examinationId,
      if (objective != null) 'objective': objective,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearningObjectivesCompanion copyWith({
    Value<String>? id,
    Value<String>? examinationId,
    Value<String>? objective,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return LearningObjectivesCompanion(
      id: id ?? this.id,
      examinationId: examinationId ?? this.examinationId,
      objective: objective ?? this.objective,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (objective.present) {
      map['objective'] = Variable<String>(objective.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearningObjectivesCompanion(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('objective: $objective, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExaminationSectionsTable extends ExaminationSections
    with TableInfo<$ExaminationSectionsTable, ExaminationSectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExaminationSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examinations (id)',
    ),
  );
  static const VerificationMeta _parentSectionIdMeta = const VerificationMeta(
    'parentSectionId',
  );
  @override
  late final GeneratedColumn<String> parentSectionId = GeneratedColumn<String>(
    'parent_section_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    examinationId,
    parentSectionId,
    title,
    summary,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'examination_sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExaminationSectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    if (data.containsKey('parent_section_id')) {
      context.handle(
        _parentSectionIdMeta,
        parentSectionId.isAcceptableOrUnknown(
          data['parent_section_id']!,
          _parentSectionIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExaminationSectionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExaminationSectionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
      parentSectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_section_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ExaminationSectionsTable createAlias(String alias) {
    return $ExaminationSectionsTable(attachedDatabase, alias);
  }
}

class ExaminationSectionRow extends DataClass
    implements Insertable<ExaminationSectionRow> {
  final String id;
  final String examinationId;
  final String? parentSectionId;
  final String title;
  final String summary;
  final int sortOrder;
  const ExaminationSectionRow({
    required this.id,
    required this.examinationId,
    this.parentSectionId,
    required this.title,
    required this.summary,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['examination_id'] = Variable<String>(examinationId);
    if (!nullToAbsent || parentSectionId != null) {
      map['parent_section_id'] = Variable<String>(parentSectionId);
    }
    map['title'] = Variable<String>(title);
    map['summary'] = Variable<String>(summary);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ExaminationSectionsCompanion toCompanion(bool nullToAbsent) {
    return ExaminationSectionsCompanion(
      id: Value(id),
      examinationId: Value(examinationId),
      parentSectionId: parentSectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentSectionId),
      title: Value(title),
      summary: Value(summary),
      sortOrder: Value(sortOrder),
    );
  }

  factory ExaminationSectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExaminationSectionRow(
      id: serializer.fromJson<String>(json['id']),
      examinationId: serializer.fromJson<String>(json['examinationId']),
      parentSectionId: serializer.fromJson<String?>(json['parentSectionId']),
      title: serializer.fromJson<String>(json['title']),
      summary: serializer.fromJson<String>(json['summary']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'examinationId': serializer.toJson<String>(examinationId),
      'parentSectionId': serializer.toJson<String?>(parentSectionId),
      'title': serializer.toJson<String>(title),
      'summary': serializer.toJson<String>(summary),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ExaminationSectionRow copyWith({
    String? id,
    String? examinationId,
    Value<String?> parentSectionId = const Value.absent(),
    String? title,
    String? summary,
    int? sortOrder,
  }) => ExaminationSectionRow(
    id: id ?? this.id,
    examinationId: examinationId ?? this.examinationId,
    parentSectionId: parentSectionId.present
        ? parentSectionId.value
        : this.parentSectionId,
    title: title ?? this.title,
    summary: summary ?? this.summary,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ExaminationSectionRow copyWithCompanion(ExaminationSectionsCompanion data) {
    return ExaminationSectionRow(
      id: data.id.present ? data.id.value : this.id,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      parentSectionId: data.parentSectionId.present
          ? data.parentSectionId.value
          : this.parentSectionId,
      title: data.title.present ? data.title.value : this.title,
      summary: data.summary.present ? data.summary.value : this.summary,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationSectionRow(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('parentSectionId: $parentSectionId, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    examinationId,
    parentSectionId,
    title,
    summary,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExaminationSectionRow &&
          other.id == this.id &&
          other.examinationId == this.examinationId &&
          other.parentSectionId == this.parentSectionId &&
          other.title == this.title &&
          other.summary == this.summary &&
          other.sortOrder == this.sortOrder);
}

class ExaminationSectionsCompanion
    extends UpdateCompanion<ExaminationSectionRow> {
  final Value<String> id;
  final Value<String> examinationId;
  final Value<String?> parentSectionId;
  final Value<String> title;
  final Value<String> summary;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ExaminationSectionsCompanion({
    this.id = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.parentSectionId = const Value.absent(),
    this.title = const Value.absent(),
    this.summary = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExaminationSectionsCompanion.insert({
    required String id,
    required String examinationId,
    this.parentSectionId = const Value.absent(),
    required String title,
    required String summary,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       examinationId = Value(examinationId),
       title = Value(title),
       summary = Value(summary),
       sortOrder = Value(sortOrder);
  static Insertable<ExaminationSectionRow> custom({
    Expression<String>? id,
    Expression<String>? examinationId,
    Expression<String>? parentSectionId,
    Expression<String>? title,
    Expression<String>? summary,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (examinationId != null) 'examination_id': examinationId,
      if (parentSectionId != null) 'parent_section_id': parentSectionId,
      if (title != null) 'title': title,
      if (summary != null) 'summary': summary,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExaminationSectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? examinationId,
    Value<String?>? parentSectionId,
    Value<String>? title,
    Value<String>? summary,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ExaminationSectionsCompanion(
      id: id ?? this.id,
      examinationId: examinationId ?? this.examinationId,
      parentSectionId: parentSectionId ?? this.parentSectionId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (parentSectionId.present) {
      map['parent_section_id'] = Variable<String>(parentSectionId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationSectionsCompanion(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('parentSectionId: $parentSectionId, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExaminationStepsTable extends ExaminationSteps
    with TableInfo<$ExaminationStepsTable, ExaminationStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExaminationStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examinations (id)',
    ),
  );
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<String> sectionId = GeneratedColumn<String>(
    'section_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examination_sections (id)',
    ),
  );
  static const VerificationMeta _sequenceIndexMeta = const VerificationMeta(
    'sequenceIndex',
  );
  @override
  late final GeneratedColumn<int> sequenceIndex = GeneratedColumn<int>(
    'sequence_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cueMeta = const VerificationMeta('cue');
  @override
  late final GeneratedColumn<String> cue = GeneratedColumn<String>(
    'cue',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _techniqueMeta = const VerificationMeta(
    'technique',
  );
  @override
  late final GeneratedColumn<String> technique = GeneratedColumn<String>(
    'technique',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  techniqueSteps =
      GeneratedColumn<String>(
        'technique_steps',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>(
        $ExaminationStepsTable.$convertertechniqueSteps,
      );
  static const VerificationMeta _patientPositioningMeta =
      const VerificationMeta('patientPositioning');
  @override
  late final GeneratedColumn<String> patientPositioning =
      GeneratedColumn<String>(
        'patient_positioning',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _examinerPositioningMeta =
      const VerificationMeta('examinerPositioning');
  @override
  late final GeneratedColumn<String> examinerPositioning =
      GeneratedColumn<String>(
        'examiner_positioning',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _rationaleMeta = const VerificationMeta(
    'rationale',
  );
  @override
  late final GeneratedColumn<String> rationale = GeneratedColumn<String>(
    'rationale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _normalMeta = const VerificationMeta('normal');
  @override
  late final GeneratedColumn<String> normal = GeneratedColumn<String>(
    'normal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<StepAbnormality>, String>
  abnormal =
      GeneratedColumn<String>(
        'abnormal',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<StepAbnormality>>(
        $ExaminationStepsTable.$converterabnormal,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> mistakes =
      GeneratedColumn<String>(
        'mistakes',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ExaminationStepsTable.$convertermistakes);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    examinationId,
    sectionId,
    sequenceIndex,
    title,
    cue,
    technique,
    techniqueSteps,
    patientPositioning,
    examinerPositioning,
    rationale,
    normal,
    abnormal,
    mistakes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'examination_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExaminationStepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('sequence_index')) {
      context.handle(
        _sequenceIndexMeta,
        sequenceIndex.isAcceptableOrUnknown(
          data['sequence_index']!,
          _sequenceIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sequenceIndexMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('cue')) {
      context.handle(
        _cueMeta,
        cue.isAcceptableOrUnknown(data['cue']!, _cueMeta),
      );
    } else if (isInserting) {
      context.missing(_cueMeta);
    }
    if (data.containsKey('technique')) {
      context.handle(
        _techniqueMeta,
        technique.isAcceptableOrUnknown(data['technique']!, _techniqueMeta),
      );
    } else if (isInserting) {
      context.missing(_techniqueMeta);
    }
    if (data.containsKey('patient_positioning')) {
      context.handle(
        _patientPositioningMeta,
        patientPositioning.isAcceptableOrUnknown(
          data['patient_positioning']!,
          _patientPositioningMeta,
        ),
      );
    }
    if (data.containsKey('examiner_positioning')) {
      context.handle(
        _examinerPositioningMeta,
        examinerPositioning.isAcceptableOrUnknown(
          data['examiner_positioning']!,
          _examinerPositioningMeta,
        ),
      );
    }
    if (data.containsKey('rationale')) {
      context.handle(
        _rationaleMeta,
        rationale.isAcceptableOrUnknown(data['rationale']!, _rationaleMeta),
      );
    }
    if (data.containsKey('normal')) {
      context.handle(
        _normalMeta,
        normal.isAcceptableOrUnknown(data['normal']!, _normalMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExaminationStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExaminationStepRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section_id'],
      )!,
      sequenceIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence_index'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      cue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cue'],
      )!,
      technique: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}technique'],
      )!,
      techniqueSteps: $ExaminationStepsTable.$convertertechniqueSteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}technique_steps'],
        )!,
      ),
      patientPositioning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_positioning'],
      ),
      examinerPositioning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examiner_positioning'],
      ),
      rationale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rationale'],
      ),
      normal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normal'],
      ),
      abnormal: $ExaminationStepsTable.$converterabnormal.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}abnormal'],
        )!,
      ),
      mistakes: $ExaminationStepsTable.$convertermistakes.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mistakes'],
        )!,
      ),
    );
  }

  @override
  $ExaminationStepsTable createAlias(String alias) {
    return $ExaminationStepsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertertechniqueSteps =
      const StringListConverter();
  static TypeConverter<List<StepAbnormality>, String> $converterabnormal =
      const StepAbnormalityListConverter();
  static TypeConverter<List<String>, String> $convertermistakes =
      const StringListConverter();
}

class ExaminationStepRow extends DataClass
    implements Insertable<ExaminationStepRow> {
  final String id;
  final String examinationId;
  final String sectionId;
  final int sequenceIndex;
  final String title;
  final String cue;
  final String technique;
  final List<String> techniqueSteps;
  final String? patientPositioning;
  final String? examinerPositioning;
  final String? rationale;
  final String? normal;
  final List<StepAbnormality> abnormal;
  final List<String> mistakes;
  const ExaminationStepRow({
    required this.id,
    required this.examinationId,
    required this.sectionId,
    required this.sequenceIndex,
    required this.title,
    required this.cue,
    required this.technique,
    required this.techniqueSteps,
    this.patientPositioning,
    this.examinerPositioning,
    this.rationale,
    this.normal,
    required this.abnormal,
    required this.mistakes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['examination_id'] = Variable<String>(examinationId);
    map['section_id'] = Variable<String>(sectionId);
    map['sequence_index'] = Variable<int>(sequenceIndex);
    map['title'] = Variable<String>(title);
    map['cue'] = Variable<String>(cue);
    map['technique'] = Variable<String>(technique);
    {
      map['technique_steps'] = Variable<String>(
        $ExaminationStepsTable.$convertertechniqueSteps.toSql(techniqueSteps),
      );
    }
    if (!nullToAbsent || patientPositioning != null) {
      map['patient_positioning'] = Variable<String>(patientPositioning);
    }
    if (!nullToAbsent || examinerPositioning != null) {
      map['examiner_positioning'] = Variable<String>(examinerPositioning);
    }
    if (!nullToAbsent || rationale != null) {
      map['rationale'] = Variable<String>(rationale);
    }
    if (!nullToAbsent || normal != null) {
      map['normal'] = Variable<String>(normal);
    }
    {
      map['abnormal'] = Variable<String>(
        $ExaminationStepsTable.$converterabnormal.toSql(abnormal),
      );
    }
    {
      map['mistakes'] = Variable<String>(
        $ExaminationStepsTable.$convertermistakes.toSql(mistakes),
      );
    }
    return map;
  }

  ExaminationStepsCompanion toCompanion(bool nullToAbsent) {
    return ExaminationStepsCompanion(
      id: Value(id),
      examinationId: Value(examinationId),
      sectionId: Value(sectionId),
      sequenceIndex: Value(sequenceIndex),
      title: Value(title),
      cue: Value(cue),
      technique: Value(technique),
      techniqueSteps: Value(techniqueSteps),
      patientPositioning: patientPositioning == null && nullToAbsent
          ? const Value.absent()
          : Value(patientPositioning),
      examinerPositioning: examinerPositioning == null && nullToAbsent
          ? const Value.absent()
          : Value(examinerPositioning),
      rationale: rationale == null && nullToAbsent
          ? const Value.absent()
          : Value(rationale),
      normal: normal == null && nullToAbsent
          ? const Value.absent()
          : Value(normal),
      abnormal: Value(abnormal),
      mistakes: Value(mistakes),
    );
  }

  factory ExaminationStepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExaminationStepRow(
      id: serializer.fromJson<String>(json['id']),
      examinationId: serializer.fromJson<String>(json['examinationId']),
      sectionId: serializer.fromJson<String>(json['sectionId']),
      sequenceIndex: serializer.fromJson<int>(json['sequenceIndex']),
      title: serializer.fromJson<String>(json['title']),
      cue: serializer.fromJson<String>(json['cue']),
      technique: serializer.fromJson<String>(json['technique']),
      techniqueSteps: serializer.fromJson<List<String>>(json['techniqueSteps']),
      patientPositioning: serializer.fromJson<String?>(
        json['patientPositioning'],
      ),
      examinerPositioning: serializer.fromJson<String?>(
        json['examinerPositioning'],
      ),
      rationale: serializer.fromJson<String?>(json['rationale']),
      normal: serializer.fromJson<String?>(json['normal']),
      abnormal: serializer.fromJson<List<StepAbnormality>>(json['abnormal']),
      mistakes: serializer.fromJson<List<String>>(json['mistakes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'examinationId': serializer.toJson<String>(examinationId),
      'sectionId': serializer.toJson<String>(sectionId),
      'sequenceIndex': serializer.toJson<int>(sequenceIndex),
      'title': serializer.toJson<String>(title),
      'cue': serializer.toJson<String>(cue),
      'technique': serializer.toJson<String>(technique),
      'techniqueSteps': serializer.toJson<List<String>>(techniqueSteps),
      'patientPositioning': serializer.toJson<String?>(patientPositioning),
      'examinerPositioning': serializer.toJson<String?>(examinerPositioning),
      'rationale': serializer.toJson<String?>(rationale),
      'normal': serializer.toJson<String?>(normal),
      'abnormal': serializer.toJson<List<StepAbnormality>>(abnormal),
      'mistakes': serializer.toJson<List<String>>(mistakes),
    };
  }

  ExaminationStepRow copyWith({
    String? id,
    String? examinationId,
    String? sectionId,
    int? sequenceIndex,
    String? title,
    String? cue,
    String? technique,
    List<String>? techniqueSteps,
    Value<String?> patientPositioning = const Value.absent(),
    Value<String?> examinerPositioning = const Value.absent(),
    Value<String?> rationale = const Value.absent(),
    Value<String?> normal = const Value.absent(),
    List<StepAbnormality>? abnormal,
    List<String>? mistakes,
  }) => ExaminationStepRow(
    id: id ?? this.id,
    examinationId: examinationId ?? this.examinationId,
    sectionId: sectionId ?? this.sectionId,
    sequenceIndex: sequenceIndex ?? this.sequenceIndex,
    title: title ?? this.title,
    cue: cue ?? this.cue,
    technique: technique ?? this.technique,
    techniqueSteps: techniqueSteps ?? this.techniqueSteps,
    patientPositioning: patientPositioning.present
        ? patientPositioning.value
        : this.patientPositioning,
    examinerPositioning: examinerPositioning.present
        ? examinerPositioning.value
        : this.examinerPositioning,
    rationale: rationale.present ? rationale.value : this.rationale,
    normal: normal.present ? normal.value : this.normal,
    abnormal: abnormal ?? this.abnormal,
    mistakes: mistakes ?? this.mistakes,
  );
  ExaminationStepRow copyWithCompanion(ExaminationStepsCompanion data) {
    return ExaminationStepRow(
      id: data.id.present ? data.id.value : this.id,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
      sequenceIndex: data.sequenceIndex.present
          ? data.sequenceIndex.value
          : this.sequenceIndex,
      title: data.title.present ? data.title.value : this.title,
      cue: data.cue.present ? data.cue.value : this.cue,
      technique: data.technique.present ? data.technique.value : this.technique,
      techniqueSteps: data.techniqueSteps.present
          ? data.techniqueSteps.value
          : this.techniqueSteps,
      patientPositioning: data.patientPositioning.present
          ? data.patientPositioning.value
          : this.patientPositioning,
      examinerPositioning: data.examinerPositioning.present
          ? data.examinerPositioning.value
          : this.examinerPositioning,
      rationale: data.rationale.present ? data.rationale.value : this.rationale,
      normal: data.normal.present ? data.normal.value : this.normal,
      abnormal: data.abnormal.present ? data.abnormal.value : this.abnormal,
      mistakes: data.mistakes.present ? data.mistakes.value : this.mistakes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationStepRow(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('sectionId: $sectionId, ')
          ..write('sequenceIndex: $sequenceIndex, ')
          ..write('title: $title, ')
          ..write('cue: $cue, ')
          ..write('technique: $technique, ')
          ..write('techniqueSteps: $techniqueSteps, ')
          ..write('patientPositioning: $patientPositioning, ')
          ..write('examinerPositioning: $examinerPositioning, ')
          ..write('rationale: $rationale, ')
          ..write('normal: $normal, ')
          ..write('abnormal: $abnormal, ')
          ..write('mistakes: $mistakes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    examinationId,
    sectionId,
    sequenceIndex,
    title,
    cue,
    technique,
    techniqueSteps,
    patientPositioning,
    examinerPositioning,
    rationale,
    normal,
    abnormal,
    mistakes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExaminationStepRow &&
          other.id == this.id &&
          other.examinationId == this.examinationId &&
          other.sectionId == this.sectionId &&
          other.sequenceIndex == this.sequenceIndex &&
          other.title == this.title &&
          other.cue == this.cue &&
          other.technique == this.technique &&
          other.techniqueSteps == this.techniqueSteps &&
          other.patientPositioning == this.patientPositioning &&
          other.examinerPositioning == this.examinerPositioning &&
          other.rationale == this.rationale &&
          other.normal == this.normal &&
          other.abnormal == this.abnormal &&
          other.mistakes == this.mistakes);
}

class ExaminationStepsCompanion extends UpdateCompanion<ExaminationStepRow> {
  final Value<String> id;
  final Value<String> examinationId;
  final Value<String> sectionId;
  final Value<int> sequenceIndex;
  final Value<String> title;
  final Value<String> cue;
  final Value<String> technique;
  final Value<List<String>> techniqueSteps;
  final Value<String?> patientPositioning;
  final Value<String?> examinerPositioning;
  final Value<String?> rationale;
  final Value<String?> normal;
  final Value<List<StepAbnormality>> abnormal;
  final Value<List<String>> mistakes;
  final Value<int> rowid;
  const ExaminationStepsCompanion({
    this.id = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.sequenceIndex = const Value.absent(),
    this.title = const Value.absent(),
    this.cue = const Value.absent(),
    this.technique = const Value.absent(),
    this.techniqueSteps = const Value.absent(),
    this.patientPositioning = const Value.absent(),
    this.examinerPositioning = const Value.absent(),
    this.rationale = const Value.absent(),
    this.normal = const Value.absent(),
    this.abnormal = const Value.absent(),
    this.mistakes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExaminationStepsCompanion.insert({
    required String id,
    required String examinationId,
    required String sectionId,
    required int sequenceIndex,
    required String title,
    required String cue,
    required String technique,
    this.techniqueSteps = const Value.absent(),
    this.patientPositioning = const Value.absent(),
    this.examinerPositioning = const Value.absent(),
    this.rationale = const Value.absent(),
    this.normal = const Value.absent(),
    required List<StepAbnormality> abnormal,
    required List<String> mistakes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       examinationId = Value(examinationId),
       sectionId = Value(sectionId),
       sequenceIndex = Value(sequenceIndex),
       title = Value(title),
       cue = Value(cue),
       technique = Value(technique),
       abnormal = Value(abnormal),
       mistakes = Value(mistakes);
  static Insertable<ExaminationStepRow> custom({
    Expression<String>? id,
    Expression<String>? examinationId,
    Expression<String>? sectionId,
    Expression<int>? sequenceIndex,
    Expression<String>? title,
    Expression<String>? cue,
    Expression<String>? technique,
    Expression<String>? techniqueSteps,
    Expression<String>? patientPositioning,
    Expression<String>? examinerPositioning,
    Expression<String>? rationale,
    Expression<String>? normal,
    Expression<String>? abnormal,
    Expression<String>? mistakes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (examinationId != null) 'examination_id': examinationId,
      if (sectionId != null) 'section_id': sectionId,
      if (sequenceIndex != null) 'sequence_index': sequenceIndex,
      if (title != null) 'title': title,
      if (cue != null) 'cue': cue,
      if (technique != null) 'technique': technique,
      if (techniqueSteps != null) 'technique_steps': techniqueSteps,
      if (patientPositioning != null) 'patient_positioning': patientPositioning,
      if (examinerPositioning != null)
        'examiner_positioning': examinerPositioning,
      if (rationale != null) 'rationale': rationale,
      if (normal != null) 'normal': normal,
      if (abnormal != null) 'abnormal': abnormal,
      if (mistakes != null) 'mistakes': mistakes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExaminationStepsCompanion copyWith({
    Value<String>? id,
    Value<String>? examinationId,
    Value<String>? sectionId,
    Value<int>? sequenceIndex,
    Value<String>? title,
    Value<String>? cue,
    Value<String>? technique,
    Value<List<String>>? techniqueSteps,
    Value<String?>? patientPositioning,
    Value<String?>? examinerPositioning,
    Value<String?>? rationale,
    Value<String?>? normal,
    Value<List<StepAbnormality>>? abnormal,
    Value<List<String>>? mistakes,
    Value<int>? rowid,
  }) {
    return ExaminationStepsCompanion(
      id: id ?? this.id,
      examinationId: examinationId ?? this.examinationId,
      sectionId: sectionId ?? this.sectionId,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
      title: title ?? this.title,
      cue: cue ?? this.cue,
      technique: technique ?? this.technique,
      techniqueSteps: techniqueSteps ?? this.techniqueSteps,
      patientPositioning: patientPositioning ?? this.patientPositioning,
      examinerPositioning: examinerPositioning ?? this.examinerPositioning,
      rationale: rationale ?? this.rationale,
      normal: normal ?? this.normal,
      abnormal: abnormal ?? this.abnormal,
      mistakes: mistakes ?? this.mistakes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<String>(sectionId.value);
    }
    if (sequenceIndex.present) {
      map['sequence_index'] = Variable<int>(sequenceIndex.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (cue.present) {
      map['cue'] = Variable<String>(cue.value);
    }
    if (technique.present) {
      map['technique'] = Variable<String>(technique.value);
    }
    if (techniqueSteps.present) {
      map['technique_steps'] = Variable<String>(
        $ExaminationStepsTable.$convertertechniqueSteps.toSql(
          techniqueSteps.value,
        ),
      );
    }
    if (patientPositioning.present) {
      map['patient_positioning'] = Variable<String>(patientPositioning.value);
    }
    if (examinerPositioning.present) {
      map['examiner_positioning'] = Variable<String>(examinerPositioning.value);
    }
    if (rationale.present) {
      map['rationale'] = Variable<String>(rationale.value);
    }
    if (normal.present) {
      map['normal'] = Variable<String>(normal.value);
    }
    if (abnormal.present) {
      map['abnormal'] = Variable<String>(
        $ExaminationStepsTable.$converterabnormal.toSql(abnormal.value),
      );
    }
    if (mistakes.present) {
      map['mistakes'] = Variable<String>(
        $ExaminationStepsTable.$convertermistakes.toSql(mistakes.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationStepsCompanion(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('sectionId: $sectionId, ')
          ..write('sequenceIndex: $sequenceIndex, ')
          ..write('title: $title, ')
          ..write('cue: $cue, ')
          ..write('technique: $technique, ')
          ..write('techniqueSteps: $techniqueSteps, ')
          ..write('patientPositioning: $patientPositioning, ')
          ..write('examinerPositioning: $examinerPositioning, ')
          ..write('rationale: $rationale, ')
          ..write('normal: $normal, ')
          ..write('abnormal: $abnormal, ')
          ..write('mistakes: $mistakes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClinicalSignsTable extends ClinicalSigns
    with TableInfo<$ClinicalSignsTable, ClinicalSignRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClinicalSignsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _systemIdMeta = const VerificationMeta(
    'systemId',
  );
  @override
  late final GeneratedColumn<String> systemId = GeneratedColumn<String>(
    'system_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clinical_systems (id)',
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
  static const VerificationMeta _definitionMeta = const VerificationMeta(
    'definition',
  );
  @override
  late final GeneratedColumn<String> definition = GeneratedColumn<String>(
    'definition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _howToIdentifyMeta = const VerificationMeta(
    'howToIdentify',
  );
  @override
  late final GeneratedColumn<String> howToIdentify = GeneratedColumn<String>(
    'how_to_identify',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationTechniqueMeta =
      const VerificationMeta('examinationTechnique');
  @override
  late final GeneratedColumn<String> examinationTechnique =
      GeneratedColumn<String>(
        'examination_technique',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _normalVsAbnormalMeta = const VerificationMeta(
    'normalVsAbnormal',
  );
  @override
  late final GeneratedColumn<String> normalVsAbnormal = GeneratedColumn<String>(
    'normal_vs_abnormal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clinicalSignificanceMeta =
      const VerificationMeta('clinicalSignificance');
  @override
  late final GeneratedColumn<String> clinicalSignificance =
      GeneratedColumn<String>(
        'clinical_significance',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  commonAssociations =
      GeneratedColumn<String>(
        'common_associations',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>(
        $ClinicalSignsTable.$convertercommonAssociations,
      );
  @override
  late final GeneratedColumnWithTypeConverter<ReviewStatus, String>
  reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ReviewStatus>($ClinicalSignsTable.$converterreviewStatus);
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    systemId,
    name,
    definition,
    howToIdentify,
    examinationTechnique,
    normalVsAbnormal,
    clinicalSignificance,
    commonAssociations,
    reviewStatus,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clinical_signs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClinicalSignRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('system_id')) {
      context.handle(
        _systemIdMeta,
        systemId.isAcceptableOrUnknown(data['system_id']!, _systemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_systemIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('definition')) {
      context.handle(
        _definitionMeta,
        definition.isAcceptableOrUnknown(data['definition']!, _definitionMeta),
      );
    } else if (isInserting) {
      context.missing(_definitionMeta);
    }
    if (data.containsKey('how_to_identify')) {
      context.handle(
        _howToIdentifyMeta,
        howToIdentify.isAcceptableOrUnknown(
          data['how_to_identify']!,
          _howToIdentifyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_howToIdentifyMeta);
    }
    if (data.containsKey('examination_technique')) {
      context.handle(
        _examinationTechniqueMeta,
        examinationTechnique.isAcceptableOrUnknown(
          data['examination_technique']!,
          _examinationTechniqueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationTechniqueMeta);
    }
    if (data.containsKey('normal_vs_abnormal')) {
      context.handle(
        _normalVsAbnormalMeta,
        normalVsAbnormal.isAcceptableOrUnknown(
          data['normal_vs_abnormal']!,
          _normalVsAbnormalMeta,
        ),
      );
    }
    if (data.containsKey('clinical_significance')) {
      context.handle(
        _clinicalSignificanceMeta,
        clinicalSignificance.isAcceptableOrUnknown(
          data['clinical_significance']!,
          _clinicalSignificanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clinicalSignificanceMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClinicalSignRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClinicalSignRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      systemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}system_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      definition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}definition'],
      )!,
      howToIdentify: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}how_to_identify'],
      )!,
      examinationTechnique: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_technique'],
      )!,
      normalVsAbnormal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normal_vs_abnormal'],
      ),
      clinicalSignificance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinical_significance'],
      )!,
      commonAssociations: $ClinicalSignsTable.$convertercommonAssociations
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}common_associations'],
            )!,
          ),
      reviewStatus: $ClinicalSignsTable.$converterreviewStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}review_status'],
        )!,
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ClinicalSignsTable createAlias(String alias) {
    return $ClinicalSignsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertercommonAssociations =
      const StringListConverter();
  static JsonTypeConverter2<ReviewStatus, String, String>
  $converterreviewStatus = const EnumNameConverter<ReviewStatus>(
    ReviewStatus.values,
  );
}

class ClinicalSignRow extends DataClass implements Insertable<ClinicalSignRow> {
  final String id;
  final String systemId;
  final String name;
  final String definition;
  final String howToIdentify;
  final String examinationTechnique;
  final String? normalVsAbnormal;
  final String clinicalSignificance;
  final List<String> commonAssociations;
  final ReviewStatus reviewStatus;
  final int sortOrder;
  const ClinicalSignRow({
    required this.id,
    required this.systemId,
    required this.name,
    required this.definition,
    required this.howToIdentify,
    required this.examinationTechnique,
    this.normalVsAbnormal,
    required this.clinicalSignificance,
    required this.commonAssociations,
    required this.reviewStatus,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['system_id'] = Variable<String>(systemId);
    map['name'] = Variable<String>(name);
    map['definition'] = Variable<String>(definition);
    map['how_to_identify'] = Variable<String>(howToIdentify);
    map['examination_technique'] = Variable<String>(examinationTechnique);
    if (!nullToAbsent || normalVsAbnormal != null) {
      map['normal_vs_abnormal'] = Variable<String>(normalVsAbnormal);
    }
    map['clinical_significance'] = Variable<String>(clinicalSignificance);
    {
      map['common_associations'] = Variable<String>(
        $ClinicalSignsTable.$convertercommonAssociations.toSql(
          commonAssociations,
        ),
      );
    }
    {
      map['review_status'] = Variable<String>(
        $ClinicalSignsTable.$converterreviewStatus.toSql(reviewStatus),
      );
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ClinicalSignsCompanion toCompanion(bool nullToAbsent) {
    return ClinicalSignsCompanion(
      id: Value(id),
      systemId: Value(systemId),
      name: Value(name),
      definition: Value(definition),
      howToIdentify: Value(howToIdentify),
      examinationTechnique: Value(examinationTechnique),
      normalVsAbnormal: normalVsAbnormal == null && nullToAbsent
          ? const Value.absent()
          : Value(normalVsAbnormal),
      clinicalSignificance: Value(clinicalSignificance),
      commonAssociations: Value(commonAssociations),
      reviewStatus: Value(reviewStatus),
      sortOrder: Value(sortOrder),
    );
  }

  factory ClinicalSignRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClinicalSignRow(
      id: serializer.fromJson<String>(json['id']),
      systemId: serializer.fromJson<String>(json['systemId']),
      name: serializer.fromJson<String>(json['name']),
      definition: serializer.fromJson<String>(json['definition']),
      howToIdentify: serializer.fromJson<String>(json['howToIdentify']),
      examinationTechnique: serializer.fromJson<String>(
        json['examinationTechnique'],
      ),
      normalVsAbnormal: serializer.fromJson<String?>(json['normalVsAbnormal']),
      clinicalSignificance: serializer.fromJson<String>(
        json['clinicalSignificance'],
      ),
      commonAssociations: serializer.fromJson<List<String>>(
        json['commonAssociations'],
      ),
      reviewStatus: $ClinicalSignsTable.$converterreviewStatus.fromJson(
        serializer.fromJson<String>(json['reviewStatus']),
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'systemId': serializer.toJson<String>(systemId),
      'name': serializer.toJson<String>(name),
      'definition': serializer.toJson<String>(definition),
      'howToIdentify': serializer.toJson<String>(howToIdentify),
      'examinationTechnique': serializer.toJson<String>(examinationTechnique),
      'normalVsAbnormal': serializer.toJson<String?>(normalVsAbnormal),
      'clinicalSignificance': serializer.toJson<String>(clinicalSignificance),
      'commonAssociations': serializer.toJson<List<String>>(commonAssociations),
      'reviewStatus': serializer.toJson<String>(
        $ClinicalSignsTable.$converterreviewStatus.toJson(reviewStatus),
      ),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ClinicalSignRow copyWith({
    String? id,
    String? systemId,
    String? name,
    String? definition,
    String? howToIdentify,
    String? examinationTechnique,
    Value<String?> normalVsAbnormal = const Value.absent(),
    String? clinicalSignificance,
    List<String>? commonAssociations,
    ReviewStatus? reviewStatus,
    int? sortOrder,
  }) => ClinicalSignRow(
    id: id ?? this.id,
    systemId: systemId ?? this.systemId,
    name: name ?? this.name,
    definition: definition ?? this.definition,
    howToIdentify: howToIdentify ?? this.howToIdentify,
    examinationTechnique: examinationTechnique ?? this.examinationTechnique,
    normalVsAbnormal: normalVsAbnormal.present
        ? normalVsAbnormal.value
        : this.normalVsAbnormal,
    clinicalSignificance: clinicalSignificance ?? this.clinicalSignificance,
    commonAssociations: commonAssociations ?? this.commonAssociations,
    reviewStatus: reviewStatus ?? this.reviewStatus,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ClinicalSignRow copyWithCompanion(ClinicalSignsCompanion data) {
    return ClinicalSignRow(
      id: data.id.present ? data.id.value : this.id,
      systemId: data.systemId.present ? data.systemId.value : this.systemId,
      name: data.name.present ? data.name.value : this.name,
      definition: data.definition.present
          ? data.definition.value
          : this.definition,
      howToIdentify: data.howToIdentify.present
          ? data.howToIdentify.value
          : this.howToIdentify,
      examinationTechnique: data.examinationTechnique.present
          ? data.examinationTechnique.value
          : this.examinationTechnique,
      normalVsAbnormal: data.normalVsAbnormal.present
          ? data.normalVsAbnormal.value
          : this.normalVsAbnormal,
      clinicalSignificance: data.clinicalSignificance.present
          ? data.clinicalSignificance.value
          : this.clinicalSignificance,
      commonAssociations: data.commonAssociations.present
          ? data.commonAssociations.value
          : this.commonAssociations,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalSignRow(')
          ..write('id: $id, ')
          ..write('systemId: $systemId, ')
          ..write('name: $name, ')
          ..write('definition: $definition, ')
          ..write('howToIdentify: $howToIdentify, ')
          ..write('examinationTechnique: $examinationTechnique, ')
          ..write('normalVsAbnormal: $normalVsAbnormal, ')
          ..write('clinicalSignificance: $clinicalSignificance, ')
          ..write('commonAssociations: $commonAssociations, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    systemId,
    name,
    definition,
    howToIdentify,
    examinationTechnique,
    normalVsAbnormal,
    clinicalSignificance,
    commonAssociations,
    reviewStatus,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClinicalSignRow &&
          other.id == this.id &&
          other.systemId == this.systemId &&
          other.name == this.name &&
          other.definition == this.definition &&
          other.howToIdentify == this.howToIdentify &&
          other.examinationTechnique == this.examinationTechnique &&
          other.normalVsAbnormal == this.normalVsAbnormal &&
          other.clinicalSignificance == this.clinicalSignificance &&
          other.commonAssociations == this.commonAssociations &&
          other.reviewStatus == this.reviewStatus &&
          other.sortOrder == this.sortOrder);
}

class ClinicalSignsCompanion extends UpdateCompanion<ClinicalSignRow> {
  final Value<String> id;
  final Value<String> systemId;
  final Value<String> name;
  final Value<String> definition;
  final Value<String> howToIdentify;
  final Value<String> examinationTechnique;
  final Value<String?> normalVsAbnormal;
  final Value<String> clinicalSignificance;
  final Value<List<String>> commonAssociations;
  final Value<ReviewStatus> reviewStatus;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ClinicalSignsCompanion({
    this.id = const Value.absent(),
    this.systemId = const Value.absent(),
    this.name = const Value.absent(),
    this.definition = const Value.absent(),
    this.howToIdentify = const Value.absent(),
    this.examinationTechnique = const Value.absent(),
    this.normalVsAbnormal = const Value.absent(),
    this.clinicalSignificance = const Value.absent(),
    this.commonAssociations = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClinicalSignsCompanion.insert({
    required String id,
    required String systemId,
    required String name,
    required String definition,
    required String howToIdentify,
    required String examinationTechnique,
    this.normalVsAbnormal = const Value.absent(),
    required String clinicalSignificance,
    required List<String> commonAssociations,
    required ReviewStatus reviewStatus,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       systemId = Value(systemId),
       name = Value(name),
       definition = Value(definition),
       howToIdentify = Value(howToIdentify),
       examinationTechnique = Value(examinationTechnique),
       clinicalSignificance = Value(clinicalSignificance),
       commonAssociations = Value(commonAssociations),
       reviewStatus = Value(reviewStatus),
       sortOrder = Value(sortOrder);
  static Insertable<ClinicalSignRow> custom({
    Expression<String>? id,
    Expression<String>? systemId,
    Expression<String>? name,
    Expression<String>? definition,
    Expression<String>? howToIdentify,
    Expression<String>? examinationTechnique,
    Expression<String>? normalVsAbnormal,
    Expression<String>? clinicalSignificance,
    Expression<String>? commonAssociations,
    Expression<String>? reviewStatus,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (systemId != null) 'system_id': systemId,
      if (name != null) 'name': name,
      if (definition != null) 'definition': definition,
      if (howToIdentify != null) 'how_to_identify': howToIdentify,
      if (examinationTechnique != null)
        'examination_technique': examinationTechnique,
      if (normalVsAbnormal != null) 'normal_vs_abnormal': normalVsAbnormal,
      if (clinicalSignificance != null)
        'clinical_significance': clinicalSignificance,
      if (commonAssociations != null) 'common_associations': commonAssociations,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClinicalSignsCompanion copyWith({
    Value<String>? id,
    Value<String>? systemId,
    Value<String>? name,
    Value<String>? definition,
    Value<String>? howToIdentify,
    Value<String>? examinationTechnique,
    Value<String?>? normalVsAbnormal,
    Value<String>? clinicalSignificance,
    Value<List<String>>? commonAssociations,
    Value<ReviewStatus>? reviewStatus,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ClinicalSignsCompanion(
      id: id ?? this.id,
      systemId: systemId ?? this.systemId,
      name: name ?? this.name,
      definition: definition ?? this.definition,
      howToIdentify: howToIdentify ?? this.howToIdentify,
      examinationTechnique: examinationTechnique ?? this.examinationTechnique,
      normalVsAbnormal: normalVsAbnormal ?? this.normalVsAbnormal,
      clinicalSignificance: clinicalSignificance ?? this.clinicalSignificance,
      commonAssociations: commonAssociations ?? this.commonAssociations,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (systemId.present) {
      map['system_id'] = Variable<String>(systemId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (definition.present) {
      map['definition'] = Variable<String>(definition.value);
    }
    if (howToIdentify.present) {
      map['how_to_identify'] = Variable<String>(howToIdentify.value);
    }
    if (examinationTechnique.present) {
      map['examination_technique'] = Variable<String>(
        examinationTechnique.value,
      );
    }
    if (normalVsAbnormal.present) {
      map['normal_vs_abnormal'] = Variable<String>(normalVsAbnormal.value);
    }
    if (clinicalSignificance.present) {
      map['clinical_significance'] = Variable<String>(
        clinicalSignificance.value,
      );
    }
    if (commonAssociations.present) {
      map['common_associations'] = Variable<String>(
        $ClinicalSignsTable.$convertercommonAssociations.toSql(
          commonAssociations.value,
        ),
      );
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(
        $ClinicalSignsTable.$converterreviewStatus.toSql(reviewStatus.value),
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalSignsCompanion(')
          ..write('id: $id, ')
          ..write('systemId: $systemId, ')
          ..write('name: $name, ')
          ..write('definition: $definition, ')
          ..write('howToIdentify: $howToIdentify, ')
          ..write('examinationTechnique: $examinationTechnique, ')
          ..write('normalVsAbnormal: $normalVsAbnormal, ')
          ..write('clinicalSignificance: $clinicalSignificance, ')
          ..write('commonAssociations: $commonAssociations, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClinicalSignExaminationLinksTable extends ClinicalSignExaminationLinks
    with
        TableInfo<
          $ClinicalSignExaminationLinksTable,
          ClinicalSignExaminationLinkRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClinicalSignExaminationLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _signIdMeta = const VerificationMeta('signId');
  @override
  late final GeneratedColumn<String> signId = GeneratedColumn<String>(
    'sign_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clinical_signs (id)',
    ),
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examinations (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [signId, examinationId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clinical_sign_examination_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClinicalSignExaminationLinkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sign_id')) {
      context.handle(
        _signIdMeta,
        signId.isAcceptableOrUnknown(data['sign_id']!, _signIdMeta),
      );
    } else if (isInserting) {
      context.missing(_signIdMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {signId, examinationId};
  @override
  ClinicalSignExaminationLinkRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClinicalSignExaminationLinkRow(
      signId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sign_id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
    );
  }

  @override
  $ClinicalSignExaminationLinksTable createAlias(String alias) {
    return $ClinicalSignExaminationLinksTable(attachedDatabase, alias);
  }
}

class ClinicalSignExaminationLinkRow extends DataClass
    implements Insertable<ClinicalSignExaminationLinkRow> {
  final String signId;
  final String examinationId;
  const ClinicalSignExaminationLinkRow({
    required this.signId,
    required this.examinationId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sign_id'] = Variable<String>(signId);
    map['examination_id'] = Variable<String>(examinationId);
    return map;
  }

  ClinicalSignExaminationLinksCompanion toCompanion(bool nullToAbsent) {
    return ClinicalSignExaminationLinksCompanion(
      signId: Value(signId),
      examinationId: Value(examinationId),
    );
  }

  factory ClinicalSignExaminationLinkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClinicalSignExaminationLinkRow(
      signId: serializer.fromJson<String>(json['signId']),
      examinationId: serializer.fromJson<String>(json['examinationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'signId': serializer.toJson<String>(signId),
      'examinationId': serializer.toJson<String>(examinationId),
    };
  }

  ClinicalSignExaminationLinkRow copyWith({
    String? signId,
    String? examinationId,
  }) => ClinicalSignExaminationLinkRow(
    signId: signId ?? this.signId,
    examinationId: examinationId ?? this.examinationId,
  );
  ClinicalSignExaminationLinkRow copyWithCompanion(
    ClinicalSignExaminationLinksCompanion data,
  ) {
    return ClinicalSignExaminationLinkRow(
      signId: data.signId.present ? data.signId.value : this.signId,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalSignExaminationLinkRow(')
          ..write('signId: $signId, ')
          ..write('examinationId: $examinationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(signId, examinationId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClinicalSignExaminationLinkRow &&
          other.signId == this.signId &&
          other.examinationId == this.examinationId);
}

class ClinicalSignExaminationLinksCompanion
    extends UpdateCompanion<ClinicalSignExaminationLinkRow> {
  final Value<String> signId;
  final Value<String> examinationId;
  final Value<int> rowid;
  const ClinicalSignExaminationLinksCompanion({
    this.signId = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClinicalSignExaminationLinksCompanion.insert({
    required String signId,
    required String examinationId,
    this.rowid = const Value.absent(),
  }) : signId = Value(signId),
       examinationId = Value(examinationId);
  static Insertable<ClinicalSignExaminationLinkRow> custom({
    Expression<String>? signId,
    Expression<String>? examinationId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (signId != null) 'sign_id': signId,
      if (examinationId != null) 'examination_id': examinationId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClinicalSignExaminationLinksCompanion copyWith({
    Value<String>? signId,
    Value<String>? examinationId,
    Value<int>? rowid,
  }) {
    return ClinicalSignExaminationLinksCompanion(
      signId: signId ?? this.signId,
      examinationId: examinationId ?? this.examinationId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (signId.present) {
      map['sign_id'] = Variable<String>(signId.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClinicalSignExaminationLinksCompanion(')
          ..write('signId: $signId, ')
          ..write('examinationId: $examinationId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaAssetsTable extends MediaAssets
    with TableInfo<$MediaAssetsTable, MediaAssetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaAssetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examinations (id)',
    ),
  );
  static const VerificationMeta _stepIdMeta = const VerificationMeta('stepId');
  @override
  late final GeneratedColumn<String> stepId = GeneratedColumn<String>(
    'step_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examination_steps (id)',
    ),
  );
  static const VerificationMeta _signIdMeta = const VerificationMeta('signId');
  @override
  late final GeneratedColumn<String> signId = GeneratedColumn<String>(
    'sign_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clinical_signs (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MediaType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MediaType>($MediaAssetsTable.$convertertype);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetPathMeta = const VerificationMeta(
    'assetPath',
  );
  @override
  late final GeneratedColumn<String> assetPath = GeneratedColumn<String>(
    'asset_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteUrlMeta = const VerificationMeta(
    'remoteUrl',
  );
  @override
  late final GeneratedColumn<String> remoteUrl = GeneratedColumn<String>(
    'remote_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPlaceholderMeta = const VerificationMeta(
    'isPlaceholder',
  );
  @override
  late final GeneratedColumn<bool> isPlaceholder = GeneratedColumn<bool>(
    'is_placeholder',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_placeholder" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> guideSteps =
      GeneratedColumn<String>(
        'guide_steps',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($MediaAssetsTable.$converterguideSteps);
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    examinationId,
    stepId,
    signId,
    type,
    title,
    caption,
    assetPath,
    remoteUrl,
    isPlaceholder,
    guideSteps,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_assets';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaAssetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    }
    if (data.containsKey('step_id')) {
      context.handle(
        _stepIdMeta,
        stepId.isAcceptableOrUnknown(data['step_id']!, _stepIdMeta),
      );
    }
    if (data.containsKey('sign_id')) {
      context.handle(
        _signIdMeta,
        signId.isAcceptableOrUnknown(data['sign_id']!, _signIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    } else if (isInserting) {
      context.missing(_captionMeta);
    }
    if (data.containsKey('asset_path')) {
      context.handle(
        _assetPathMeta,
        assetPath.isAcceptableOrUnknown(data['asset_path']!, _assetPathMeta),
      );
    }
    if (data.containsKey('remote_url')) {
      context.handle(
        _remoteUrlMeta,
        remoteUrl.isAcceptableOrUnknown(data['remote_url']!, _remoteUrlMeta),
      );
    }
    if (data.containsKey('is_placeholder')) {
      context.handle(
        _isPlaceholderMeta,
        isPlaceholder.isAcceptableOrUnknown(
          data['is_placeholder']!,
          _isPlaceholderMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaAssetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaAssetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      ),
      stepId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step_id'],
      ),
      signId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sign_id'],
      ),
      type: $MediaAssetsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      )!,
      assetPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_path'],
      ),
      remoteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_url'],
      ),
      isPlaceholder: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_placeholder'],
      )!,
      guideSteps: $MediaAssetsTable.$converterguideSteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}guide_steps'],
        )!,
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $MediaAssetsTable createAlias(String alias) {
    return $MediaAssetsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MediaType, String, String> $convertertype =
      const EnumNameConverter<MediaType>(MediaType.values);
  static TypeConverter<List<String>, String> $converterguideSteps =
      const StringListConverter();
}

class MediaAssetRow extends DataClass implements Insertable<MediaAssetRow> {
  final String id;
  final String? examinationId;
  final String? stepId;
  final String? signId;
  final MediaType type;
  final String title;
  final String caption;
  final String? assetPath;
  final String? remoteUrl;
  final bool isPlaceholder;
  final List<String> guideSteps;
  final int sortOrder;
  const MediaAssetRow({
    required this.id,
    this.examinationId,
    this.stepId,
    this.signId,
    required this.type,
    required this.title,
    required this.caption,
    this.assetPath,
    this.remoteUrl,
    required this.isPlaceholder,
    required this.guideSteps,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || examinationId != null) {
      map['examination_id'] = Variable<String>(examinationId);
    }
    if (!nullToAbsent || stepId != null) {
      map['step_id'] = Variable<String>(stepId);
    }
    if (!nullToAbsent || signId != null) {
      map['sign_id'] = Variable<String>(signId);
    }
    {
      map['type'] = Variable<String>(
        $MediaAssetsTable.$convertertype.toSql(type),
      );
    }
    map['title'] = Variable<String>(title);
    map['caption'] = Variable<String>(caption);
    if (!nullToAbsent || assetPath != null) {
      map['asset_path'] = Variable<String>(assetPath);
    }
    if (!nullToAbsent || remoteUrl != null) {
      map['remote_url'] = Variable<String>(remoteUrl);
    }
    map['is_placeholder'] = Variable<bool>(isPlaceholder);
    {
      map['guide_steps'] = Variable<String>(
        $MediaAssetsTable.$converterguideSteps.toSql(guideSteps),
      );
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  MediaAssetsCompanion toCompanion(bool nullToAbsent) {
    return MediaAssetsCompanion(
      id: Value(id),
      examinationId: examinationId == null && nullToAbsent
          ? const Value.absent()
          : Value(examinationId),
      stepId: stepId == null && nullToAbsent
          ? const Value.absent()
          : Value(stepId),
      signId: signId == null && nullToAbsent
          ? const Value.absent()
          : Value(signId),
      type: Value(type),
      title: Value(title),
      caption: Value(caption),
      assetPath: assetPath == null && nullToAbsent
          ? const Value.absent()
          : Value(assetPath),
      remoteUrl: remoteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUrl),
      isPlaceholder: Value(isPlaceholder),
      guideSteps: Value(guideSteps),
      sortOrder: Value(sortOrder),
    );
  }

  factory MediaAssetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaAssetRow(
      id: serializer.fromJson<String>(json['id']),
      examinationId: serializer.fromJson<String?>(json['examinationId']),
      stepId: serializer.fromJson<String?>(json['stepId']),
      signId: serializer.fromJson<String?>(json['signId']),
      type: $MediaAssetsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      title: serializer.fromJson<String>(json['title']),
      caption: serializer.fromJson<String>(json['caption']),
      assetPath: serializer.fromJson<String?>(json['assetPath']),
      remoteUrl: serializer.fromJson<String?>(json['remoteUrl']),
      isPlaceholder: serializer.fromJson<bool>(json['isPlaceholder']),
      guideSteps: serializer.fromJson<List<String>>(json['guideSteps']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'examinationId': serializer.toJson<String?>(examinationId),
      'stepId': serializer.toJson<String?>(stepId),
      'signId': serializer.toJson<String?>(signId),
      'type': serializer.toJson<String>(
        $MediaAssetsTable.$convertertype.toJson(type),
      ),
      'title': serializer.toJson<String>(title),
      'caption': serializer.toJson<String>(caption),
      'assetPath': serializer.toJson<String?>(assetPath),
      'remoteUrl': serializer.toJson<String?>(remoteUrl),
      'isPlaceholder': serializer.toJson<bool>(isPlaceholder),
      'guideSteps': serializer.toJson<List<String>>(guideSteps),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  MediaAssetRow copyWith({
    String? id,
    Value<String?> examinationId = const Value.absent(),
    Value<String?> stepId = const Value.absent(),
    Value<String?> signId = const Value.absent(),
    MediaType? type,
    String? title,
    String? caption,
    Value<String?> assetPath = const Value.absent(),
    Value<String?> remoteUrl = const Value.absent(),
    bool? isPlaceholder,
    List<String>? guideSteps,
    int? sortOrder,
  }) => MediaAssetRow(
    id: id ?? this.id,
    examinationId: examinationId.present
        ? examinationId.value
        : this.examinationId,
    stepId: stepId.present ? stepId.value : this.stepId,
    signId: signId.present ? signId.value : this.signId,
    type: type ?? this.type,
    title: title ?? this.title,
    caption: caption ?? this.caption,
    assetPath: assetPath.present ? assetPath.value : this.assetPath,
    remoteUrl: remoteUrl.present ? remoteUrl.value : this.remoteUrl,
    isPlaceholder: isPlaceholder ?? this.isPlaceholder,
    guideSteps: guideSteps ?? this.guideSteps,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  MediaAssetRow copyWithCompanion(MediaAssetsCompanion data) {
    return MediaAssetRow(
      id: data.id.present ? data.id.value : this.id,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      stepId: data.stepId.present ? data.stepId.value : this.stepId,
      signId: data.signId.present ? data.signId.value : this.signId,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      caption: data.caption.present ? data.caption.value : this.caption,
      assetPath: data.assetPath.present ? data.assetPath.value : this.assetPath,
      remoteUrl: data.remoteUrl.present ? data.remoteUrl.value : this.remoteUrl,
      isPlaceholder: data.isPlaceholder.present
          ? data.isPlaceholder.value
          : this.isPlaceholder,
      guideSteps: data.guideSteps.present
          ? data.guideSteps.value
          : this.guideSteps,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaAssetRow(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('stepId: $stepId, ')
          ..write('signId: $signId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('caption: $caption, ')
          ..write('assetPath: $assetPath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('isPlaceholder: $isPlaceholder, ')
          ..write('guideSteps: $guideSteps, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    examinationId,
    stepId,
    signId,
    type,
    title,
    caption,
    assetPath,
    remoteUrl,
    isPlaceholder,
    guideSteps,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaAssetRow &&
          other.id == this.id &&
          other.examinationId == this.examinationId &&
          other.stepId == this.stepId &&
          other.signId == this.signId &&
          other.type == this.type &&
          other.title == this.title &&
          other.caption == this.caption &&
          other.assetPath == this.assetPath &&
          other.remoteUrl == this.remoteUrl &&
          other.isPlaceholder == this.isPlaceholder &&
          other.guideSteps == this.guideSteps &&
          other.sortOrder == this.sortOrder);
}

class MediaAssetsCompanion extends UpdateCompanion<MediaAssetRow> {
  final Value<String> id;
  final Value<String?> examinationId;
  final Value<String?> stepId;
  final Value<String?> signId;
  final Value<MediaType> type;
  final Value<String> title;
  final Value<String> caption;
  final Value<String?> assetPath;
  final Value<String?> remoteUrl;
  final Value<bool> isPlaceholder;
  final Value<List<String>> guideSteps;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const MediaAssetsCompanion({
    this.id = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.stepId = const Value.absent(),
    this.signId = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.caption = const Value.absent(),
    this.assetPath = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.isPlaceholder = const Value.absent(),
    this.guideSteps = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaAssetsCompanion.insert({
    required String id,
    this.examinationId = const Value.absent(),
    this.stepId = const Value.absent(),
    this.signId = const Value.absent(),
    required MediaType type,
    required String title,
    required String caption,
    this.assetPath = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.isPlaceholder = const Value.absent(),
    this.guideSteps = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       title = Value(title),
       caption = Value(caption),
       sortOrder = Value(sortOrder);
  static Insertable<MediaAssetRow> custom({
    Expression<String>? id,
    Expression<String>? examinationId,
    Expression<String>? stepId,
    Expression<String>? signId,
    Expression<String>? type,
    Expression<String>? title,
    Expression<String>? caption,
    Expression<String>? assetPath,
    Expression<String>? remoteUrl,
    Expression<bool>? isPlaceholder,
    Expression<String>? guideSteps,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (examinationId != null) 'examination_id': examinationId,
      if (stepId != null) 'step_id': stepId,
      if (signId != null) 'sign_id': signId,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (caption != null) 'caption': caption,
      if (assetPath != null) 'asset_path': assetPath,
      if (remoteUrl != null) 'remote_url': remoteUrl,
      if (isPlaceholder != null) 'is_placeholder': isPlaceholder,
      if (guideSteps != null) 'guide_steps': guideSteps,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaAssetsCompanion copyWith({
    Value<String>? id,
    Value<String?>? examinationId,
    Value<String?>? stepId,
    Value<String?>? signId,
    Value<MediaType>? type,
    Value<String>? title,
    Value<String>? caption,
    Value<String?>? assetPath,
    Value<String?>? remoteUrl,
    Value<bool>? isPlaceholder,
    Value<List<String>>? guideSteps,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return MediaAssetsCompanion(
      id: id ?? this.id,
      examinationId: examinationId ?? this.examinationId,
      stepId: stepId ?? this.stepId,
      signId: signId ?? this.signId,
      type: type ?? this.type,
      title: title ?? this.title,
      caption: caption ?? this.caption,
      assetPath: assetPath ?? this.assetPath,
      remoteUrl: remoteUrl ?? this.remoteUrl,
      isPlaceholder: isPlaceholder ?? this.isPlaceholder,
      guideSteps: guideSteps ?? this.guideSteps,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (stepId.present) {
      map['step_id'] = Variable<String>(stepId.value);
    }
    if (signId.present) {
      map['sign_id'] = Variable<String>(signId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $MediaAssetsTable.$convertertype.toSql(type.value),
      );
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (assetPath.present) {
      map['asset_path'] = Variable<String>(assetPath.value);
    }
    if (remoteUrl.present) {
      map['remote_url'] = Variable<String>(remoteUrl.value);
    }
    if (isPlaceholder.present) {
      map['is_placeholder'] = Variable<bool>(isPlaceholder.value);
    }
    if (guideSteps.present) {
      map['guide_steps'] = Variable<String>(
        $MediaAssetsTable.$converterguideSteps.toSql(guideSteps.value),
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaAssetsCompanion(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('stepId: $stepId, ')
          ..write('signId: $signId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('caption: $caption, ')
          ..write('assetPath: $assetPath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('isPlaceholder: $isPlaceholder, ')
          ..write('guideSteps: $guideSteps, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InterpretationFindingsTable extends InterpretationFindings
    with TableInfo<$InterpretationFindingsTable, InterpretationFindingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InterpretationFindingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES examinations (id)',
    ),
  );
  static const VerificationMeta _findingMeta = const VerificationMeta(
    'finding',
  );
  @override
  late final GeneratedColumn<String> finding = GeneratedColumn<String>(
    'finding',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FindingCategory, String>
  category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FindingCategory>(
        $InterpretationFindingsTable.$convertercategory,
      );
  static const VerificationMeta _significanceMeta = const VerificationMeta(
    'significance',
  );
  @override
  late final GeneratedColumn<String> significance = GeneratedColumn<String>(
    'significance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkedSignIdMeta = const VerificationMeta(
    'linkedSignId',
  );
  @override
  late final GeneratedColumn<String> linkedSignId = GeneratedColumn<String>(
    'linked_sign_id',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    examinationId,
    finding,
    category,
    significance,
    linkedSignId,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'interpretation_findings';
  @override
  VerificationContext validateIntegrity(
    Insertable<InterpretationFindingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    if (data.containsKey('finding')) {
      context.handle(
        _findingMeta,
        finding.isAcceptableOrUnknown(data['finding']!, _findingMeta),
      );
    } else if (isInserting) {
      context.missing(_findingMeta);
    }
    if (data.containsKey('significance')) {
      context.handle(
        _significanceMeta,
        significance.isAcceptableOrUnknown(
          data['significance']!,
          _significanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_significanceMeta);
    }
    if (data.containsKey('linked_sign_id')) {
      context.handle(
        _linkedSignIdMeta,
        linkedSignId.isAcceptableOrUnknown(
          data['linked_sign_id']!,
          _linkedSignIdMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InterpretationFindingRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InterpretationFindingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
      finding: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}finding'],
      )!,
      category: $InterpretationFindingsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      significance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}significance'],
      )!,
      linkedSignId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_sign_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $InterpretationFindingsTable createAlias(String alias) {
    return $InterpretationFindingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FindingCategory, String, String>
  $convertercategory = const EnumNameConverter<FindingCategory>(
    FindingCategory.values,
  );
}

class InterpretationFindingRow extends DataClass
    implements Insertable<InterpretationFindingRow> {
  final String id;
  final String examinationId;
  final String finding;
  final FindingCategory category;
  final String significance;
  final String? linkedSignId;
  final int sortOrder;
  const InterpretationFindingRow({
    required this.id,
    required this.examinationId,
    required this.finding,
    required this.category,
    required this.significance,
    this.linkedSignId,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['examination_id'] = Variable<String>(examinationId);
    map['finding'] = Variable<String>(finding);
    {
      map['category'] = Variable<String>(
        $InterpretationFindingsTable.$convertercategory.toSql(category),
      );
    }
    map['significance'] = Variable<String>(significance);
    if (!nullToAbsent || linkedSignId != null) {
      map['linked_sign_id'] = Variable<String>(linkedSignId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  InterpretationFindingsCompanion toCompanion(bool nullToAbsent) {
    return InterpretationFindingsCompanion(
      id: Value(id),
      examinationId: Value(examinationId),
      finding: Value(finding),
      category: Value(category),
      significance: Value(significance),
      linkedSignId: linkedSignId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedSignId),
      sortOrder: Value(sortOrder),
    );
  }

  factory InterpretationFindingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InterpretationFindingRow(
      id: serializer.fromJson<String>(json['id']),
      examinationId: serializer.fromJson<String>(json['examinationId']),
      finding: serializer.fromJson<String>(json['finding']),
      category: $InterpretationFindingsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      significance: serializer.fromJson<String>(json['significance']),
      linkedSignId: serializer.fromJson<String?>(json['linkedSignId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'examinationId': serializer.toJson<String>(examinationId),
      'finding': serializer.toJson<String>(finding),
      'category': serializer.toJson<String>(
        $InterpretationFindingsTable.$convertercategory.toJson(category),
      ),
      'significance': serializer.toJson<String>(significance),
      'linkedSignId': serializer.toJson<String?>(linkedSignId),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  InterpretationFindingRow copyWith({
    String? id,
    String? examinationId,
    String? finding,
    FindingCategory? category,
    String? significance,
    Value<String?> linkedSignId = const Value.absent(),
    int? sortOrder,
  }) => InterpretationFindingRow(
    id: id ?? this.id,
    examinationId: examinationId ?? this.examinationId,
    finding: finding ?? this.finding,
    category: category ?? this.category,
    significance: significance ?? this.significance,
    linkedSignId: linkedSignId.present ? linkedSignId.value : this.linkedSignId,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  InterpretationFindingRow copyWithCompanion(
    InterpretationFindingsCompanion data,
  ) {
    return InterpretationFindingRow(
      id: data.id.present ? data.id.value : this.id,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      finding: data.finding.present ? data.finding.value : this.finding,
      category: data.category.present ? data.category.value : this.category,
      significance: data.significance.present
          ? data.significance.value
          : this.significance,
      linkedSignId: data.linkedSignId.present
          ? data.linkedSignId.value
          : this.linkedSignId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InterpretationFindingRow(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('finding: $finding, ')
          ..write('category: $category, ')
          ..write('significance: $significance, ')
          ..write('linkedSignId: $linkedSignId, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    examinationId,
    finding,
    category,
    significance,
    linkedSignId,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InterpretationFindingRow &&
          other.id == this.id &&
          other.examinationId == this.examinationId &&
          other.finding == this.finding &&
          other.category == this.category &&
          other.significance == this.significance &&
          other.linkedSignId == this.linkedSignId &&
          other.sortOrder == this.sortOrder);
}

class InterpretationFindingsCompanion
    extends UpdateCompanion<InterpretationFindingRow> {
  final Value<String> id;
  final Value<String> examinationId;
  final Value<String> finding;
  final Value<FindingCategory> category;
  final Value<String> significance;
  final Value<String?> linkedSignId;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const InterpretationFindingsCompanion({
    this.id = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.finding = const Value.absent(),
    this.category = const Value.absent(),
    this.significance = const Value.absent(),
    this.linkedSignId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InterpretationFindingsCompanion.insert({
    required String id,
    required String examinationId,
    required String finding,
    required FindingCategory category,
    required String significance,
    this.linkedSignId = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       examinationId = Value(examinationId),
       finding = Value(finding),
       category = Value(category),
       significance = Value(significance),
       sortOrder = Value(sortOrder);
  static Insertable<InterpretationFindingRow> custom({
    Expression<String>? id,
    Expression<String>? examinationId,
    Expression<String>? finding,
    Expression<String>? category,
    Expression<String>? significance,
    Expression<String>? linkedSignId,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (examinationId != null) 'examination_id': examinationId,
      if (finding != null) 'finding': finding,
      if (category != null) 'category': category,
      if (significance != null) 'significance': significance,
      if (linkedSignId != null) 'linked_sign_id': linkedSignId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InterpretationFindingsCompanion copyWith({
    Value<String>? id,
    Value<String>? examinationId,
    Value<String>? finding,
    Value<FindingCategory>? category,
    Value<String>? significance,
    Value<String?>? linkedSignId,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return InterpretationFindingsCompanion(
      id: id ?? this.id,
      examinationId: examinationId ?? this.examinationId,
      finding: finding ?? this.finding,
      category: category ?? this.category,
      significance: significance ?? this.significance,
      linkedSignId: linkedSignId ?? this.linkedSignId,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (finding.present) {
      map['finding'] = Variable<String>(finding.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $InterpretationFindingsTable.$convertercategory.toSql(category.value),
      );
    }
    if (significance.present) {
      map['significance'] = Variable<String>(significance.value);
    }
    if (linkedSignId.present) {
      map['linked_sign_id'] = Variable<String>(linkedSignId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InterpretationFindingsCompanion(')
          ..write('id: $id, ')
          ..write('examinationId: $examinationId, ')
          ..write('finding: $finding, ')
          ..write('category: $category, ')
          ..write('significance: $significance, ')
          ..write('linkedSignId: $linkedSignId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContentBundlesTable extends ContentBundles
    with TableInfo<$ContentBundlesTable, ContentBundleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentBundlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, version, importedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_bundles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentBundleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContentBundleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentBundleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $ContentBundlesTable createAlias(String alias) {
    return $ContentBundlesTable(attachedDatabase, alias);
  }
}

class ContentBundleRow extends DataClass
    implements Insertable<ContentBundleRow> {
  final String id;
  final int version;
  final DateTime importedAt;
  const ContentBundleRow({
    required this.id,
    required this.version,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['version'] = Variable<int>(version);
    map['imported_at'] = Variable<DateTime>(importedAt);
    return map;
  }

  ContentBundlesCompanion toCompanion(bool nullToAbsent) {
    return ContentBundlesCompanion(
      id: Value(id),
      version: Value(version),
      importedAt: Value(importedAt),
    );
  }

  factory ContentBundleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentBundleRow(
      id: serializer.fromJson<String>(json['id']),
      version: serializer.fromJson<int>(json['version']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'version': serializer.toJson<int>(version),
      'importedAt': serializer.toJson<DateTime>(importedAt),
    };
  }

  ContentBundleRow copyWith({String? id, int? version, DateTime? importedAt}) =>
      ContentBundleRow(
        id: id ?? this.id,
        version: version ?? this.version,
        importedAt: importedAt ?? this.importedAt,
      );
  ContentBundleRow copyWithCompanion(ContentBundlesCompanion data) {
    return ContentBundleRow(
      id: data.id.present ? data.id.value : this.id,
      version: data.version.present ? data.version.value : this.version,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentBundleRow(')
          ..write('id: $id, ')
          ..write('version: $version, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, version, importedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBundleRow &&
          other.id == this.id &&
          other.version == this.version &&
          other.importedAt == this.importedAt);
}

class ContentBundlesCompanion extends UpdateCompanion<ContentBundleRow> {
  final Value<String> id;
  final Value<int> version;
  final Value<DateTime> importedAt;
  final Value<int> rowid;
  const ContentBundlesCompanion({
    this.id = const Value.absent(),
    this.version = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentBundlesCompanion.insert({
    required String id,
    required int version,
    required DateTime importedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       version = Value(version),
       importedAt = Value(importedAt);
  static Insertable<ContentBundleRow> custom({
    Expression<String>? id,
    Expression<int>? version,
    Expression<DateTime>? importedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (version != null) 'version': version,
      if (importedAt != null) 'imported_at': importedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentBundlesCompanion copyWith({
    Value<String>? id,
    Value<int>? version,
    Value<DateTime>? importedAt,
    Value<int>? rowid,
  }) {
    return ContentBundlesCompanion(
      id: id ?? this.id,
      version: version ?? this.version,
      importedAt: importedAt ?? this.importedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentBundlesCompanion(')
          ..write('id: $id, ')
          ..write('version: $version, ')
          ..write('importedAt: $importedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExaminationVisitsTable extends ExaminationVisits
    with TableInfo<$ExaminationVisitsTable, ExaminationVisitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExaminationVisitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstOpenedAtMeta = const VerificationMeta(
    'firstOpenedAt',
  );
  @override
  late final GeneratedColumn<DateTime> firstOpenedAt =
      GeneratedColumn<DateTime>(
        'first_opened_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastOpenedAtMeta = const VerificationMeta(
    'lastOpenedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastOpenedAt = GeneratedColumn<DateTime>(
    'last_opened_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openCountMeta = const VerificationMeta(
    'openCount',
  );
  @override
  late final GeneratedColumn<int> openCount = GeneratedColumn<int>(
    'open_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    examinationId,
    firstOpenedAt,
    lastOpenedAt,
    openCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'examination_visits';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExaminationVisitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    if (data.containsKey('first_opened_at')) {
      context.handle(
        _firstOpenedAtMeta,
        firstOpenedAt.isAcceptableOrUnknown(
          data['first_opened_at']!,
          _firstOpenedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstOpenedAtMeta);
    }
    if (data.containsKey('last_opened_at')) {
      context.handle(
        _lastOpenedAtMeta,
        lastOpenedAt.isAcceptableOrUnknown(
          data['last_opened_at']!,
          _lastOpenedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastOpenedAtMeta);
    }
    if (data.containsKey('open_count')) {
      context.handle(
        _openCountMeta,
        openCount.isAcceptableOrUnknown(data['open_count']!, _openCountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {examinationId};
  @override
  ExaminationVisitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExaminationVisitRow(
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
      firstOpenedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_opened_at'],
      )!,
      lastOpenedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_opened_at'],
      )!,
      openCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}open_count'],
      )!,
    );
  }

  @override
  $ExaminationVisitsTable createAlias(String alias) {
    return $ExaminationVisitsTable(attachedDatabase, alias);
  }
}

class ExaminationVisitRow extends DataClass
    implements Insertable<ExaminationVisitRow> {
  final String examinationId;
  final DateTime firstOpenedAt;
  final DateTime lastOpenedAt;
  final int openCount;
  const ExaminationVisitRow({
    required this.examinationId,
    required this.firstOpenedAt,
    required this.lastOpenedAt,
    required this.openCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['examination_id'] = Variable<String>(examinationId);
    map['first_opened_at'] = Variable<DateTime>(firstOpenedAt);
    map['last_opened_at'] = Variable<DateTime>(lastOpenedAt);
    map['open_count'] = Variable<int>(openCount);
    return map;
  }

  ExaminationVisitsCompanion toCompanion(bool nullToAbsent) {
    return ExaminationVisitsCompanion(
      examinationId: Value(examinationId),
      firstOpenedAt: Value(firstOpenedAt),
      lastOpenedAt: Value(lastOpenedAt),
      openCount: Value(openCount),
    );
  }

  factory ExaminationVisitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExaminationVisitRow(
      examinationId: serializer.fromJson<String>(json['examinationId']),
      firstOpenedAt: serializer.fromJson<DateTime>(json['firstOpenedAt']),
      lastOpenedAt: serializer.fromJson<DateTime>(json['lastOpenedAt']),
      openCount: serializer.fromJson<int>(json['openCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'examinationId': serializer.toJson<String>(examinationId),
      'firstOpenedAt': serializer.toJson<DateTime>(firstOpenedAt),
      'lastOpenedAt': serializer.toJson<DateTime>(lastOpenedAt),
      'openCount': serializer.toJson<int>(openCount),
    };
  }

  ExaminationVisitRow copyWith({
    String? examinationId,
    DateTime? firstOpenedAt,
    DateTime? lastOpenedAt,
    int? openCount,
  }) => ExaminationVisitRow(
    examinationId: examinationId ?? this.examinationId,
    firstOpenedAt: firstOpenedAt ?? this.firstOpenedAt,
    lastOpenedAt: lastOpenedAt ?? this.lastOpenedAt,
    openCount: openCount ?? this.openCount,
  );
  ExaminationVisitRow copyWithCompanion(ExaminationVisitsCompanion data) {
    return ExaminationVisitRow(
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      firstOpenedAt: data.firstOpenedAt.present
          ? data.firstOpenedAt.value
          : this.firstOpenedAt,
      lastOpenedAt: data.lastOpenedAt.present
          ? data.lastOpenedAt.value
          : this.lastOpenedAt,
      openCount: data.openCount.present ? data.openCount.value : this.openCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationVisitRow(')
          ..write('examinationId: $examinationId, ')
          ..write('firstOpenedAt: $firstOpenedAt, ')
          ..write('lastOpenedAt: $lastOpenedAt, ')
          ..write('openCount: $openCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(examinationId, firstOpenedAt, lastOpenedAt, openCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExaminationVisitRow &&
          other.examinationId == this.examinationId &&
          other.firstOpenedAt == this.firstOpenedAt &&
          other.lastOpenedAt == this.lastOpenedAt &&
          other.openCount == this.openCount);
}

class ExaminationVisitsCompanion extends UpdateCompanion<ExaminationVisitRow> {
  final Value<String> examinationId;
  final Value<DateTime> firstOpenedAt;
  final Value<DateTime> lastOpenedAt;
  final Value<int> openCount;
  final Value<int> rowid;
  const ExaminationVisitsCompanion({
    this.examinationId = const Value.absent(),
    this.firstOpenedAt = const Value.absent(),
    this.lastOpenedAt = const Value.absent(),
    this.openCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExaminationVisitsCompanion.insert({
    required String examinationId,
    required DateTime firstOpenedAt,
    required DateTime lastOpenedAt,
    this.openCount = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : examinationId = Value(examinationId),
       firstOpenedAt = Value(firstOpenedAt),
       lastOpenedAt = Value(lastOpenedAt);
  static Insertable<ExaminationVisitRow> custom({
    Expression<String>? examinationId,
    Expression<DateTime>? firstOpenedAt,
    Expression<DateTime>? lastOpenedAt,
    Expression<int>? openCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (examinationId != null) 'examination_id': examinationId,
      if (firstOpenedAt != null) 'first_opened_at': firstOpenedAt,
      if (lastOpenedAt != null) 'last_opened_at': lastOpenedAt,
      if (openCount != null) 'open_count': openCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExaminationVisitsCompanion copyWith({
    Value<String>? examinationId,
    Value<DateTime>? firstOpenedAt,
    Value<DateTime>? lastOpenedAt,
    Value<int>? openCount,
    Value<int>? rowid,
  }) {
    return ExaminationVisitsCompanion(
      examinationId: examinationId ?? this.examinationId,
      firstOpenedAt: firstOpenedAt ?? this.firstOpenedAt,
      lastOpenedAt: lastOpenedAt ?? this.lastOpenedAt,
      openCount: openCount ?? this.openCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (firstOpenedAt.present) {
      map['first_opened_at'] = Variable<DateTime>(firstOpenedAt.value);
    }
    if (lastOpenedAt.present) {
      map['last_opened_at'] = Variable<DateTime>(lastOpenedAt.value);
    }
    if (openCount.present) {
      map['open_count'] = Variable<int>(openCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationVisitsCompanion(')
          ..write('examinationId: $examinationId, ')
          ..write('firstOpenedAt: $firstOpenedAt, ')
          ..write('lastOpenedAt: $lastOpenedAt, ')
          ..write('openCount: $openCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StepCompletionsTable extends StepCompletions
    with TableInfo<$StepCompletionsTable, StepCompletionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StepCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _stepIdMeta = const VerificationMeta('stepId');
  @override
  late final GeneratedColumn<String> stepId = GeneratedColumn<String>(
    'step_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examinationIdMeta = const VerificationMeta(
    'examinationId',
  );
  @override
  late final GeneratedColumn<String> examinationId = GeneratedColumn<String>(
    'examination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [stepId, examinationId, completedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'step_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StepCompletionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('step_id')) {
      context.handle(
        _stepIdMeta,
        stepId.isAcceptableOrUnknown(data['step_id']!, _stepIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stepIdMeta);
    }
    if (data.containsKey('examination_id')) {
      context.handle(
        _examinationIdMeta,
        examinationId.isAcceptableOrUnknown(
          data['examination_id']!,
          _examinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examinationIdMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {stepId};
  @override
  StepCompletionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StepCompletionRow(
      stepId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step_id'],
      )!,
      examinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examination_id'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $StepCompletionsTable createAlias(String alias) {
    return $StepCompletionsTable(attachedDatabase, alias);
  }
}

class StepCompletionRow extends DataClass
    implements Insertable<StepCompletionRow> {
  final String stepId;
  final String examinationId;
  final DateTime completedAt;
  const StepCompletionRow({
    required this.stepId,
    required this.examinationId,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['step_id'] = Variable<String>(stepId);
    map['examination_id'] = Variable<String>(examinationId);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  StepCompletionsCompanion toCompanion(bool nullToAbsent) {
    return StepCompletionsCompanion(
      stepId: Value(stepId),
      examinationId: Value(examinationId),
      completedAt: Value(completedAt),
    );
  }

  factory StepCompletionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StepCompletionRow(
      stepId: serializer.fromJson<String>(json['stepId']),
      examinationId: serializer.fromJson<String>(json['examinationId']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'stepId': serializer.toJson<String>(stepId),
      'examinationId': serializer.toJson<String>(examinationId),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  StepCompletionRow copyWith({
    String? stepId,
    String? examinationId,
    DateTime? completedAt,
  }) => StepCompletionRow(
    stepId: stepId ?? this.stepId,
    examinationId: examinationId ?? this.examinationId,
    completedAt: completedAt ?? this.completedAt,
  );
  StepCompletionRow copyWithCompanion(StepCompletionsCompanion data) {
    return StepCompletionRow(
      stepId: data.stepId.present ? data.stepId.value : this.stepId,
      examinationId: data.examinationId.present
          ? data.examinationId.value
          : this.examinationId,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StepCompletionRow(')
          ..write('stepId: $stepId, ')
          ..write('examinationId: $examinationId, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(stepId, examinationId, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StepCompletionRow &&
          other.stepId == this.stepId &&
          other.examinationId == this.examinationId &&
          other.completedAt == this.completedAt);
}

class StepCompletionsCompanion extends UpdateCompanion<StepCompletionRow> {
  final Value<String> stepId;
  final Value<String> examinationId;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const StepCompletionsCompanion({
    this.stepId = const Value.absent(),
    this.examinationId = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StepCompletionsCompanion.insert({
    required String stepId,
    required String examinationId,
    required DateTime completedAt,
    this.rowid = const Value.absent(),
  }) : stepId = Value(stepId),
       examinationId = Value(examinationId),
       completedAt = Value(completedAt);
  static Insertable<StepCompletionRow> custom({
    Expression<String>? stepId,
    Expression<String>? examinationId,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (stepId != null) 'step_id': stepId,
      if (examinationId != null) 'examination_id': examinationId,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StepCompletionsCompanion copyWith({
    Value<String>? stepId,
    Value<String>? examinationId,
    Value<DateTime>? completedAt,
    Value<int>? rowid,
  }) {
    return StepCompletionsCompanion(
      stepId: stepId ?? this.stepId,
      examinationId: examinationId ?? this.examinationId,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (stepId.present) {
      map['step_id'] = Variable<String>(stepId.value);
    }
    if (examinationId.present) {
      map['examination_id'] = Variable<String>(examinationId.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StepCompletionsCompanion(')
          ..write('stepId: $stepId, ')
          ..write('examinationId: $examinationId, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _settingValueMeta = const VerificationMeta(
    'settingValue',
  );
  @override
  late final GeneratedColumn<String> settingValue = GeneratedColumn<String>(
    'setting_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [settingKey, settingValue];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('setting_value')) {
      context.handle(
        _settingValueMeta,
        settingValue.isAcceptableOrUnknown(
          data['setting_value']!,
          _settingValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingValueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {settingKey};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      settingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_key'],
      )!,
      settingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String settingKey;
  final String settingValue;
  const AppSettingRow({required this.settingKey, required this.settingValue});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['setting_key'] = Variable<String>(settingKey);
    map['setting_value'] = Variable<String>(settingValue);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      settingKey: Value(settingKey),
      settingValue: Value(settingValue),
    );
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      settingKey: serializer.fromJson<String>(json['settingKey']),
      settingValue: serializer.fromJson<String>(json['settingValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'settingKey': serializer.toJson<String>(settingKey),
      'settingValue': serializer.toJson<String>(settingValue),
    };
  }

  AppSettingRow copyWith({String? settingKey, String? settingValue}) =>
      AppSettingRow(
        settingKey: settingKey ?? this.settingKey,
        settingValue: settingValue ?? this.settingValue,
      );
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      settingKey: data.settingKey.present
          ? data.settingKey.value
          : this.settingKey,
      settingValue: data.settingValue.present
          ? data.settingValue.value
          : this.settingValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(settingKey, settingValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.settingKey == this.settingKey &&
          other.settingValue == this.settingValue);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> settingKey;
  final Value<String> settingValue;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.settingKey = const Value.absent(),
    this.settingValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String settingKey,
    required String settingValue,
    this.rowid = const Value.absent(),
  }) : settingKey = Value(settingKey),
       settingValue = Value(settingValue);
  static Insertable<AppSettingRow> custom({
    Expression<String>? settingKey,
    Expression<String>? settingValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (settingKey != null) 'setting_key': settingKey,
      if (settingValue != null) 'setting_value': settingValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? settingKey,
    Value<String>? settingValue,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      settingKey: settingKey ?? this.settingKey,
      settingValue: settingValue ?? this.settingValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (settingValue.present) {
      map['setting_value'] = Variable<String>(settingValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClinicalSystemsTable clinicalSystems = $ClinicalSystemsTable(
    this,
  );
  late final $ExaminationsTable examinations = $ExaminationsTable(this);
  late final $LearningObjectivesTable learningObjectives =
      $LearningObjectivesTable(this);
  late final $ExaminationSectionsTable examinationSections =
      $ExaminationSectionsTable(this);
  late final $ExaminationStepsTable examinationSteps = $ExaminationStepsTable(
    this,
  );
  late final $ClinicalSignsTable clinicalSigns = $ClinicalSignsTable(this);
  late final $ClinicalSignExaminationLinksTable clinicalSignExaminationLinks =
      $ClinicalSignExaminationLinksTable(this);
  late final $MediaAssetsTable mediaAssets = $MediaAssetsTable(this);
  late final $InterpretationFindingsTable interpretationFindings =
      $InterpretationFindingsTable(this);
  late final $ContentBundlesTable contentBundles = $ContentBundlesTable(this);
  late final $ExaminationVisitsTable examinationVisits =
      $ExaminationVisitsTable(this);
  late final $StepCompletionsTable stepCompletions = $StepCompletionsTable(
    this,
  );
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clinicalSystems,
    examinations,
    learningObjectives,
    examinationSections,
    examinationSteps,
    clinicalSigns,
    clinicalSignExaminationLinks,
    mediaAssets,
    interpretationFindings,
    contentBundles,
    examinationVisits,
    stepCompletions,
    appSettings,
  ];
}

typedef $$ClinicalSystemsTableCreateCompanionBuilder =
    ClinicalSystemsCompanion Function({
      required String id,
      required String name,
      required String summary,
      required String iconKey,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$ClinicalSystemsTableUpdateCompanionBuilder =
    ClinicalSystemsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> summary,
      Value<String> iconKey,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$ClinicalSystemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClinicalSystemsTable,
          ClinicalSystemRow
        > {
  $$ClinicalSystemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ExaminationsTable, List<ExaminationRow>>
  _examinationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examinations,
    aliasName: 'clinical_systems__id__examinations__system_id',
  );

  $$ExaminationsTableProcessedTableManager get examinationsRefs {
    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.systemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_examinationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ClinicalSignsTable, List<ClinicalSignRow>>
  _clinicalSignsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.clinicalSigns,
    aliasName: 'clinical_systems__id__clinical_signs__system_id',
  );

  $$ClinicalSignsTableProcessedTableManager get clinicalSignsRefs {
    final manager = $$ClinicalSignsTableTableManager(
      $_db,
      $_db.clinicalSigns,
    ).filter((f) => f.systemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_clinicalSignsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClinicalSystemsTableFilterComposer
    extends Composer<_$AppDatabase, $ClinicalSystemsTable> {
  $$ClinicalSystemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> examinationsRefs(
    Expression<bool> Function($$ExaminationsTableFilterComposer f) f,
  ) {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.systemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> clinicalSignsRefs(
    Expression<bool> Function($$ClinicalSignsTableFilterComposer f) f,
  ) {
    final $$ClinicalSignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.systemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableFilterComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClinicalSystemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClinicalSystemsTable> {
  $$ClinicalSystemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClinicalSystemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClinicalSystemsTable> {
  $$ClinicalSystemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> examinationsRefs<T extends Object>(
    Expression<T> Function($$ExaminationsTableAnnotationComposer a) f,
  ) {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.systemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> clinicalSignsRefs<T extends Object>(
    Expression<T> Function($$ClinicalSignsTableAnnotationComposer a) f,
  ) {
    final $$ClinicalSignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.systemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableAnnotationComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClinicalSystemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClinicalSystemsTable,
          ClinicalSystemRow,
          $$ClinicalSystemsTableFilterComposer,
          $$ClinicalSystemsTableOrderingComposer,
          $$ClinicalSystemsTableAnnotationComposer,
          $$ClinicalSystemsTableCreateCompanionBuilder,
          $$ClinicalSystemsTableUpdateCompanionBuilder,
          (ClinicalSystemRow, $$ClinicalSystemsTableReferences),
          ClinicalSystemRow,
          PrefetchHooks Function({
            bool examinationsRefs,
            bool clinicalSignsRefs,
          })
        > {
  $$ClinicalSystemsTableTableManager(
    _$AppDatabase db,
    $ClinicalSystemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClinicalSystemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClinicalSystemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClinicalSystemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClinicalSystemsCompanion(
                id: id,
                name: name,
                summary: summary,
                iconKey: iconKey,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String summary,
                required String iconKey,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => ClinicalSystemsCompanion.insert(
                id: id,
                name: name,
                summary: summary,
                iconKey: iconKey,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClinicalSystemsTable, ClinicalSystemRow>(table),
                  $$ClinicalSystemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({examinationsRefs = false, clinicalSignsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (examinationsRefs) db.examinations,
                    if (clinicalSignsRefs) db.clinicalSigns,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (examinationsRefs)
                        await $_getPrefetchedDataByColumns<
                          ClinicalSystemRow,
                          $ClinicalSystemsTable,
                          ExaminationRow,
                          $ExaminationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClinicalSystemsTableReferences
                              ._examinationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClinicalSystemsTableReferences(
                                db,
                                table,
                                p0,
                              ).examinationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'system_id',
                          typedResults: items,
                        ),
                      if (clinicalSignsRefs)
                        await $_getPrefetchedDataByColumns<
                          ClinicalSystemRow,
                          $ClinicalSystemsTable,
                          ClinicalSignRow,
                          $ClinicalSignsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClinicalSystemsTableReferences
                              ._clinicalSignsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClinicalSystemsTableReferences(
                                db,
                                table,
                                p0,
                              ).clinicalSignsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'system_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClinicalSystemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClinicalSystemsTable,
      ClinicalSystemRow,
      $$ClinicalSystemsTableFilterComposer,
      $$ClinicalSystemsTableOrderingComposer,
      $$ClinicalSystemsTableAnnotationComposer,
      $$ClinicalSystemsTableCreateCompanionBuilder,
      $$ClinicalSystemsTableUpdateCompanionBuilder,
      (ClinicalSystemRow, $$ClinicalSystemsTableReferences),
      ClinicalSystemRow,
      PrefetchHooks Function({bool examinationsRefs, bool clinicalSignsRefs})
    >;
typedef $$ExaminationsTableCreateCompanionBuilder =
    ExaminationsCompanion Function({
      required String id,
      required String systemId,
      required String title,
      required String description,
      required String clinicalPurpose,
      required int estimatedMinutes,
      required Difficulty difficulty,
      Value<bool> isFocused,
      Value<List<String>> equipment,
      required List<String> completionSteps,
      required ReviewStatus reviewStatus,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$ExaminationsTableUpdateCompanionBuilder =
    ExaminationsCompanion Function({
      Value<String> id,
      Value<String> systemId,
      Value<String> title,
      Value<String> description,
      Value<String> clinicalPurpose,
      Value<int> estimatedMinutes,
      Value<Difficulty> difficulty,
      Value<bool> isFocused,
      Value<List<String>> equipment,
      Value<List<String>> completionSteps,
      Value<ReviewStatus> reviewStatus,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$ExaminationsTableReferences
    extends BaseReferences<_$AppDatabase, $ExaminationsTable, ExaminationRow> {
  $$ExaminationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClinicalSystemsTable _systemIdTable(_$AppDatabase db) => db
      .clinicalSystems
      .createAlias('examinations__system_id__clinical_systems__id');

  $$ClinicalSystemsTableProcessedTableManager get systemId {
    final $_column = $_itemColumn<String>('system_id')!;

    final manager = $$ClinicalSystemsTableTableManager(
      $_db,
      $_db.clinicalSystems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_systemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $LearningObjectivesTable,
    List<LearningObjectiveRow>
  >
  _learningObjectivesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.learningObjectives,
        aliasName: 'examinations__id__learning_objectives__examination_id',
      );

  $$LearningObjectivesTableProcessedTableManager get learningObjectivesRefs {
    final manager = $$LearningObjectivesTableTableManager(
      $_db,
      $_db.learningObjectives,
    ).filter((f) => f.examinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _learningObjectivesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExaminationSectionsTable,
    List<ExaminationSectionRow>
  >
  _examinationSectionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.examinationSections,
        aliasName: 'examinations__id__examination_sections__examination_id',
      );

  $$ExaminationSectionsTableProcessedTableManager get examinationSectionsRefs {
    final manager = $$ExaminationSectionsTableTableManager(
      $_db,
      $_db.examinationSections,
    ).filter((f) => f.examinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _examinationSectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExaminationStepsTable, List<ExaminationStepRow>>
  _examinationStepsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examinationSteps,
    aliasName: 'examinations__id__examination_steps__examination_id',
  );

  $$ExaminationStepsTableProcessedTableManager get examinationStepsRefs {
    final manager = $$ExaminationStepsTableTableManager(
      $_db,
      $_db.examinationSteps,
    ).filter((f) => f.examinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _examinationStepsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ClinicalSignExaminationLinksTable,
    List<ClinicalSignExaminationLinkRow>
  >
  _clinicalSignExaminationLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.clinicalSignExaminationLinks,
        aliasName:
            'examinations__id__clinical_sign_examination_links__examination_id',
      );

  $$ClinicalSignExaminationLinksTableProcessedTableManager
  get clinicalSignExaminationLinksRefs {
    final manager = $$ClinicalSignExaminationLinksTableTableManager(
      $_db,
      $_db.clinicalSignExaminationLinks,
    ).filter((f) => f.examinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _clinicalSignExaminationLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaAssetsTable, List<MediaAssetRow>>
  _mediaAssetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAssets,
    aliasName: 'examinations__id__media_assets__examination_id',
  );

  $$MediaAssetsTableProcessedTableManager get mediaAssetsRefs {
    final manager = $$MediaAssetsTableTableManager(
      $_db,
      $_db.mediaAssets,
    ).filter((f) => f.examinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaAssetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InterpretationFindingsTable,
    List<InterpretationFindingRow>
  >
  _interpretationFindingsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.interpretationFindings,
        aliasName: 'examinations__id__interpretation_findings__examination_id',
      );

  $$InterpretationFindingsTableProcessedTableManager
  get interpretationFindingsRefs {
    final manager = $$InterpretationFindingsTableTableManager(
      $_db,
      $_db.interpretationFindings,
    ).filter((f) => f.examinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _interpretationFindingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExaminationsTableFilterComposer
    extends Composer<_$AppDatabase, $ExaminationsTable> {
  $$ExaminationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicalPurpose => $composableBuilder(
    column: $table.clinicalPurpose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedMinutes => $composableBuilder(
    column: $table.estimatedMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Difficulty, Difficulty, String>
  get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isFocused => $composableBuilder(
    column: $table.isFocused,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get completionSteps => $composableBuilder(
    column: $table.completionSteps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ReviewStatus, ReviewStatus, String>
  get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ClinicalSystemsTableFilterComposer get systemId {
    final $$ClinicalSystemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.systemId,
      referencedTable: $db.clinicalSystems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSystemsTableFilterComposer(
            $db: $db,
            $table: $db.clinicalSystems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> learningObjectivesRefs(
    Expression<bool> Function($$LearningObjectivesTableFilterComposer f) f,
  ) {
    final $$LearningObjectivesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.learningObjectives,
      getReferencedColumn: (t) => t.examinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningObjectivesTableFilterComposer(
            $db: $db,
            $table: $db.learningObjectives,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> examinationSectionsRefs(
    Expression<bool> Function($$ExaminationSectionsTableFilterComposer f) f,
  ) {
    final $$ExaminationSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinationSections,
      getReferencedColumn: (t) => t.examinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationSectionsTableFilterComposer(
            $db: $db,
            $table: $db.examinationSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> examinationStepsRefs(
    Expression<bool> Function($$ExaminationStepsTableFilterComposer f) f,
  ) {
    final $$ExaminationStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.examinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableFilterComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> clinicalSignExaminationLinksRefs(
    Expression<bool> Function(
      $$ClinicalSignExaminationLinksTableFilterComposer f,
    )
    f,
  ) {
    final $$ClinicalSignExaminationLinksTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clinicalSignExaminationLinks,
          getReferencedColumn: (t) => t.examinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClinicalSignExaminationLinksTableFilterComposer(
                $db: $db,
                $table: $db.clinicalSignExaminationLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> mediaAssetsRefs(
    Expression<bool> Function($$MediaAssetsTableFilterComposer f) f,
  ) {
    final $$MediaAssetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.examinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> interpretationFindingsRefs(
    Expression<bool> Function($$InterpretationFindingsTableFilterComposer f) f,
  ) {
    final $$InterpretationFindingsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.interpretationFindings,
          getReferencedColumn: (t) => t.examinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InterpretationFindingsTableFilterComposer(
                $db: $db,
                $table: $db.interpretationFindings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExaminationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExaminationsTable> {
  $$ExaminationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicalPurpose => $composableBuilder(
    column: $table.clinicalPurpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedMinutes => $composableBuilder(
    column: $table.estimatedMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFocused => $composableBuilder(
    column: $table.isFocused,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completionSteps => $composableBuilder(
    column: $table.completionSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClinicalSystemsTableOrderingComposer get systemId {
    final $$ClinicalSystemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.systemId,
      referencedTable: $db.clinicalSystems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSystemsTableOrderingComposer(
            $db: $db,
            $table: $db.clinicalSystems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExaminationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExaminationsTable> {
  $$ExaminationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinicalPurpose => $composableBuilder(
    column: $table.clinicalPurpose,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedMinutes => $composableBuilder(
    column: $table.estimatedMinutes,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Difficulty, String> get difficulty =>
      $composableBuilder(
        column: $table.difficulty,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isFocused =>
      $composableBuilder(column: $table.isFocused, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get completionSteps =>
      $composableBuilder(
        column: $table.completionSteps,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<ReviewStatus, String> get reviewStatus =>
      $composableBuilder(
        column: $table.reviewStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ClinicalSystemsTableAnnotationComposer get systemId {
    final $$ClinicalSystemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.systemId,
      referencedTable: $db.clinicalSystems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSystemsTableAnnotationComposer(
            $db: $db,
            $table: $db.clinicalSystems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> learningObjectivesRefs<T extends Object>(
    Expression<T> Function($$LearningObjectivesTableAnnotationComposer a) f,
  ) {
    final $$LearningObjectivesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.learningObjectives,
          getReferencedColumn: (t) => t.examinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LearningObjectivesTableAnnotationComposer(
                $db: $db,
                $table: $db.learningObjectives,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> examinationSectionsRefs<T extends Object>(
    Expression<T> Function($$ExaminationSectionsTableAnnotationComposer a) f,
  ) {
    final $$ExaminationSectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.examinationSections,
          getReferencedColumn: (t) => t.examinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExaminationSectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.examinationSections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> examinationStepsRefs<T extends Object>(
    Expression<T> Function($$ExaminationStepsTableAnnotationComposer a) f,
  ) {
    final $$ExaminationStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.examinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> clinicalSignExaminationLinksRefs<T extends Object>(
    Expression<T> Function(
      $$ClinicalSignExaminationLinksTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ClinicalSignExaminationLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clinicalSignExaminationLinks,
          getReferencedColumn: (t) => t.examinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClinicalSignExaminationLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.clinicalSignExaminationLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mediaAssetsRefs<T extends Object>(
    Expression<T> Function($$MediaAssetsTableAnnotationComposer a) f,
  ) {
    final $$MediaAssetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.examinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> interpretationFindingsRefs<T extends Object>(
    Expression<T> Function($$InterpretationFindingsTableAnnotationComposer a) f,
  ) {
    final $$InterpretationFindingsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.interpretationFindings,
          getReferencedColumn: (t) => t.examinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InterpretationFindingsTableAnnotationComposer(
                $db: $db,
                $table: $db.interpretationFindings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExaminationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExaminationsTable,
          ExaminationRow,
          $$ExaminationsTableFilterComposer,
          $$ExaminationsTableOrderingComposer,
          $$ExaminationsTableAnnotationComposer,
          $$ExaminationsTableCreateCompanionBuilder,
          $$ExaminationsTableUpdateCompanionBuilder,
          (ExaminationRow, $$ExaminationsTableReferences),
          ExaminationRow,
          PrefetchHooks Function({
            bool systemId,
            bool learningObjectivesRefs,
            bool examinationSectionsRefs,
            bool examinationStepsRefs,
            bool clinicalSignExaminationLinksRefs,
            bool mediaAssetsRefs,
            bool interpretationFindingsRefs,
          })
        > {
  $$ExaminationsTableTableManager(_$AppDatabase db, $ExaminationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExaminationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExaminationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExaminationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> systemId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> clinicalPurpose = const Value.absent(),
                Value<int> estimatedMinutes = const Value.absent(),
                Value<Difficulty> difficulty = const Value.absent(),
                Value<bool> isFocused = const Value.absent(),
                Value<List<String>> equipment = const Value.absent(),
                Value<List<String>> completionSteps = const Value.absent(),
                Value<ReviewStatus> reviewStatus = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExaminationsCompanion(
                id: id,
                systemId: systemId,
                title: title,
                description: description,
                clinicalPurpose: clinicalPurpose,
                estimatedMinutes: estimatedMinutes,
                difficulty: difficulty,
                isFocused: isFocused,
                equipment: equipment,
                completionSteps: completionSteps,
                reviewStatus: reviewStatus,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String systemId,
                required String title,
                required String description,
                required String clinicalPurpose,
                required int estimatedMinutes,
                required Difficulty difficulty,
                Value<bool> isFocused = const Value.absent(),
                Value<List<String>> equipment = const Value.absent(),
                required List<String> completionSteps,
                required ReviewStatus reviewStatus,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => ExaminationsCompanion.insert(
                id: id,
                systemId: systemId,
                title: title,
                description: description,
                clinicalPurpose: clinicalPurpose,
                estimatedMinutes: estimatedMinutes,
                difficulty: difficulty,
                isFocused: isFocused,
                equipment: equipment,
                completionSteps: completionSteps,
                reviewStatus: reviewStatus,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExaminationsTable, ExaminationRow>(table),
                  $$ExaminationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                systemId = false,
                learningObjectivesRefs = false,
                examinationSectionsRefs = false,
                examinationStepsRefs = false,
                clinicalSignExaminationLinksRefs = false,
                mediaAssetsRefs = false,
                interpretationFindingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (learningObjectivesRefs) db.learningObjectives,
                    if (examinationSectionsRefs) db.examinationSections,
                    if (examinationStepsRefs) db.examinationSteps,
                    if (clinicalSignExaminationLinksRefs)
                      db.clinicalSignExaminationLinks,
                    if (mediaAssetsRefs) db.mediaAssets,
                    if (interpretationFindingsRefs) db.interpretationFindings,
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
                        if (systemId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.systemId,
                                    referencedTable:
                                        $$ExaminationsTableReferences
                                            ._systemIdTable(db),
                                    referencedColumn:
                                        $$ExaminationsTableReferences
                                            ._systemIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (learningObjectivesRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationRow,
                          $ExaminationsTable,
                          LearningObjectiveRow,
                          $LearningObjectivesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationsTableReferences
                              ._learningObjectivesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationsTableReferences(
                                db,
                                table,
                                p0,
                              ).learningObjectivesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'examination_id',
                          typedResults: items,
                        ),
                      if (examinationSectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationRow,
                          $ExaminationsTable,
                          ExaminationSectionRow,
                          $ExaminationSectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationsTableReferences
                              ._examinationSectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationsTableReferences(
                                db,
                                table,
                                p0,
                              ).examinationSectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'examination_id',
                          typedResults: items,
                        ),
                      if (examinationStepsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationRow,
                          $ExaminationsTable,
                          ExaminationStepRow,
                          $ExaminationStepsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationsTableReferences
                              ._examinationStepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationsTableReferences(
                                db,
                                table,
                                p0,
                              ).examinationStepsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'examination_id',
                          typedResults: items,
                        ),
                      if (clinicalSignExaminationLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationRow,
                          $ExaminationsTable,
                          ClinicalSignExaminationLinkRow,
                          $ClinicalSignExaminationLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationsTableReferences
                              ._clinicalSignExaminationLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationsTableReferences(
                                db,
                                table,
                                p0,
                              ).clinicalSignExaminationLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'examination_id',
                          typedResults: items,
                        ),
                      if (mediaAssetsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationRow,
                          $ExaminationsTable,
                          MediaAssetRow,
                          $MediaAssetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationsTableReferences
                              ._mediaAssetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAssetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'examination_id',
                          typedResults: items,
                        ),
                      if (interpretationFindingsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationRow,
                          $ExaminationsTable,
                          InterpretationFindingRow,
                          $InterpretationFindingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationsTableReferences
                              ._interpretationFindingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationsTableReferences(
                                db,
                                table,
                                p0,
                              ).interpretationFindingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'examination_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExaminationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExaminationsTable,
      ExaminationRow,
      $$ExaminationsTableFilterComposer,
      $$ExaminationsTableOrderingComposer,
      $$ExaminationsTableAnnotationComposer,
      $$ExaminationsTableCreateCompanionBuilder,
      $$ExaminationsTableUpdateCompanionBuilder,
      (ExaminationRow, $$ExaminationsTableReferences),
      ExaminationRow,
      PrefetchHooks Function({
        bool systemId,
        bool learningObjectivesRefs,
        bool examinationSectionsRefs,
        bool examinationStepsRefs,
        bool clinicalSignExaminationLinksRefs,
        bool mediaAssetsRefs,
        bool interpretationFindingsRefs,
      })
    >;
typedef $$LearningObjectivesTableCreateCompanionBuilder =
    LearningObjectivesCompanion Function({
      required String id,
      required String examinationId,
      required String objective,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$LearningObjectivesTableUpdateCompanionBuilder =
    LearningObjectivesCompanion Function({
      Value<String> id,
      Value<String> examinationId,
      Value<String> objective,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$LearningObjectivesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LearningObjectivesTable,
          LearningObjectiveRow
        > {
  $$LearningObjectivesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExaminationsTable _examinationIdTable(_$AppDatabase db) => db
      .examinations
      .createAlias('learning_objectives__examination_id__examinations__id');

  $$ExaminationsTableProcessedTableManager get examinationId {
    final $_column = $_itemColumn<String>('examination_id')!;

    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LearningObjectivesTableFilterComposer
    extends Composer<_$AppDatabase, $LearningObjectivesTable> {
  $$LearningObjectivesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objective => $composableBuilder(
    column: $table.objective,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ExaminationsTableFilterComposer get examinationId {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearningObjectivesTableOrderingComposer
    extends Composer<_$AppDatabase, $LearningObjectivesTable> {
  $$LearningObjectivesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objective => $composableBuilder(
    column: $table.objective,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExaminationsTableOrderingComposer get examinationId {
    final $$ExaminationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableOrderingComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearningObjectivesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearningObjectivesTable> {
  $$LearningObjectivesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get objective =>
      $composableBuilder(column: $table.objective, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ExaminationsTableAnnotationComposer get examinationId {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LearningObjectivesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearningObjectivesTable,
          LearningObjectiveRow,
          $$LearningObjectivesTableFilterComposer,
          $$LearningObjectivesTableOrderingComposer,
          $$LearningObjectivesTableAnnotationComposer,
          $$LearningObjectivesTableCreateCompanionBuilder,
          $$LearningObjectivesTableUpdateCompanionBuilder,
          (LearningObjectiveRow, $$LearningObjectivesTableReferences),
          LearningObjectiveRow,
          PrefetchHooks Function({bool examinationId})
        > {
  $$LearningObjectivesTableTableManager(
    _$AppDatabase db,
    $LearningObjectivesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearningObjectivesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearningObjectivesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LearningObjectivesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> examinationId = const Value.absent(),
                Value<String> objective = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearningObjectivesCompanion(
                id: id,
                examinationId: examinationId,
                objective: objective,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String examinationId,
                required String objective,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => LearningObjectivesCompanion.insert(
                id: id,
                examinationId: examinationId,
                objective: objective,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LearningObjectivesTable, LearningObjectiveRow>(
                    table,
                  ),
                  $$LearningObjectivesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({examinationId = false}) {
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
                    if (examinationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.examinationId,
                                referencedTable:
                                    $$LearningObjectivesTableReferences
                                        ._examinationIdTable(db),
                                referencedColumn:
                                    $$LearningObjectivesTableReferences
                                        ._examinationIdTable(db)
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

typedef $$LearningObjectivesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearningObjectivesTable,
      LearningObjectiveRow,
      $$LearningObjectivesTableFilterComposer,
      $$LearningObjectivesTableOrderingComposer,
      $$LearningObjectivesTableAnnotationComposer,
      $$LearningObjectivesTableCreateCompanionBuilder,
      $$LearningObjectivesTableUpdateCompanionBuilder,
      (LearningObjectiveRow, $$LearningObjectivesTableReferences),
      LearningObjectiveRow,
      PrefetchHooks Function({bool examinationId})
    >;
typedef $$ExaminationSectionsTableCreateCompanionBuilder =
    ExaminationSectionsCompanion Function({
      required String id,
      required String examinationId,
      Value<String?> parentSectionId,
      required String title,
      required String summary,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$ExaminationSectionsTableUpdateCompanionBuilder =
    ExaminationSectionsCompanion Function({
      Value<String> id,
      Value<String> examinationId,
      Value<String?> parentSectionId,
      Value<String> title,
      Value<String> summary,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$ExaminationSectionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExaminationSectionsTable,
          ExaminationSectionRow
        > {
  $$ExaminationSectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExaminationsTable _examinationIdTable(_$AppDatabase db) => db
      .examinations
      .createAlias('examination_sections__examination_id__examinations__id');

  $$ExaminationsTableProcessedTableManager get examinationId {
    final $_column = $_itemColumn<String>('examination_id')!;

    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ExaminationStepsTable, List<ExaminationStepRow>>
  _examinationStepsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examinationSteps,
    aliasName: 'examination_sections__id__examination_steps__section_id',
  );

  $$ExaminationStepsTableProcessedTableManager get examinationStepsRefs {
    final manager = $$ExaminationStepsTableTableManager(
      $_db,
      $_db.examinationSteps,
    ).filter((f) => f.sectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _examinationStepsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExaminationSectionsTableFilterComposer
    extends Composer<_$AppDatabase, $ExaminationSectionsTable> {
  $$ExaminationSectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentSectionId => $composableBuilder(
    column: $table.parentSectionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ExaminationsTableFilterComposer get examinationId {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> examinationStepsRefs(
    Expression<bool> Function($$ExaminationStepsTableFilterComposer f) f,
  ) {
    final $$ExaminationStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableFilterComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExaminationSectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExaminationSectionsTable> {
  $$ExaminationSectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentSectionId => $composableBuilder(
    column: $table.parentSectionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExaminationsTableOrderingComposer get examinationId {
    final $$ExaminationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableOrderingComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExaminationSectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExaminationSectionsTable> {
  $$ExaminationSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get parentSectionId => $composableBuilder(
    column: $table.parentSectionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ExaminationsTableAnnotationComposer get examinationId {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> examinationStepsRefs<T extends Object>(
    Expression<T> Function($$ExaminationStepsTableAnnotationComposer a) f,
  ) {
    final $$ExaminationStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExaminationSectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExaminationSectionsTable,
          ExaminationSectionRow,
          $$ExaminationSectionsTableFilterComposer,
          $$ExaminationSectionsTableOrderingComposer,
          $$ExaminationSectionsTableAnnotationComposer,
          $$ExaminationSectionsTableCreateCompanionBuilder,
          $$ExaminationSectionsTableUpdateCompanionBuilder,
          (ExaminationSectionRow, $$ExaminationSectionsTableReferences),
          ExaminationSectionRow,
          PrefetchHooks Function({
            bool examinationId,
            bool examinationStepsRefs,
          })
        > {
  $$ExaminationSectionsTableTableManager(
    _$AppDatabase db,
    $ExaminationSectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExaminationSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExaminationSectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExaminationSectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> examinationId = const Value.absent(),
                Value<String?> parentSectionId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExaminationSectionsCompanion(
                id: id,
                examinationId: examinationId,
                parentSectionId: parentSectionId,
                title: title,
                summary: summary,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String examinationId,
                Value<String?> parentSectionId = const Value.absent(),
                required String title,
                required String summary,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => ExaminationSectionsCompanion.insert(
                id: id,
                examinationId: examinationId,
                parentSectionId: parentSectionId,
                title: title,
                summary: summary,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExaminationSectionsTable, ExaminationSectionRow>(
                    table,
                  ),
                  $$ExaminationSectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({examinationId = false, examinationStepsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (examinationStepsRefs) db.examinationSteps,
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
                        if (examinationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.examinationId,
                                    referencedTable:
                                        $$ExaminationSectionsTableReferences
                                            ._examinationIdTable(db),
                                    referencedColumn:
                                        $$ExaminationSectionsTableReferences
                                            ._examinationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (examinationStepsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationSectionRow,
                          $ExaminationSectionsTable,
                          ExaminationStepRow,
                          $ExaminationStepsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationSectionsTableReferences
                              ._examinationStepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationSectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).examinationStepsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'section_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExaminationSectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExaminationSectionsTable,
      ExaminationSectionRow,
      $$ExaminationSectionsTableFilterComposer,
      $$ExaminationSectionsTableOrderingComposer,
      $$ExaminationSectionsTableAnnotationComposer,
      $$ExaminationSectionsTableCreateCompanionBuilder,
      $$ExaminationSectionsTableUpdateCompanionBuilder,
      (ExaminationSectionRow, $$ExaminationSectionsTableReferences),
      ExaminationSectionRow,
      PrefetchHooks Function({bool examinationId, bool examinationStepsRefs})
    >;
typedef $$ExaminationStepsTableCreateCompanionBuilder =
    ExaminationStepsCompanion Function({
      required String id,
      required String examinationId,
      required String sectionId,
      required int sequenceIndex,
      required String title,
      required String cue,
      required String technique,
      Value<List<String>> techniqueSteps,
      Value<String?> patientPositioning,
      Value<String?> examinerPositioning,
      Value<String?> rationale,
      Value<String?> normal,
      required List<StepAbnormality> abnormal,
      required List<String> mistakes,
      Value<int> rowid,
    });
typedef $$ExaminationStepsTableUpdateCompanionBuilder =
    ExaminationStepsCompanion Function({
      Value<String> id,
      Value<String> examinationId,
      Value<String> sectionId,
      Value<int> sequenceIndex,
      Value<String> title,
      Value<String> cue,
      Value<String> technique,
      Value<List<String>> techniqueSteps,
      Value<String?> patientPositioning,
      Value<String?> examinerPositioning,
      Value<String?> rationale,
      Value<String?> normal,
      Value<List<StepAbnormality>> abnormal,
      Value<List<String>> mistakes,
      Value<int> rowid,
    });

final class $$ExaminationStepsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExaminationStepsTable,
          ExaminationStepRow
        > {
  $$ExaminationStepsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExaminationsTable _examinationIdTable(_$AppDatabase db) => db
      .examinations
      .createAlias('examination_steps__examination_id__examinations__id');

  $$ExaminationsTableProcessedTableManager get examinationId {
    final $_column = $_itemColumn<String>('examination_id')!;

    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExaminationSectionsTable _sectionIdTable(_$AppDatabase db) => db
      .examinationSections
      .createAlias('examination_steps__section_id__examination_sections__id');

  $$ExaminationSectionsTableProcessedTableManager get sectionId {
    final $_column = $_itemColumn<String>('section_id')!;

    final manager = $$ExaminationSectionsTableTableManager(
      $_db,
      $_db.examinationSections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MediaAssetsTable, List<MediaAssetRow>>
  _mediaAssetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAssets,
    aliasName: 'examination_steps__id__media_assets__step_id',
  );

  $$MediaAssetsTableProcessedTableManager get mediaAssetsRefs {
    final manager = $$MediaAssetsTableTableManager(
      $_db,
      $_db.mediaAssets,
    ).filter((f) => f.stepId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaAssetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExaminationStepsTableFilterComposer
    extends Composer<_$AppDatabase, $ExaminationStepsTable> {
  $$ExaminationStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequenceIndex => $composableBuilder(
    column: $table.sequenceIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cue => $composableBuilder(
    column: $table.cue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get technique => $composableBuilder(
    column: $table.technique,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get techniqueSteps => $composableBuilder(
    column: $table.techniqueSteps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get patientPositioning => $composableBuilder(
    column: $table.patientPositioning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examinerPositioning => $composableBuilder(
    column: $table.examinerPositioning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normal => $composableBuilder(
    column: $table.normal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<StepAbnormality>,
    List<StepAbnormality>,
    String
  >
  get abnormal => $composableBuilder(
    column: $table.abnormal,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get mistakes => $composableBuilder(
    column: $table.mistakes,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ExaminationsTableFilterComposer get examinationId {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationSectionsTableFilterComposer get sectionId {
    final $$ExaminationSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.examinationSections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationSectionsTableFilterComposer(
            $db: $db,
            $table: $db.examinationSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mediaAssetsRefs(
    Expression<bool> Function($$MediaAssetsTableFilterComposer f) f,
  ) {
    final $$MediaAssetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.stepId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExaminationStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExaminationStepsTable> {
  $$ExaminationStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequenceIndex => $composableBuilder(
    column: $table.sequenceIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cue => $composableBuilder(
    column: $table.cue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get technique => $composableBuilder(
    column: $table.technique,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get techniqueSteps => $composableBuilder(
    column: $table.techniqueSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get patientPositioning => $composableBuilder(
    column: $table.patientPositioning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examinerPositioning => $composableBuilder(
    column: $table.examinerPositioning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normal => $composableBuilder(
    column: $table.normal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abnormal => $composableBuilder(
    column: $table.abnormal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mistakes => $composableBuilder(
    column: $table.mistakes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExaminationsTableOrderingComposer get examinationId {
    final $$ExaminationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableOrderingComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationSectionsTableOrderingComposer get sectionId {
    final $$ExaminationSectionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sectionId,
          referencedTable: $db.examinationSections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExaminationSectionsTableOrderingComposer(
                $db: $db,
                $table: $db.examinationSections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ExaminationStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExaminationStepsTable> {
  $$ExaminationStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sequenceIndex => $composableBuilder(
    column: $table.sequenceIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get cue =>
      $composableBuilder(column: $table.cue, builder: (column) => column);

  GeneratedColumn<String> get technique =>
      $composableBuilder(column: $table.technique, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get techniqueSteps =>
      $composableBuilder(
        column: $table.techniqueSteps,
        builder: (column) => column,
      );

  GeneratedColumn<String> get patientPositioning => $composableBuilder(
    column: $table.patientPositioning,
    builder: (column) => column,
  );

  GeneratedColumn<String> get examinerPositioning => $composableBuilder(
    column: $table.examinerPositioning,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rationale =>
      $composableBuilder(column: $table.rationale, builder: (column) => column);

  GeneratedColumn<String> get normal =>
      $composableBuilder(column: $table.normal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<StepAbnormality>, String>
  get abnormal =>
      $composableBuilder(column: $table.abnormal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get mistakes =>
      $composableBuilder(column: $table.mistakes, builder: (column) => column);

  $$ExaminationsTableAnnotationComposer get examinationId {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationSectionsTableAnnotationComposer get sectionId {
    final $$ExaminationSectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sectionId,
          referencedTable: $db.examinationSections,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExaminationSectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.examinationSections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> mediaAssetsRefs<T extends Object>(
    Expression<T> Function($$MediaAssetsTableAnnotationComposer a) f,
  ) {
    final $$MediaAssetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.stepId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExaminationStepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExaminationStepsTable,
          ExaminationStepRow,
          $$ExaminationStepsTableFilterComposer,
          $$ExaminationStepsTableOrderingComposer,
          $$ExaminationStepsTableAnnotationComposer,
          $$ExaminationStepsTableCreateCompanionBuilder,
          $$ExaminationStepsTableUpdateCompanionBuilder,
          (ExaminationStepRow, $$ExaminationStepsTableReferences),
          ExaminationStepRow,
          PrefetchHooks Function({
            bool examinationId,
            bool sectionId,
            bool mediaAssetsRefs,
          })
        > {
  $$ExaminationStepsTableTableManager(
    _$AppDatabase db,
    $ExaminationStepsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExaminationStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExaminationStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExaminationStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> examinationId = const Value.absent(),
                Value<String> sectionId = const Value.absent(),
                Value<int> sequenceIndex = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> cue = const Value.absent(),
                Value<String> technique = const Value.absent(),
                Value<List<String>> techniqueSteps = const Value.absent(),
                Value<String?> patientPositioning = const Value.absent(),
                Value<String?> examinerPositioning = const Value.absent(),
                Value<String?> rationale = const Value.absent(),
                Value<String?> normal = const Value.absent(),
                Value<List<StepAbnormality>> abnormal = const Value.absent(),
                Value<List<String>> mistakes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExaminationStepsCompanion(
                id: id,
                examinationId: examinationId,
                sectionId: sectionId,
                sequenceIndex: sequenceIndex,
                title: title,
                cue: cue,
                technique: technique,
                techniqueSteps: techniqueSteps,
                patientPositioning: patientPositioning,
                examinerPositioning: examinerPositioning,
                rationale: rationale,
                normal: normal,
                abnormal: abnormal,
                mistakes: mistakes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String examinationId,
                required String sectionId,
                required int sequenceIndex,
                required String title,
                required String cue,
                required String technique,
                Value<List<String>> techniqueSteps = const Value.absent(),
                Value<String?> patientPositioning = const Value.absent(),
                Value<String?> examinerPositioning = const Value.absent(),
                Value<String?> rationale = const Value.absent(),
                Value<String?> normal = const Value.absent(),
                required List<StepAbnormality> abnormal,
                required List<String> mistakes,
                Value<int> rowid = const Value.absent(),
              }) => ExaminationStepsCompanion.insert(
                id: id,
                examinationId: examinationId,
                sectionId: sectionId,
                sequenceIndex: sequenceIndex,
                title: title,
                cue: cue,
                technique: technique,
                techniqueSteps: techniqueSteps,
                patientPositioning: patientPositioning,
                examinerPositioning: examinerPositioning,
                rationale: rationale,
                normal: normal,
                abnormal: abnormal,
                mistakes: mistakes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExaminationStepsTable, ExaminationStepRow>(
                    table,
                  ),
                  $$ExaminationStepsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                examinationId = false,
                sectionId = false,
                mediaAssetsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mediaAssetsRefs) db.mediaAssets,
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
                        if (examinationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.examinationId,
                                    referencedTable:
                                        $$ExaminationStepsTableReferences
                                            ._examinationIdTable(db),
                                    referencedColumn:
                                        $$ExaminationStepsTableReferences
                                            ._examinationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (sectionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectionId,
                                    referencedTable:
                                        $$ExaminationStepsTableReferences
                                            ._sectionIdTable(db),
                                    referencedColumn:
                                        $$ExaminationStepsTableReferences
                                            ._sectionIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mediaAssetsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExaminationStepRow,
                          $ExaminationStepsTable,
                          MediaAssetRow,
                          $MediaAssetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExaminationStepsTableReferences
                              ._mediaAssetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExaminationStepsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAssetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'step_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExaminationStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExaminationStepsTable,
      ExaminationStepRow,
      $$ExaminationStepsTableFilterComposer,
      $$ExaminationStepsTableOrderingComposer,
      $$ExaminationStepsTableAnnotationComposer,
      $$ExaminationStepsTableCreateCompanionBuilder,
      $$ExaminationStepsTableUpdateCompanionBuilder,
      (ExaminationStepRow, $$ExaminationStepsTableReferences),
      ExaminationStepRow,
      PrefetchHooks Function({
        bool examinationId,
        bool sectionId,
        bool mediaAssetsRefs,
      })
    >;
typedef $$ClinicalSignsTableCreateCompanionBuilder =
    ClinicalSignsCompanion Function({
      required String id,
      required String systemId,
      required String name,
      required String definition,
      required String howToIdentify,
      required String examinationTechnique,
      Value<String?> normalVsAbnormal,
      required String clinicalSignificance,
      required List<String> commonAssociations,
      required ReviewStatus reviewStatus,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$ClinicalSignsTableUpdateCompanionBuilder =
    ClinicalSignsCompanion Function({
      Value<String> id,
      Value<String> systemId,
      Value<String> name,
      Value<String> definition,
      Value<String> howToIdentify,
      Value<String> examinationTechnique,
      Value<String?> normalVsAbnormal,
      Value<String> clinicalSignificance,
      Value<List<String>> commonAssociations,
      Value<ReviewStatus> reviewStatus,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$ClinicalSignsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ClinicalSignsTable, ClinicalSignRow> {
  $$ClinicalSignsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClinicalSystemsTable _systemIdTable(_$AppDatabase db) => db
      .clinicalSystems
      .createAlias('clinical_signs__system_id__clinical_systems__id');

  $$ClinicalSystemsTableProcessedTableManager get systemId {
    final $_column = $_itemColumn<String>('system_id')!;

    final manager = $$ClinicalSystemsTableTableManager(
      $_db,
      $_db.clinicalSystems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_systemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ClinicalSignExaminationLinksTable,
    List<ClinicalSignExaminationLinkRow>
  >
  _clinicalSignExaminationLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.clinicalSignExaminationLinks,
        aliasName:
            'clinical_signs__id__clinical_sign_examination_links__sign_id',
      );

  $$ClinicalSignExaminationLinksTableProcessedTableManager
  get clinicalSignExaminationLinksRefs {
    final manager = $$ClinicalSignExaminationLinksTableTableManager(
      $_db,
      $_db.clinicalSignExaminationLinks,
    ).filter((f) => f.signId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _clinicalSignExaminationLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaAssetsTable, List<MediaAssetRow>>
  _mediaAssetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAssets,
    aliasName: 'clinical_signs__id__media_assets__sign_id',
  );

  $$MediaAssetsTableProcessedTableManager get mediaAssetsRefs {
    final manager = $$MediaAssetsTableTableManager(
      $_db,
      $_db.mediaAssets,
    ).filter((f) => f.signId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaAssetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClinicalSignsTableFilterComposer
    extends Composer<_$AppDatabase, $ClinicalSignsTable> {
  $$ClinicalSignsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get howToIdentify => $composableBuilder(
    column: $table.howToIdentify,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examinationTechnique => $composableBuilder(
    column: $table.examinationTechnique,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalVsAbnormal => $composableBuilder(
    column: $table.normalVsAbnormal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicalSignificance => $composableBuilder(
    column: $table.clinicalSignificance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get commonAssociations => $composableBuilder(
    column: $table.commonAssociations,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ReviewStatus, ReviewStatus, String>
  get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ClinicalSystemsTableFilterComposer get systemId {
    final $$ClinicalSystemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.systemId,
      referencedTable: $db.clinicalSystems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSystemsTableFilterComposer(
            $db: $db,
            $table: $db.clinicalSystems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> clinicalSignExaminationLinksRefs(
    Expression<bool> Function(
      $$ClinicalSignExaminationLinksTableFilterComposer f,
    )
    f,
  ) {
    final $$ClinicalSignExaminationLinksTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clinicalSignExaminationLinks,
          getReferencedColumn: (t) => t.signId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClinicalSignExaminationLinksTableFilterComposer(
                $db: $db,
                $table: $db.clinicalSignExaminationLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> mediaAssetsRefs(
    Expression<bool> Function($$MediaAssetsTableFilterComposer f) f,
  ) {
    final $$MediaAssetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.signId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClinicalSignsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClinicalSignsTable> {
  $$ClinicalSignsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get howToIdentify => $composableBuilder(
    column: $table.howToIdentify,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examinationTechnique => $composableBuilder(
    column: $table.examinationTechnique,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalVsAbnormal => $composableBuilder(
    column: $table.normalVsAbnormal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicalSignificance => $composableBuilder(
    column: $table.clinicalSignificance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commonAssociations => $composableBuilder(
    column: $table.commonAssociations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClinicalSystemsTableOrderingComposer get systemId {
    final $$ClinicalSystemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.systemId,
      referencedTable: $db.clinicalSystems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSystemsTableOrderingComposer(
            $db: $db,
            $table: $db.clinicalSystems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClinicalSignsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClinicalSignsTable> {
  $$ClinicalSignsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get howToIdentify => $composableBuilder(
    column: $table.howToIdentify,
    builder: (column) => column,
  );

  GeneratedColumn<String> get examinationTechnique => $composableBuilder(
    column: $table.examinationTechnique,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalVsAbnormal => $composableBuilder(
    column: $table.normalVsAbnormal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinicalSignificance => $composableBuilder(
    column: $table.clinicalSignificance,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String>
  get commonAssociations => $composableBuilder(
    column: $table.commonAssociations,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ReviewStatus, String> get reviewStatus =>
      $composableBuilder(
        column: $table.reviewStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ClinicalSystemsTableAnnotationComposer get systemId {
    final $$ClinicalSystemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.systemId,
      referencedTable: $db.clinicalSystems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSystemsTableAnnotationComposer(
            $db: $db,
            $table: $db.clinicalSystems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> clinicalSignExaminationLinksRefs<T extends Object>(
    Expression<T> Function(
      $$ClinicalSignExaminationLinksTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ClinicalSignExaminationLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clinicalSignExaminationLinks,
          getReferencedColumn: (t) => t.signId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClinicalSignExaminationLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.clinicalSignExaminationLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> mediaAssetsRefs<T extends Object>(
    Expression<T> Function($$MediaAssetsTableAnnotationComposer a) f,
  ) {
    final $$MediaAssetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAssets,
      getReferencedColumn: (t) => t.signId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAssetsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAssets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClinicalSignsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClinicalSignsTable,
          ClinicalSignRow,
          $$ClinicalSignsTableFilterComposer,
          $$ClinicalSignsTableOrderingComposer,
          $$ClinicalSignsTableAnnotationComposer,
          $$ClinicalSignsTableCreateCompanionBuilder,
          $$ClinicalSignsTableUpdateCompanionBuilder,
          (ClinicalSignRow, $$ClinicalSignsTableReferences),
          ClinicalSignRow,
          PrefetchHooks Function({
            bool systemId,
            bool clinicalSignExaminationLinksRefs,
            bool mediaAssetsRefs,
          })
        > {
  $$ClinicalSignsTableTableManager(_$AppDatabase db, $ClinicalSignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClinicalSignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClinicalSignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClinicalSignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> systemId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> definition = const Value.absent(),
                Value<String> howToIdentify = const Value.absent(),
                Value<String> examinationTechnique = const Value.absent(),
                Value<String?> normalVsAbnormal = const Value.absent(),
                Value<String> clinicalSignificance = const Value.absent(),
                Value<List<String>> commonAssociations = const Value.absent(),
                Value<ReviewStatus> reviewStatus = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClinicalSignsCompanion(
                id: id,
                systemId: systemId,
                name: name,
                definition: definition,
                howToIdentify: howToIdentify,
                examinationTechnique: examinationTechnique,
                normalVsAbnormal: normalVsAbnormal,
                clinicalSignificance: clinicalSignificance,
                commonAssociations: commonAssociations,
                reviewStatus: reviewStatus,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String systemId,
                required String name,
                required String definition,
                required String howToIdentify,
                required String examinationTechnique,
                Value<String?> normalVsAbnormal = const Value.absent(),
                required String clinicalSignificance,
                required List<String> commonAssociations,
                required ReviewStatus reviewStatus,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => ClinicalSignsCompanion.insert(
                id: id,
                systemId: systemId,
                name: name,
                definition: definition,
                howToIdentify: howToIdentify,
                examinationTechnique: examinationTechnique,
                normalVsAbnormal: normalVsAbnormal,
                clinicalSignificance: clinicalSignificance,
                commonAssociations: commonAssociations,
                reviewStatus: reviewStatus,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClinicalSignsTable, ClinicalSignRow>(table),
                  $$ClinicalSignsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                systemId = false,
                clinicalSignExaminationLinksRefs = false,
                mediaAssetsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (clinicalSignExaminationLinksRefs)
                      db.clinicalSignExaminationLinks,
                    if (mediaAssetsRefs) db.mediaAssets,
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
                        if (systemId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.systemId,
                                    referencedTable:
                                        $$ClinicalSignsTableReferences
                                            ._systemIdTable(db),
                                    referencedColumn:
                                        $$ClinicalSignsTableReferences
                                            ._systemIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (clinicalSignExaminationLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          ClinicalSignRow,
                          $ClinicalSignsTable,
                          ClinicalSignExaminationLinkRow,
                          $ClinicalSignExaminationLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClinicalSignsTableReferences
                              ._clinicalSignExaminationLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClinicalSignsTableReferences(
                                db,
                                table,
                                p0,
                              ).clinicalSignExaminationLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sign_id',
                          typedResults: items,
                        ),
                      if (mediaAssetsRefs)
                        await $_getPrefetchedDataByColumns<
                          ClinicalSignRow,
                          $ClinicalSignsTable,
                          MediaAssetRow,
                          $MediaAssetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClinicalSignsTableReferences
                              ._mediaAssetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClinicalSignsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAssetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sign_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClinicalSignsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClinicalSignsTable,
      ClinicalSignRow,
      $$ClinicalSignsTableFilterComposer,
      $$ClinicalSignsTableOrderingComposer,
      $$ClinicalSignsTableAnnotationComposer,
      $$ClinicalSignsTableCreateCompanionBuilder,
      $$ClinicalSignsTableUpdateCompanionBuilder,
      (ClinicalSignRow, $$ClinicalSignsTableReferences),
      ClinicalSignRow,
      PrefetchHooks Function({
        bool systemId,
        bool clinicalSignExaminationLinksRefs,
        bool mediaAssetsRefs,
      })
    >;
typedef $$ClinicalSignExaminationLinksTableCreateCompanionBuilder =
    ClinicalSignExaminationLinksCompanion Function({
      required String signId,
      required String examinationId,
      Value<int> rowid,
    });
typedef $$ClinicalSignExaminationLinksTableUpdateCompanionBuilder =
    ClinicalSignExaminationLinksCompanion Function({
      Value<String> signId,
      Value<String> examinationId,
      Value<int> rowid,
    });

final class $$ClinicalSignExaminationLinksTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClinicalSignExaminationLinksTable,
          ClinicalSignExaminationLinkRow
        > {
  $$ClinicalSignExaminationLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClinicalSignsTable _signIdTable(_$AppDatabase db) =>
      db.clinicalSigns.createAlias(
        'clinical_sign_examination_links__sign_id__clinical_signs__id',
      );

  $$ClinicalSignsTableProcessedTableManager get signId {
    final $_column = $_itemColumn<String>('sign_id')!;

    final manager = $$ClinicalSignsTableTableManager(
      $_db,
      $_db.clinicalSigns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_signIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExaminationsTable _examinationIdTable(_$AppDatabase db) =>
      db.examinations.createAlias(
        'clinical_sign_examination_links__examination_id__examinations__id',
      );

  $$ExaminationsTableProcessedTableManager get examinationId {
    final $_column = $_itemColumn<String>('examination_id')!;

    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ClinicalSignExaminationLinksTableFilterComposer
    extends Composer<_$AppDatabase, $ClinicalSignExaminationLinksTable> {
  $$ClinicalSignExaminationLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ClinicalSignsTableFilterComposer get signId {
    final $$ClinicalSignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.signId,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableFilterComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationsTableFilterComposer get examinationId {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClinicalSignExaminationLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $ClinicalSignExaminationLinksTable> {
  $$ClinicalSignExaminationLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ClinicalSignsTableOrderingComposer get signId {
    final $$ClinicalSignsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.signId,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableOrderingComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationsTableOrderingComposer get examinationId {
    final $$ExaminationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableOrderingComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClinicalSignExaminationLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClinicalSignExaminationLinksTable> {
  $$ClinicalSignExaminationLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ClinicalSignsTableAnnotationComposer get signId {
    final $$ClinicalSignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.signId,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableAnnotationComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationsTableAnnotationComposer get examinationId {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClinicalSignExaminationLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClinicalSignExaminationLinksTable,
          ClinicalSignExaminationLinkRow,
          $$ClinicalSignExaminationLinksTableFilterComposer,
          $$ClinicalSignExaminationLinksTableOrderingComposer,
          $$ClinicalSignExaminationLinksTableAnnotationComposer,
          $$ClinicalSignExaminationLinksTableCreateCompanionBuilder,
          $$ClinicalSignExaminationLinksTableUpdateCompanionBuilder,
          (
            ClinicalSignExaminationLinkRow,
            $$ClinicalSignExaminationLinksTableReferences,
          ),
          ClinicalSignExaminationLinkRow,
          PrefetchHooks Function({bool signId, bool examinationId})
        > {
  $$ClinicalSignExaminationLinksTableTableManager(
    _$AppDatabase db,
    $ClinicalSignExaminationLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClinicalSignExaminationLinksTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ClinicalSignExaminationLinksTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ClinicalSignExaminationLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> signId = const Value.absent(),
                Value<String> examinationId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClinicalSignExaminationLinksCompanion(
                signId: signId,
                examinationId: examinationId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String signId,
                required String examinationId,
                Value<int> rowid = const Value.absent(),
              }) => ClinicalSignExaminationLinksCompanion.insert(
                signId: signId,
                examinationId: examinationId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ClinicalSignExaminationLinksTable,
                    ClinicalSignExaminationLinkRow
                  >(table),
                  $$ClinicalSignExaminationLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({signId = false, examinationId = false}) {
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
                    if (signId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.signId,
                                referencedTable:
                                    $$ClinicalSignExaminationLinksTableReferences
                                        ._signIdTable(db),
                                referencedColumn:
                                    $$ClinicalSignExaminationLinksTableReferences
                                        ._signIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (examinationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.examinationId,
                                referencedTable:
                                    $$ClinicalSignExaminationLinksTableReferences
                                        ._examinationIdTable(db),
                                referencedColumn:
                                    $$ClinicalSignExaminationLinksTableReferences
                                        ._examinationIdTable(db)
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

typedef $$ClinicalSignExaminationLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClinicalSignExaminationLinksTable,
      ClinicalSignExaminationLinkRow,
      $$ClinicalSignExaminationLinksTableFilterComposer,
      $$ClinicalSignExaminationLinksTableOrderingComposer,
      $$ClinicalSignExaminationLinksTableAnnotationComposer,
      $$ClinicalSignExaminationLinksTableCreateCompanionBuilder,
      $$ClinicalSignExaminationLinksTableUpdateCompanionBuilder,
      (
        ClinicalSignExaminationLinkRow,
        $$ClinicalSignExaminationLinksTableReferences,
      ),
      ClinicalSignExaminationLinkRow,
      PrefetchHooks Function({bool signId, bool examinationId})
    >;
typedef $$MediaAssetsTableCreateCompanionBuilder =
    MediaAssetsCompanion Function({
      required String id,
      Value<String?> examinationId,
      Value<String?> stepId,
      Value<String?> signId,
      required MediaType type,
      required String title,
      required String caption,
      Value<String?> assetPath,
      Value<String?> remoteUrl,
      Value<bool> isPlaceholder,
      Value<List<String>> guideSteps,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$MediaAssetsTableUpdateCompanionBuilder =
    MediaAssetsCompanion Function({
      Value<String> id,
      Value<String?> examinationId,
      Value<String?> stepId,
      Value<String?> signId,
      Value<MediaType> type,
      Value<String> title,
      Value<String> caption,
      Value<String?> assetPath,
      Value<String?> remoteUrl,
      Value<bool> isPlaceholder,
      Value<List<String>> guideSteps,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$MediaAssetsTableReferences
    extends BaseReferences<_$AppDatabase, $MediaAssetsTable, MediaAssetRow> {
  $$MediaAssetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExaminationsTable _examinationIdTable(_$AppDatabase db) => db
      .examinations
      .createAlias('media_assets__examination_id__examinations__id');

  $$ExaminationsTableProcessedTableManager? get examinationId {
    final $_column = $_itemColumn<String>('examination_id');
    if ($_column == null) return null;
    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExaminationStepsTable _stepIdTable(_$AppDatabase db) => db
      .examinationSteps
      .createAlias('media_assets__step_id__examination_steps__id');

  $$ExaminationStepsTableProcessedTableManager? get stepId {
    final $_column = $_itemColumn<String>('step_id');
    if ($_column == null) return null;
    final manager = $$ExaminationStepsTableTableManager(
      $_db,
      $_db.examinationSteps,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stepIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ClinicalSignsTable _signIdTable(_$AppDatabase db) =>
      db.clinicalSigns.createAlias('media_assets__sign_id__clinical_signs__id');

  $$ClinicalSignsTableProcessedTableManager? get signId {
    final $_column = $_itemColumn<String>('sign_id');
    if ($_column == null) return null;
    final manager = $$ClinicalSignsTableTableManager(
      $_db,
      $_db.clinicalSigns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_signIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MediaAssetsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaAssetsTable> {
  $$MediaAssetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MediaType, MediaType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetPath => $composableBuilder(
    column: $table.assetPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteUrl => $composableBuilder(
    column: $table.remoteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPlaceholder => $composableBuilder(
    column: $table.isPlaceholder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get guideSteps => $composableBuilder(
    column: $table.guideSteps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ExaminationsTableFilterComposer get examinationId {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationStepsTableFilterComposer get stepId {
    final $$ExaminationStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stepId,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableFilterComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClinicalSignsTableFilterComposer get signId {
    final $$ClinicalSignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.signId,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableFilterComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAssetsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaAssetsTable> {
  $$MediaAssetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetPath => $composableBuilder(
    column: $table.assetPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteUrl => $composableBuilder(
    column: $table.remoteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPlaceholder => $composableBuilder(
    column: $table.isPlaceholder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guideSteps => $composableBuilder(
    column: $table.guideSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExaminationsTableOrderingComposer get examinationId {
    final $$ExaminationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableOrderingComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationStepsTableOrderingComposer get stepId {
    final $$ExaminationStepsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stepId,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableOrderingComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClinicalSignsTableOrderingComposer get signId {
    final $$ClinicalSignsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.signId,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableOrderingComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAssetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaAssetsTable> {
  $$MediaAssetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MediaType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<String> get assetPath =>
      $composableBuilder(column: $table.assetPath, builder: (column) => column);

  GeneratedColumn<String> get remoteUrl =>
      $composableBuilder(column: $table.remoteUrl, builder: (column) => column);

  GeneratedColumn<bool> get isPlaceholder => $composableBuilder(
    column: $table.isPlaceholder,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get guideSteps =>
      $composableBuilder(
        column: $table.guideSteps,
        builder: (column) => column,
      );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ExaminationsTableAnnotationComposer get examinationId {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExaminationStepsTableAnnotationComposer get stepId {
    final $$ExaminationStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stepId,
      referencedTable: $db.examinationSteps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinationSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ClinicalSignsTableAnnotationComposer get signId {
    final $$ClinicalSignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.signId,
      referencedTable: $db.clinicalSigns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClinicalSignsTableAnnotationComposer(
            $db: $db,
            $table: $db.clinicalSigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAssetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaAssetsTable,
          MediaAssetRow,
          $$MediaAssetsTableFilterComposer,
          $$MediaAssetsTableOrderingComposer,
          $$MediaAssetsTableAnnotationComposer,
          $$MediaAssetsTableCreateCompanionBuilder,
          $$MediaAssetsTableUpdateCompanionBuilder,
          (MediaAssetRow, $$MediaAssetsTableReferences),
          MediaAssetRow,
          PrefetchHooks Function({bool examinationId, bool stepId, bool signId})
        > {
  $$MediaAssetsTableTableManager(_$AppDatabase db, $MediaAssetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaAssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaAssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaAssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> examinationId = const Value.absent(),
                Value<String?> stepId = const Value.absent(),
                Value<String?> signId = const Value.absent(),
                Value<MediaType> type = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<String?> assetPath = const Value.absent(),
                Value<String?> remoteUrl = const Value.absent(),
                Value<bool> isPlaceholder = const Value.absent(),
                Value<List<String>> guideSteps = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaAssetsCompanion(
                id: id,
                examinationId: examinationId,
                stepId: stepId,
                signId: signId,
                type: type,
                title: title,
                caption: caption,
                assetPath: assetPath,
                remoteUrl: remoteUrl,
                isPlaceholder: isPlaceholder,
                guideSteps: guideSteps,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> examinationId = const Value.absent(),
                Value<String?> stepId = const Value.absent(),
                Value<String?> signId = const Value.absent(),
                required MediaType type,
                required String title,
                required String caption,
                Value<String?> assetPath = const Value.absent(),
                Value<String?> remoteUrl = const Value.absent(),
                Value<bool> isPlaceholder = const Value.absent(),
                Value<List<String>> guideSteps = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => MediaAssetsCompanion.insert(
                id: id,
                examinationId: examinationId,
                stepId: stepId,
                signId: signId,
                type: type,
                title: title,
                caption: caption,
                assetPath: assetPath,
                remoteUrl: remoteUrl,
                isPlaceholder: isPlaceholder,
                guideSteps: guideSteps,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaAssetsTable, MediaAssetRow>(table),
                  $$MediaAssetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({examinationId = false, stepId = false, signId = false}) {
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
                        if (examinationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.examinationId,
                                    referencedTable:
                                        $$MediaAssetsTableReferences
                                            ._examinationIdTable(db),
                                    referencedColumn:
                                        $$MediaAssetsTableReferences
                                            ._examinationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (stepId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.stepId,
                                    referencedTable:
                                        $$MediaAssetsTableReferences
                                            ._stepIdTable(db),
                                    referencedColumn:
                                        $$MediaAssetsTableReferences
                                            ._stepIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (signId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.signId,
                                    referencedTable:
                                        $$MediaAssetsTableReferences
                                            ._signIdTable(db),
                                    referencedColumn:
                                        $$MediaAssetsTableReferences
                                            ._signIdTable(db)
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

typedef $$MediaAssetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaAssetsTable,
      MediaAssetRow,
      $$MediaAssetsTableFilterComposer,
      $$MediaAssetsTableOrderingComposer,
      $$MediaAssetsTableAnnotationComposer,
      $$MediaAssetsTableCreateCompanionBuilder,
      $$MediaAssetsTableUpdateCompanionBuilder,
      (MediaAssetRow, $$MediaAssetsTableReferences),
      MediaAssetRow,
      PrefetchHooks Function({bool examinationId, bool stepId, bool signId})
    >;
typedef $$InterpretationFindingsTableCreateCompanionBuilder =
    InterpretationFindingsCompanion Function({
      required String id,
      required String examinationId,
      required String finding,
      required FindingCategory category,
      required String significance,
      Value<String?> linkedSignId,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$InterpretationFindingsTableUpdateCompanionBuilder =
    InterpretationFindingsCompanion Function({
      Value<String> id,
      Value<String> examinationId,
      Value<String> finding,
      Value<FindingCategory> category,
      Value<String> significance,
      Value<String?> linkedSignId,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$InterpretationFindingsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InterpretationFindingsTable,
          InterpretationFindingRow
        > {
  $$InterpretationFindingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExaminationsTable _examinationIdTable(_$AppDatabase db) => db
      .examinations
      .createAlias('interpretation_findings__examination_id__examinations__id');

  $$ExaminationsTableProcessedTableManager get examinationId {
    final $_column = $_itemColumn<String>('examination_id')!;

    final manager = $$ExaminationsTableTableManager(
      $_db,
      $_db.examinations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InterpretationFindingsTableFilterComposer
    extends Composer<_$AppDatabase, $InterpretationFindingsTable> {
  $$InterpretationFindingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get finding => $composableBuilder(
    column: $table.finding,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FindingCategory, FindingCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get significance => $composableBuilder(
    column: $table.significance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedSignId => $composableBuilder(
    column: $table.linkedSignId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ExaminationsTableFilterComposer get examinationId {
    final $$ExaminationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableFilterComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InterpretationFindingsTableOrderingComposer
    extends Composer<_$AppDatabase, $InterpretationFindingsTable> {
  $$InterpretationFindingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get finding => $composableBuilder(
    column: $table.finding,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get significance => $composableBuilder(
    column: $table.significance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedSignId => $composableBuilder(
    column: $table.linkedSignId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExaminationsTableOrderingComposer get examinationId {
    final $$ExaminationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableOrderingComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InterpretationFindingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InterpretationFindingsTable> {
  $$InterpretationFindingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get finding =>
      $composableBuilder(column: $table.finding, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FindingCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get significance => $composableBuilder(
    column: $table.significance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedSignId => $composableBuilder(
    column: $table.linkedSignId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ExaminationsTableAnnotationComposer get examinationId {
    final $$ExaminationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examinationId,
      referencedTable: $db.examinations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExaminationsTableAnnotationComposer(
            $db: $db,
            $table: $db.examinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InterpretationFindingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InterpretationFindingsTable,
          InterpretationFindingRow,
          $$InterpretationFindingsTableFilterComposer,
          $$InterpretationFindingsTableOrderingComposer,
          $$InterpretationFindingsTableAnnotationComposer,
          $$InterpretationFindingsTableCreateCompanionBuilder,
          $$InterpretationFindingsTableUpdateCompanionBuilder,
          (InterpretationFindingRow, $$InterpretationFindingsTableReferences),
          InterpretationFindingRow,
          PrefetchHooks Function({bool examinationId})
        > {
  $$InterpretationFindingsTableTableManager(
    _$AppDatabase db,
    $InterpretationFindingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InterpretationFindingsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InterpretationFindingsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InterpretationFindingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> examinationId = const Value.absent(),
                Value<String> finding = const Value.absent(),
                Value<FindingCategory> category = const Value.absent(),
                Value<String> significance = const Value.absent(),
                Value<String?> linkedSignId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InterpretationFindingsCompanion(
                id: id,
                examinationId: examinationId,
                finding: finding,
                category: category,
                significance: significance,
                linkedSignId: linkedSignId,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String examinationId,
                required String finding,
                required FindingCategory category,
                required String significance,
                Value<String?> linkedSignId = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => InterpretationFindingsCompanion.insert(
                id: id,
                examinationId: examinationId,
                finding: finding,
                category: category,
                significance: significance,
                linkedSignId: linkedSignId,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $InterpretationFindingsTable,
                    InterpretationFindingRow
                  >(table),
                  $$InterpretationFindingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({examinationId = false}) {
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
                    if (examinationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.examinationId,
                                referencedTable:
                                    $$InterpretationFindingsTableReferences
                                        ._examinationIdTable(db),
                                referencedColumn:
                                    $$InterpretationFindingsTableReferences
                                        ._examinationIdTable(db)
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

typedef $$InterpretationFindingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InterpretationFindingsTable,
      InterpretationFindingRow,
      $$InterpretationFindingsTableFilterComposer,
      $$InterpretationFindingsTableOrderingComposer,
      $$InterpretationFindingsTableAnnotationComposer,
      $$InterpretationFindingsTableCreateCompanionBuilder,
      $$InterpretationFindingsTableUpdateCompanionBuilder,
      (InterpretationFindingRow, $$InterpretationFindingsTableReferences),
      InterpretationFindingRow,
      PrefetchHooks Function({bool examinationId})
    >;
typedef $$ContentBundlesTableCreateCompanionBuilder =
    ContentBundlesCompanion Function({
      required String id,
      required int version,
      required DateTime importedAt,
      Value<int> rowid,
    });
typedef $$ContentBundlesTableUpdateCompanionBuilder =
    ContentBundlesCompanion Function({
      Value<String> id,
      Value<int> version,
      Value<DateTime> importedAt,
      Value<int> rowid,
    });

class $$ContentBundlesTableFilterComposer
    extends Composer<_$AppDatabase, $ContentBundlesTable> {
  $$ContentBundlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentBundlesTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentBundlesTable> {
  $$ContentBundlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentBundlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentBundlesTable> {
  $$ContentBundlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );
}

class $$ContentBundlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentBundlesTable,
          ContentBundleRow,
          $$ContentBundlesTableFilterComposer,
          $$ContentBundlesTableOrderingComposer,
          $$ContentBundlesTableAnnotationComposer,
          $$ContentBundlesTableCreateCompanionBuilder,
          $$ContentBundlesTableUpdateCompanionBuilder,
          (
            ContentBundleRow,
            BaseReferences<
              _$AppDatabase,
              $ContentBundlesTable,
              ContentBundleRow
            >,
          ),
          ContentBundleRow,
          PrefetchHooks Function()
        > {
  $$ContentBundlesTableTableManager(
    _$AppDatabase db,
    $ContentBundlesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentBundlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentBundlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentBundlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentBundlesCompanion(
                id: id,
                version: version,
                importedAt: importedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int version,
                required DateTime importedAt,
                Value<int> rowid = const Value.absent(),
              }) => ContentBundlesCompanion.insert(
                id: id,
                version: version,
                importedAt: importedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContentBundlesTable, ContentBundleRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ContentBundlesTable,
                    ContentBundleRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentBundlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentBundlesTable,
      ContentBundleRow,
      $$ContentBundlesTableFilterComposer,
      $$ContentBundlesTableOrderingComposer,
      $$ContentBundlesTableAnnotationComposer,
      $$ContentBundlesTableCreateCompanionBuilder,
      $$ContentBundlesTableUpdateCompanionBuilder,
      (
        ContentBundleRow,
        BaseReferences<_$AppDatabase, $ContentBundlesTable, ContentBundleRow>,
      ),
      ContentBundleRow,
      PrefetchHooks Function()
    >;
typedef $$ExaminationVisitsTableCreateCompanionBuilder =
    ExaminationVisitsCompanion Function({
      required String examinationId,
      required DateTime firstOpenedAt,
      required DateTime lastOpenedAt,
      Value<int> openCount,
      Value<int> rowid,
    });
typedef $$ExaminationVisitsTableUpdateCompanionBuilder =
    ExaminationVisitsCompanion Function({
      Value<String> examinationId,
      Value<DateTime> firstOpenedAt,
      Value<DateTime> lastOpenedAt,
      Value<int> openCount,
      Value<int> rowid,
    });

class $$ExaminationVisitsTableFilterComposer
    extends Composer<_$AppDatabase, $ExaminationVisitsTable> {
  $$ExaminationVisitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get examinationId => $composableBuilder(
    column: $table.examinationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firstOpenedAt => $composableBuilder(
    column: $table.firstOpenedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastOpenedAt => $composableBuilder(
    column: $table.lastOpenedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openCount => $composableBuilder(
    column: $table.openCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExaminationVisitsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExaminationVisitsTable> {
  $$ExaminationVisitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get examinationId => $composableBuilder(
    column: $table.examinationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firstOpenedAt => $composableBuilder(
    column: $table.firstOpenedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastOpenedAt => $composableBuilder(
    column: $table.lastOpenedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openCount => $composableBuilder(
    column: $table.openCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExaminationVisitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExaminationVisitsTable> {
  $$ExaminationVisitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get examinationId => $composableBuilder(
    column: $table.examinationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firstOpenedAt => $composableBuilder(
    column: $table.firstOpenedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastOpenedAt => $composableBuilder(
    column: $table.lastOpenedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get openCount =>
      $composableBuilder(column: $table.openCount, builder: (column) => column);
}

class $$ExaminationVisitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExaminationVisitsTable,
          ExaminationVisitRow,
          $$ExaminationVisitsTableFilterComposer,
          $$ExaminationVisitsTableOrderingComposer,
          $$ExaminationVisitsTableAnnotationComposer,
          $$ExaminationVisitsTableCreateCompanionBuilder,
          $$ExaminationVisitsTableUpdateCompanionBuilder,
          (
            ExaminationVisitRow,
            BaseReferences<
              _$AppDatabase,
              $ExaminationVisitsTable,
              ExaminationVisitRow
            >,
          ),
          ExaminationVisitRow,
          PrefetchHooks Function()
        > {
  $$ExaminationVisitsTableTableManager(
    _$AppDatabase db,
    $ExaminationVisitsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExaminationVisitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExaminationVisitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExaminationVisitsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> examinationId = const Value.absent(),
                Value<DateTime> firstOpenedAt = const Value.absent(),
                Value<DateTime> lastOpenedAt = const Value.absent(),
                Value<int> openCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExaminationVisitsCompanion(
                examinationId: examinationId,
                firstOpenedAt: firstOpenedAt,
                lastOpenedAt: lastOpenedAt,
                openCount: openCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String examinationId,
                required DateTime firstOpenedAt,
                required DateTime lastOpenedAt,
                Value<int> openCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExaminationVisitsCompanion.insert(
                examinationId: examinationId,
                firstOpenedAt: firstOpenedAt,
                lastOpenedAt: lastOpenedAt,
                openCount: openCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExaminationVisitsTable, ExaminationVisitRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ExaminationVisitsTable,
                    ExaminationVisitRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExaminationVisitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExaminationVisitsTable,
      ExaminationVisitRow,
      $$ExaminationVisitsTableFilterComposer,
      $$ExaminationVisitsTableOrderingComposer,
      $$ExaminationVisitsTableAnnotationComposer,
      $$ExaminationVisitsTableCreateCompanionBuilder,
      $$ExaminationVisitsTableUpdateCompanionBuilder,
      (
        ExaminationVisitRow,
        BaseReferences<
          _$AppDatabase,
          $ExaminationVisitsTable,
          ExaminationVisitRow
        >,
      ),
      ExaminationVisitRow,
      PrefetchHooks Function()
    >;
typedef $$StepCompletionsTableCreateCompanionBuilder =
    StepCompletionsCompanion Function({
      required String stepId,
      required String examinationId,
      required DateTime completedAt,
      Value<int> rowid,
    });
typedef $$StepCompletionsTableUpdateCompanionBuilder =
    StepCompletionsCompanion Function({
      Value<String> stepId,
      Value<String> examinationId,
      Value<DateTime> completedAt,
      Value<int> rowid,
    });

class $$StepCompletionsTableFilterComposer
    extends Composer<_$AppDatabase, $StepCompletionsTable> {
  $$StepCompletionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get stepId => $composableBuilder(
    column: $table.stepId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examinationId => $composableBuilder(
    column: $table.examinationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StepCompletionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StepCompletionsTable> {
  $$StepCompletionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get stepId => $composableBuilder(
    column: $table.stepId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examinationId => $composableBuilder(
    column: $table.examinationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StepCompletionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StepCompletionsTable> {
  $$StepCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get stepId =>
      $composableBuilder(column: $table.stepId, builder: (column) => column);

  GeneratedColumn<String> get examinationId => $composableBuilder(
    column: $table.examinationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$StepCompletionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StepCompletionsTable,
          StepCompletionRow,
          $$StepCompletionsTableFilterComposer,
          $$StepCompletionsTableOrderingComposer,
          $$StepCompletionsTableAnnotationComposer,
          $$StepCompletionsTableCreateCompanionBuilder,
          $$StepCompletionsTableUpdateCompanionBuilder,
          (
            StepCompletionRow,
            BaseReferences<
              _$AppDatabase,
              $StepCompletionsTable,
              StepCompletionRow
            >,
          ),
          StepCompletionRow,
          PrefetchHooks Function()
        > {
  $$StepCompletionsTableTableManager(
    _$AppDatabase db,
    $StepCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StepCompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StepCompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StepCompletionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> stepId = const Value.absent(),
                Value<String> examinationId = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StepCompletionsCompanion(
                stepId: stepId,
                examinationId: examinationId,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String stepId,
                required String examinationId,
                required DateTime completedAt,
                Value<int> rowid = const Value.absent(),
              }) => StepCompletionsCompanion.insert(
                stepId: stepId,
                examinationId: examinationId,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StepCompletionsTable, StepCompletionRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StepCompletionsTable,
                    StepCompletionRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StepCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StepCompletionsTable,
      StepCompletionRow,
      $$StepCompletionsTableFilterComposer,
      $$StepCompletionsTableOrderingComposer,
      $$StepCompletionsTableAnnotationComposer,
      $$StepCompletionsTableCreateCompanionBuilder,
      $$StepCompletionsTableUpdateCompanionBuilder,
      (
        StepCompletionRow,
        BaseReferences<_$AppDatabase, $StepCompletionsTable, StepCompletionRow>,
      ),
      StepCompletionRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String settingKey,
      required String settingValue,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> settingKey,
      Value<String> settingValue,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> settingKey = const Value.absent(),
                Value<String> settingValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                settingKey: settingKey,
                settingValue: settingValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String settingKey,
                required String settingValue,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                settingKey: settingKey,
                settingValue: settingValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSettingRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClinicalSystemsTableTableManager get clinicalSystems =>
      $$ClinicalSystemsTableTableManager(_db, _db.clinicalSystems);
  $$ExaminationsTableTableManager get examinations =>
      $$ExaminationsTableTableManager(_db, _db.examinations);
  $$LearningObjectivesTableTableManager get learningObjectives =>
      $$LearningObjectivesTableTableManager(_db, _db.learningObjectives);
  $$ExaminationSectionsTableTableManager get examinationSections =>
      $$ExaminationSectionsTableTableManager(_db, _db.examinationSections);
  $$ExaminationStepsTableTableManager get examinationSteps =>
      $$ExaminationStepsTableTableManager(_db, _db.examinationSteps);
  $$ClinicalSignsTableTableManager get clinicalSigns =>
      $$ClinicalSignsTableTableManager(_db, _db.clinicalSigns);
  $$ClinicalSignExaminationLinksTableTableManager
  get clinicalSignExaminationLinks =>
      $$ClinicalSignExaminationLinksTableTableManager(
        _db,
        _db.clinicalSignExaminationLinks,
      );
  $$MediaAssetsTableTableManager get mediaAssets =>
      $$MediaAssetsTableTableManager(_db, _db.mediaAssets);
  $$InterpretationFindingsTableTableManager get interpretationFindings =>
      $$InterpretationFindingsTableTableManager(
        _db,
        _db.interpretationFindings,
      );
  $$ContentBundlesTableTableManager get contentBundles =>
      $$ContentBundlesTableTableManager(_db, _db.contentBundles);
  $$ExaminationVisitsTableTableManager get examinationVisits =>
      $$ExaminationVisitsTableTableManager(_db, _db.examinationVisits);
  $$StepCompletionsTableTableManager get stepCompletions =>
      $$StepCompletionsTableTableManager(_db, _db.stepCompletions);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
