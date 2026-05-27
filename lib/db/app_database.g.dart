// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GunsTable extends Guns with TableInfo<$GunsTable, Gun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GunsTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<FirearmCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<FirearmCategory>($GunsTable.$convertercategory);
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serialNumberMeta = const VerificationMeta(
    'serialNumber',
  );
  @override
  late final GeneratedColumn<String> serialNumber = GeneratedColumn<String>(
    'serial_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caliberMeta = const VerificationMeta(
    'caliber',
  );
  @override
  late final GeneratedColumn<String> caliber = GeneratedColumn<String>(
    'caliber',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _barrelLengthMeta = const VerificationMeta(
    'barrelLength',
  );
  @override
  late final GeneratedColumn<double> barrelLength = GeneratedColumn<double>(
    'barrel_length',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _twistRateMeta = const VerificationMeta(
    'twistRate',
  );
  @override
  late final GeneratedColumn<String> twistRate = GeneratedColumn<String>(
    'twist_rate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    manufacturer,
    model,
    serialNumber,
    caliber,
    barrelLength,
    twistRate,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'guns';
  @override
  VerificationContext validateIntegrity(
    Insertable<Gun> instance, {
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
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('serial_number')) {
      context.handle(
        _serialNumberMeta,
        serialNumber.isAcceptableOrUnknown(
          data['serial_number']!,
          _serialNumberMeta,
        ),
      );
    }
    if (data.containsKey('caliber')) {
      context.handle(
        _caliberMeta,
        caliber.isAcceptableOrUnknown(data['caliber']!, _caliberMeta),
      );
    } else if (isInserting) {
      context.missing(_caliberMeta);
    }
    if (data.containsKey('barrel_length')) {
      context.handle(
        _barrelLengthMeta,
        barrelLength.isAcceptableOrUnknown(
          data['barrel_length']!,
          _barrelLengthMeta,
        ),
      );
    }
    if (data.containsKey('twist_rate')) {
      context.handle(
        _twistRateMeta,
        twistRate.isAcceptableOrUnknown(data['twist_rate']!, _twistRateMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Gun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Gun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: $GunsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      serialNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serial_number'],
      ),
      caliber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caliber'],
      )!,
      barrelLength: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}barrel_length'],
      ),
      twistRate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}twist_rate'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $GunsTable createAlias(String alias) {
    return $GunsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FirearmCategory, String, String>
  $convertercategory = const EnumNameConverter<FirearmCategory>(
    FirearmCategory.values,
  );
}

class Gun extends DataClass implements Insertable<Gun> {
  final int id;
  final String name;
  final FirearmCategory category;
  final String? manufacturer;
  final String? model;
  final String? serialNumber;
  final String caliber;
  final double? barrelLength;
  final String? twistRate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Gun({
    required this.id,
    required this.name,
    required this.category,
    this.manufacturer,
    this.model,
    this.serialNumber,
    required this.caliber,
    this.barrelLength,
    this.twistRate,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['category'] = Variable<String>(
        $GunsTable.$convertercategory.toSql(category),
      );
    }
    if (!nullToAbsent || manufacturer != null) {
      map['manufacturer'] = Variable<String>(manufacturer);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || serialNumber != null) {
      map['serial_number'] = Variable<String>(serialNumber);
    }
    map['caliber'] = Variable<String>(caliber);
    if (!nullToAbsent || barrelLength != null) {
      map['barrel_length'] = Variable<double>(barrelLength);
    }
    if (!nullToAbsent || twistRate != null) {
      map['twist_rate'] = Variable<String>(twistRate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GunsCompanion toCompanion(bool nullToAbsent) {
    return GunsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      manufacturer: manufacturer == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturer),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      serialNumber: serialNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(serialNumber),
      caliber: Value(caliber),
      barrelLength: barrelLength == null && nullToAbsent
          ? const Value.absent()
          : Value(barrelLength),
      twistRate: twistRate == null && nullToAbsent
          ? const Value.absent()
          : Value(twistRate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Gun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Gun(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: $GunsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      manufacturer: serializer.fromJson<String?>(json['manufacturer']),
      model: serializer.fromJson<String?>(json['model']),
      serialNumber: serializer.fromJson<String?>(json['serialNumber']),
      caliber: serializer.fromJson<String>(json['caliber']),
      barrelLength: serializer.fromJson<double?>(json['barrelLength']),
      twistRate: serializer.fromJson<String?>(json['twistRate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(
        $GunsTable.$convertercategory.toJson(category),
      ),
      'manufacturer': serializer.toJson<String?>(manufacturer),
      'model': serializer.toJson<String?>(model),
      'serialNumber': serializer.toJson<String?>(serialNumber),
      'caliber': serializer.toJson<String>(caliber),
      'barrelLength': serializer.toJson<double?>(barrelLength),
      'twistRate': serializer.toJson<String?>(twistRate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Gun copyWith({
    int? id,
    String? name,
    FirearmCategory? category,
    Value<String?> manufacturer = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<String?> serialNumber = const Value.absent(),
    String? caliber,
    Value<double?> barrelLength = const Value.absent(),
    Value<String?> twistRate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Gun(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    manufacturer: manufacturer.present ? manufacturer.value : this.manufacturer,
    model: model.present ? model.value : this.model,
    serialNumber: serialNumber.present ? serialNumber.value : this.serialNumber,
    caliber: caliber ?? this.caliber,
    barrelLength: barrelLength.present ? barrelLength.value : this.barrelLength,
    twistRate: twistRate.present ? twistRate.value : this.twistRate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Gun copyWithCompanion(GunsCompanion data) {
    return Gun(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      model: data.model.present ? data.model.value : this.model,
      serialNumber: data.serialNumber.present
          ? data.serialNumber.value
          : this.serialNumber,
      caliber: data.caliber.present ? data.caliber.value : this.caliber,
      barrelLength: data.barrelLength.present
          ? data.barrelLength.value
          : this.barrelLength,
      twistRate: data.twistRate.present ? data.twistRate.value : this.twistRate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Gun(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('caliber: $caliber, ')
          ..write('barrelLength: $barrelLength, ')
          ..write('twistRate: $twistRate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    manufacturer,
    model,
    serialNumber,
    caliber,
    barrelLength,
    twistRate,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Gun &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.manufacturer == this.manufacturer &&
          other.model == this.model &&
          other.serialNumber == this.serialNumber &&
          other.caliber == this.caliber &&
          other.barrelLength == this.barrelLength &&
          other.twistRate == this.twistRate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GunsCompanion extends UpdateCompanion<Gun> {
  final Value<int> id;
  final Value<String> name;
  final Value<FirearmCategory> category;
  final Value<String?> manufacturer;
  final Value<String?> model;
  final Value<String?> serialNumber;
  final Value<String> caliber;
  final Value<double?> barrelLength;
  final Value<String?> twistRate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const GunsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    this.serialNumber = const Value.absent(),
    this.caliber = const Value.absent(),
    this.barrelLength = const Value.absent(),
    this.twistRate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  GunsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required FirearmCategory category,
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    this.serialNumber = const Value.absent(),
    required String caliber,
    this.barrelLength = const Value.absent(),
    this.twistRate = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       category = Value(category),
       caliber = Value(caliber),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Gun> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? manufacturer,
    Expression<String>? model,
    Expression<String>? serialNumber,
    Expression<String>? caliber,
    Expression<double>? barrelLength,
    Expression<String>? twistRate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (model != null) 'model': model,
      if (serialNumber != null) 'serial_number': serialNumber,
      if (caliber != null) 'caliber': caliber,
      if (barrelLength != null) 'barrel_length': barrelLength,
      if (twistRate != null) 'twist_rate': twistRate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  GunsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<FirearmCategory>? category,
    Value<String?>? manufacturer,
    Value<String?>? model,
    Value<String?>? serialNumber,
    Value<String>? caliber,
    Value<double?>? barrelLength,
    Value<String?>? twistRate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return GunsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      serialNumber: serialNumber ?? this.serialNumber,
      caliber: caliber ?? this.caliber,
      barrelLength: barrelLength ?? this.barrelLength,
      twistRate: twistRate ?? this.twistRate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (category.present) {
      map['category'] = Variable<String>(
        $GunsTable.$convertercategory.toSql(category.value),
      );
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (serialNumber.present) {
      map['serial_number'] = Variable<String>(serialNumber.value);
    }
    if (caliber.present) {
      map['caliber'] = Variable<String>(caliber.value);
    }
    if (barrelLength.present) {
      map['barrel_length'] = Variable<double>(barrelLength.value);
    }
    if (twistRate.present) {
      map['twist_rate'] = Variable<String>(twistRate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GunsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('caliber: $caliber, ')
          ..write('barrelLength: $barrelLength, ')
          ..write('twistRate: $twistRate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ScopesTable extends Scopes with TableInfo<$ScopesTable, Scope> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScopesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ClickUnit, String> clickUnit =
      GeneratedColumn<String>(
        'click_unit',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ClickUnit>($ScopesTable.$converterclickUnit);
  static const VerificationMeta _clickValueMeta = const VerificationMeta(
    'clickValue',
  );
  @override
  late final GeneratedColumn<double> clickValue = GeneratedColumn<double>(
    'click_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _magnificationMinMeta = const VerificationMeta(
    'magnificationMin',
  );
  @override
  late final GeneratedColumn<double> magnificationMin = GeneratedColumn<double>(
    'magnification_min',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _magnificationMaxMeta = const VerificationMeta(
    'magnificationMax',
  );
  @override
  late final GeneratedColumn<double> magnificationMax = GeneratedColumn<double>(
    'magnification_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reticleMeta = const VerificationMeta(
    'reticle',
  );
  @override
  late final GeneratedColumn<String> reticle = GeneratedColumn<String>(
    'reticle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _objectiveDiameterMeta = const VerificationMeta(
    'objectiveDiameter',
  );
  @override
  late final GeneratedColumn<double> objectiveDiameter =
      GeneratedColumn<double>(
        'objective_diameter',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    manufacturer,
    model,
    clickUnit,
    clickValue,
    magnificationMin,
    magnificationMax,
    reticle,
    objectiveDiameter,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scopes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Scope> instance, {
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
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('click_value')) {
      context.handle(
        _clickValueMeta,
        clickValue.isAcceptableOrUnknown(data['click_value']!, _clickValueMeta),
      );
    } else if (isInserting) {
      context.missing(_clickValueMeta);
    }
    if (data.containsKey('magnification_min')) {
      context.handle(
        _magnificationMinMeta,
        magnificationMin.isAcceptableOrUnknown(
          data['magnification_min']!,
          _magnificationMinMeta,
        ),
      );
    }
    if (data.containsKey('magnification_max')) {
      context.handle(
        _magnificationMaxMeta,
        magnificationMax.isAcceptableOrUnknown(
          data['magnification_max']!,
          _magnificationMaxMeta,
        ),
      );
    }
    if (data.containsKey('reticle')) {
      context.handle(
        _reticleMeta,
        reticle.isAcceptableOrUnknown(data['reticle']!, _reticleMeta),
      );
    }
    if (data.containsKey('objective_diameter')) {
      context.handle(
        _objectiveDiameterMeta,
        objectiveDiameter.isAcceptableOrUnknown(
          data['objective_diameter']!,
          _objectiveDiameterMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Scope map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Scope(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      clickUnit: $ScopesTable.$converterclickUnit.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}click_unit'],
        )!,
      ),
      clickValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}click_value'],
      )!,
      magnificationMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}magnification_min'],
      ),
      magnificationMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}magnification_max'],
      ),
      reticle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reticle'],
      ),
      objectiveDiameter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}objective_diameter'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ScopesTable createAlias(String alias) {
    return $ScopesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ClickUnit, String, String> $converterclickUnit =
      const EnumNameConverter<ClickUnit>(ClickUnit.values);
}

class Scope extends DataClass implements Insertable<Scope> {
  final int id;
  final String name;
  final String? manufacturer;
  final String? model;
  final ClickUnit clickUnit;
  final double clickValue;
  final double? magnificationMin;
  final double? magnificationMax;
  final String? reticle;
  final double? objectiveDiameter;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Scope({
    required this.id,
    required this.name,
    this.manufacturer,
    this.model,
    required this.clickUnit,
    required this.clickValue,
    this.magnificationMin,
    this.magnificationMax,
    this.reticle,
    this.objectiveDiameter,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || manufacturer != null) {
      map['manufacturer'] = Variable<String>(manufacturer);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    {
      map['click_unit'] = Variable<String>(
        $ScopesTable.$converterclickUnit.toSql(clickUnit),
      );
    }
    map['click_value'] = Variable<double>(clickValue);
    if (!nullToAbsent || magnificationMin != null) {
      map['magnification_min'] = Variable<double>(magnificationMin);
    }
    if (!nullToAbsent || magnificationMax != null) {
      map['magnification_max'] = Variable<double>(magnificationMax);
    }
    if (!nullToAbsent || reticle != null) {
      map['reticle'] = Variable<String>(reticle);
    }
    if (!nullToAbsent || objectiveDiameter != null) {
      map['objective_diameter'] = Variable<double>(objectiveDiameter);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ScopesCompanion toCompanion(bool nullToAbsent) {
    return ScopesCompanion(
      id: Value(id),
      name: Value(name),
      manufacturer: manufacturer == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturer),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      clickUnit: Value(clickUnit),
      clickValue: Value(clickValue),
      magnificationMin: magnificationMin == null && nullToAbsent
          ? const Value.absent()
          : Value(magnificationMin),
      magnificationMax: magnificationMax == null && nullToAbsent
          ? const Value.absent()
          : Value(magnificationMax),
      reticle: reticle == null && nullToAbsent
          ? const Value.absent()
          : Value(reticle),
      objectiveDiameter: objectiveDiameter == null && nullToAbsent
          ? const Value.absent()
          : Value(objectiveDiameter),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Scope.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Scope(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      manufacturer: serializer.fromJson<String?>(json['manufacturer']),
      model: serializer.fromJson<String?>(json['model']),
      clickUnit: $ScopesTable.$converterclickUnit.fromJson(
        serializer.fromJson<String>(json['clickUnit']),
      ),
      clickValue: serializer.fromJson<double>(json['clickValue']),
      magnificationMin: serializer.fromJson<double?>(json['magnificationMin']),
      magnificationMax: serializer.fromJson<double?>(json['magnificationMax']),
      reticle: serializer.fromJson<String?>(json['reticle']),
      objectiveDiameter: serializer.fromJson<double?>(
        json['objectiveDiameter'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'manufacturer': serializer.toJson<String?>(manufacturer),
      'model': serializer.toJson<String?>(model),
      'clickUnit': serializer.toJson<String>(
        $ScopesTable.$converterclickUnit.toJson(clickUnit),
      ),
      'clickValue': serializer.toJson<double>(clickValue),
      'magnificationMin': serializer.toJson<double?>(magnificationMin),
      'magnificationMax': serializer.toJson<double?>(magnificationMax),
      'reticle': serializer.toJson<String?>(reticle),
      'objectiveDiameter': serializer.toJson<double?>(objectiveDiameter),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Scope copyWith({
    int? id,
    String? name,
    Value<String?> manufacturer = const Value.absent(),
    Value<String?> model = const Value.absent(),
    ClickUnit? clickUnit,
    double? clickValue,
    Value<double?> magnificationMin = const Value.absent(),
    Value<double?> magnificationMax = const Value.absent(),
    Value<String?> reticle = const Value.absent(),
    Value<double?> objectiveDiameter = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Scope(
    id: id ?? this.id,
    name: name ?? this.name,
    manufacturer: manufacturer.present ? manufacturer.value : this.manufacturer,
    model: model.present ? model.value : this.model,
    clickUnit: clickUnit ?? this.clickUnit,
    clickValue: clickValue ?? this.clickValue,
    magnificationMin: magnificationMin.present
        ? magnificationMin.value
        : this.magnificationMin,
    magnificationMax: magnificationMax.present
        ? magnificationMax.value
        : this.magnificationMax,
    reticle: reticle.present ? reticle.value : this.reticle,
    objectiveDiameter: objectiveDiameter.present
        ? objectiveDiameter.value
        : this.objectiveDiameter,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Scope copyWithCompanion(ScopesCompanion data) {
    return Scope(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      model: data.model.present ? data.model.value : this.model,
      clickUnit: data.clickUnit.present ? data.clickUnit.value : this.clickUnit,
      clickValue: data.clickValue.present
          ? data.clickValue.value
          : this.clickValue,
      magnificationMin: data.magnificationMin.present
          ? data.magnificationMin.value
          : this.magnificationMin,
      magnificationMax: data.magnificationMax.present
          ? data.magnificationMax.value
          : this.magnificationMax,
      reticle: data.reticle.present ? data.reticle.value : this.reticle,
      objectiveDiameter: data.objectiveDiameter.present
          ? data.objectiveDiameter.value
          : this.objectiveDiameter,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Scope(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('clickUnit: $clickUnit, ')
          ..write('clickValue: $clickValue, ')
          ..write('magnificationMin: $magnificationMin, ')
          ..write('magnificationMax: $magnificationMax, ')
          ..write('reticle: $reticle, ')
          ..write('objectiveDiameter: $objectiveDiameter, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    manufacturer,
    model,
    clickUnit,
    clickValue,
    magnificationMin,
    magnificationMax,
    reticle,
    objectiveDiameter,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Scope &&
          other.id == this.id &&
          other.name == this.name &&
          other.manufacturer == this.manufacturer &&
          other.model == this.model &&
          other.clickUnit == this.clickUnit &&
          other.clickValue == this.clickValue &&
          other.magnificationMin == this.magnificationMin &&
          other.magnificationMax == this.magnificationMax &&
          other.reticle == this.reticle &&
          other.objectiveDiameter == this.objectiveDiameter &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ScopesCompanion extends UpdateCompanion<Scope> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> manufacturer;
  final Value<String?> model;
  final Value<ClickUnit> clickUnit;
  final Value<double> clickValue;
  final Value<double?> magnificationMin;
  final Value<double?> magnificationMax;
  final Value<String?> reticle;
  final Value<double?> objectiveDiameter;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ScopesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    this.clickUnit = const Value.absent(),
    this.clickValue = const Value.absent(),
    this.magnificationMin = const Value.absent(),
    this.magnificationMax = const Value.absent(),
    this.reticle = const Value.absent(),
    this.objectiveDiameter = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ScopesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    required ClickUnit clickUnit,
    required double clickValue,
    this.magnificationMin = const Value.absent(),
    this.magnificationMax = const Value.absent(),
    this.reticle = const Value.absent(),
    this.objectiveDiameter = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       clickUnit = Value(clickUnit),
       clickValue = Value(clickValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Scope> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? manufacturer,
    Expression<String>? model,
    Expression<String>? clickUnit,
    Expression<double>? clickValue,
    Expression<double>? magnificationMin,
    Expression<double>? magnificationMax,
    Expression<String>? reticle,
    Expression<double>? objectiveDiameter,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (model != null) 'model': model,
      if (clickUnit != null) 'click_unit': clickUnit,
      if (clickValue != null) 'click_value': clickValue,
      if (magnificationMin != null) 'magnification_min': magnificationMin,
      if (magnificationMax != null) 'magnification_max': magnificationMax,
      if (reticle != null) 'reticle': reticle,
      if (objectiveDiameter != null) 'objective_diameter': objectiveDiameter,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ScopesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? manufacturer,
    Value<String?>? model,
    Value<ClickUnit>? clickUnit,
    Value<double>? clickValue,
    Value<double?>? magnificationMin,
    Value<double?>? magnificationMax,
    Value<String?>? reticle,
    Value<double?>? objectiveDiameter,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ScopesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      clickUnit: clickUnit ?? this.clickUnit,
      clickValue: clickValue ?? this.clickValue,
      magnificationMin: magnificationMin ?? this.magnificationMin,
      magnificationMax: magnificationMax ?? this.magnificationMax,
      reticle: reticle ?? this.reticle,
      objectiveDiameter: objectiveDiameter ?? this.objectiveDiameter,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (clickUnit.present) {
      map['click_unit'] = Variable<String>(
        $ScopesTable.$converterclickUnit.toSql(clickUnit.value),
      );
    }
    if (clickValue.present) {
      map['click_value'] = Variable<double>(clickValue.value);
    }
    if (magnificationMin.present) {
      map['magnification_min'] = Variable<double>(magnificationMin.value);
    }
    if (magnificationMax.present) {
      map['magnification_max'] = Variable<double>(magnificationMax.value);
    }
    if (reticle.present) {
      map['reticle'] = Variable<String>(reticle.value);
    }
    if (objectiveDiameter.present) {
      map['objective_diameter'] = Variable<double>(objectiveDiameter.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScopesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('clickUnit: $clickUnit, ')
          ..write('clickValue: $clickValue, ')
          ..write('magnificationMin: $magnificationMin, ')
          ..write('magnificationMax: $magnificationMax, ')
          ..write('reticle: $reticle, ')
          ..write('objectiveDiameter: $objectiveDiameter, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $LoadsTable extends Loads with TableInfo<$LoadsTable, Load> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoadsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _caliberMeta = const VerificationMeta(
    'caliber',
  );
  @override
  late final GeneratedColumn<String> caliber = GeneratedColumn<String>(
    'caliber',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulletWeightMeta = const VerificationMeta(
    'bulletWeight',
  );
  @override
  late final GeneratedColumn<double> bulletWeight = GeneratedColumn<double>(
    'bullet_weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulletDiameterMeta = const VerificationMeta(
    'bulletDiameter',
  );
  @override
  late final GeneratedColumn<double> bulletDiameter = GeneratedColumn<double>(
    'bullet_diameter',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _muzzleVelocityMeta = const VerificationMeta(
    'muzzleVelocity',
  );
  @override
  late final GeneratedColumn<double> muzzleVelocity = GeneratedColumn<double>(
    'muzzle_velocity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bcG1Meta = const VerificationMeta('bcG1');
  @override
  late final GeneratedColumn<double> bcG1 = GeneratedColumn<double>(
    'bc_g1',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcG7Meta = const VerificationMeta('bcG7');
  @override
  late final GeneratedColumn<double> bcG7 = GeneratedColumn<double>(
    'bc_g7',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lotNumberMeta = const VerificationMeta(
    'lotNumber',
  );
  @override
  late final GeneratedColumn<String> lotNumber = GeneratedColumn<String>(
    'lot_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    caliber,
    bulletWeight,
    bulletDiameter,
    muzzleVelocity,
    bcG1,
    bcG7,
    manufacturer,
    lotNumber,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loads';
  @override
  VerificationContext validateIntegrity(
    Insertable<Load> instance, {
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
    if (data.containsKey('caliber')) {
      context.handle(
        _caliberMeta,
        caliber.isAcceptableOrUnknown(data['caliber']!, _caliberMeta),
      );
    } else if (isInserting) {
      context.missing(_caliberMeta);
    }
    if (data.containsKey('bullet_weight')) {
      context.handle(
        _bulletWeightMeta,
        bulletWeight.isAcceptableOrUnknown(
          data['bullet_weight']!,
          _bulletWeightMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bulletWeightMeta);
    }
    if (data.containsKey('bullet_diameter')) {
      context.handle(
        _bulletDiameterMeta,
        bulletDiameter.isAcceptableOrUnknown(
          data['bullet_diameter']!,
          _bulletDiameterMeta,
        ),
      );
    }
    if (data.containsKey('muzzle_velocity')) {
      context.handle(
        _muzzleVelocityMeta,
        muzzleVelocity.isAcceptableOrUnknown(
          data['muzzle_velocity']!,
          _muzzleVelocityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_muzzleVelocityMeta);
    }
    if (data.containsKey('bc_g1')) {
      context.handle(
        _bcG1Meta,
        bcG1.isAcceptableOrUnknown(data['bc_g1']!, _bcG1Meta),
      );
    }
    if (data.containsKey('bc_g7')) {
      context.handle(
        _bcG7Meta,
        bcG7.isAcceptableOrUnknown(data['bc_g7']!, _bcG7Meta),
      );
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    }
    if (data.containsKey('lot_number')) {
      context.handle(
        _lotNumberMeta,
        lotNumber.isAcceptableOrUnknown(data['lot_number']!, _lotNumberMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Load map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Load(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      caliber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caliber'],
      )!,
      bulletWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bullet_weight'],
      )!,
      bulletDiameter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bullet_diameter'],
      ),
      muzzleVelocity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}muzzle_velocity'],
      )!,
      bcG1: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bc_g1'],
      ),
      bcG7: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bc_g7'],
      ),
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      ),
      lotNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_number'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LoadsTable createAlias(String alias) {
    return $LoadsTable(attachedDatabase, alias);
  }
}

class Load extends DataClass implements Insertable<Load> {
  final int id;
  final String name;
  final String caliber;
  final double bulletWeight;
  final double? bulletDiameter;
  final double muzzleVelocity;
  final double? bcG1;
  final double? bcG7;
  final String? manufacturer;
  final String? lotNumber;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Load({
    required this.id,
    required this.name,
    required this.caliber,
    required this.bulletWeight,
    this.bulletDiameter,
    required this.muzzleVelocity,
    this.bcG1,
    this.bcG7,
    this.manufacturer,
    this.lotNumber,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['caliber'] = Variable<String>(caliber);
    map['bullet_weight'] = Variable<double>(bulletWeight);
    if (!nullToAbsent || bulletDiameter != null) {
      map['bullet_diameter'] = Variable<double>(bulletDiameter);
    }
    map['muzzle_velocity'] = Variable<double>(muzzleVelocity);
    if (!nullToAbsent || bcG1 != null) {
      map['bc_g1'] = Variable<double>(bcG1);
    }
    if (!nullToAbsent || bcG7 != null) {
      map['bc_g7'] = Variable<double>(bcG7);
    }
    if (!nullToAbsent || manufacturer != null) {
      map['manufacturer'] = Variable<String>(manufacturer);
    }
    if (!nullToAbsent || lotNumber != null) {
      map['lot_number'] = Variable<String>(lotNumber);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LoadsCompanion toCompanion(bool nullToAbsent) {
    return LoadsCompanion(
      id: Value(id),
      name: Value(name),
      caliber: Value(caliber),
      bulletWeight: Value(bulletWeight),
      bulletDiameter: bulletDiameter == null && nullToAbsent
          ? const Value.absent()
          : Value(bulletDiameter),
      muzzleVelocity: Value(muzzleVelocity),
      bcG1: bcG1 == null && nullToAbsent ? const Value.absent() : Value(bcG1),
      bcG7: bcG7 == null && nullToAbsent ? const Value.absent() : Value(bcG7),
      manufacturer: manufacturer == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturer),
      lotNumber: lotNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(lotNumber),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Load.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Load(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      caliber: serializer.fromJson<String>(json['caliber']),
      bulletWeight: serializer.fromJson<double>(json['bulletWeight']),
      bulletDiameter: serializer.fromJson<double?>(json['bulletDiameter']),
      muzzleVelocity: serializer.fromJson<double>(json['muzzleVelocity']),
      bcG1: serializer.fromJson<double?>(json['bcG1']),
      bcG7: serializer.fromJson<double?>(json['bcG7']),
      manufacturer: serializer.fromJson<String?>(json['manufacturer']),
      lotNumber: serializer.fromJson<String?>(json['lotNumber']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'caliber': serializer.toJson<String>(caliber),
      'bulletWeight': serializer.toJson<double>(bulletWeight),
      'bulletDiameter': serializer.toJson<double?>(bulletDiameter),
      'muzzleVelocity': serializer.toJson<double>(muzzleVelocity),
      'bcG1': serializer.toJson<double?>(bcG1),
      'bcG7': serializer.toJson<double?>(bcG7),
      'manufacturer': serializer.toJson<String?>(manufacturer),
      'lotNumber': serializer.toJson<String?>(lotNumber),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Load copyWith({
    int? id,
    String? name,
    String? caliber,
    double? bulletWeight,
    Value<double?> bulletDiameter = const Value.absent(),
    double? muzzleVelocity,
    Value<double?> bcG1 = const Value.absent(),
    Value<double?> bcG7 = const Value.absent(),
    Value<String?> manufacturer = const Value.absent(),
    Value<String?> lotNumber = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Load(
    id: id ?? this.id,
    name: name ?? this.name,
    caliber: caliber ?? this.caliber,
    bulletWeight: bulletWeight ?? this.bulletWeight,
    bulletDiameter: bulletDiameter.present
        ? bulletDiameter.value
        : this.bulletDiameter,
    muzzleVelocity: muzzleVelocity ?? this.muzzleVelocity,
    bcG1: bcG1.present ? bcG1.value : this.bcG1,
    bcG7: bcG7.present ? bcG7.value : this.bcG7,
    manufacturer: manufacturer.present ? manufacturer.value : this.manufacturer,
    lotNumber: lotNumber.present ? lotNumber.value : this.lotNumber,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Load copyWithCompanion(LoadsCompanion data) {
    return Load(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      caliber: data.caliber.present ? data.caliber.value : this.caliber,
      bulletWeight: data.bulletWeight.present
          ? data.bulletWeight.value
          : this.bulletWeight,
      bulletDiameter: data.bulletDiameter.present
          ? data.bulletDiameter.value
          : this.bulletDiameter,
      muzzleVelocity: data.muzzleVelocity.present
          ? data.muzzleVelocity.value
          : this.muzzleVelocity,
      bcG1: data.bcG1.present ? data.bcG1.value : this.bcG1,
      bcG7: data.bcG7.present ? data.bcG7.value : this.bcG7,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      lotNumber: data.lotNumber.present ? data.lotNumber.value : this.lotNumber,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Load(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('caliber: $caliber, ')
          ..write('bulletWeight: $bulletWeight, ')
          ..write('bulletDiameter: $bulletDiameter, ')
          ..write('muzzleVelocity: $muzzleVelocity, ')
          ..write('bcG1: $bcG1, ')
          ..write('bcG7: $bcG7, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('lotNumber: $lotNumber, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    caliber,
    bulletWeight,
    bulletDiameter,
    muzzleVelocity,
    bcG1,
    bcG7,
    manufacturer,
    lotNumber,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Load &&
          other.id == this.id &&
          other.name == this.name &&
          other.caliber == this.caliber &&
          other.bulletWeight == this.bulletWeight &&
          other.bulletDiameter == this.bulletDiameter &&
          other.muzzleVelocity == this.muzzleVelocity &&
          other.bcG1 == this.bcG1 &&
          other.bcG7 == this.bcG7 &&
          other.manufacturer == this.manufacturer &&
          other.lotNumber == this.lotNumber &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LoadsCompanion extends UpdateCompanion<Load> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> caliber;
  final Value<double> bulletWeight;
  final Value<double?> bulletDiameter;
  final Value<double> muzzleVelocity;
  final Value<double?> bcG1;
  final Value<double?> bcG7;
  final Value<String?> manufacturer;
  final Value<String?> lotNumber;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const LoadsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.caliber = const Value.absent(),
    this.bulletWeight = const Value.absent(),
    this.bulletDiameter = const Value.absent(),
    this.muzzleVelocity = const Value.absent(),
    this.bcG1 = const Value.absent(),
    this.bcG7 = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.lotNumber = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LoadsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String caliber,
    required double bulletWeight,
    this.bulletDiameter = const Value.absent(),
    required double muzzleVelocity,
    this.bcG1 = const Value.absent(),
    this.bcG7 = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.lotNumber = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       caliber = Value(caliber),
       bulletWeight = Value(bulletWeight),
       muzzleVelocity = Value(muzzleVelocity),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Load> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? caliber,
    Expression<double>? bulletWeight,
    Expression<double>? bulletDiameter,
    Expression<double>? muzzleVelocity,
    Expression<double>? bcG1,
    Expression<double>? bcG7,
    Expression<String>? manufacturer,
    Expression<String>? lotNumber,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (caliber != null) 'caliber': caliber,
      if (bulletWeight != null) 'bullet_weight': bulletWeight,
      if (bulletDiameter != null) 'bullet_diameter': bulletDiameter,
      if (muzzleVelocity != null) 'muzzle_velocity': muzzleVelocity,
      if (bcG1 != null) 'bc_g1': bcG1,
      if (bcG7 != null) 'bc_g7': bcG7,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (lotNumber != null) 'lot_number': lotNumber,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LoadsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? caliber,
    Value<double>? bulletWeight,
    Value<double?>? bulletDiameter,
    Value<double>? muzzleVelocity,
    Value<double?>? bcG1,
    Value<double?>? bcG7,
    Value<String?>? manufacturer,
    Value<String?>? lotNumber,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return LoadsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      caliber: caliber ?? this.caliber,
      bulletWeight: bulletWeight ?? this.bulletWeight,
      bulletDiameter: bulletDiameter ?? this.bulletDiameter,
      muzzleVelocity: muzzleVelocity ?? this.muzzleVelocity,
      bcG1: bcG1 ?? this.bcG1,
      bcG7: bcG7 ?? this.bcG7,
      manufacturer: manufacturer ?? this.manufacturer,
      lotNumber: lotNumber ?? this.lotNumber,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (caliber.present) {
      map['caliber'] = Variable<String>(caliber.value);
    }
    if (bulletWeight.present) {
      map['bullet_weight'] = Variable<double>(bulletWeight.value);
    }
    if (bulletDiameter.present) {
      map['bullet_diameter'] = Variable<double>(bulletDiameter.value);
    }
    if (muzzleVelocity.present) {
      map['muzzle_velocity'] = Variable<double>(muzzleVelocity.value);
    }
    if (bcG1.present) {
      map['bc_g1'] = Variable<double>(bcG1.value);
    }
    if (bcG7.present) {
      map['bc_g7'] = Variable<double>(bcG7.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (lotNumber.present) {
      map['lot_number'] = Variable<String>(lotNumber.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoadsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('caliber: $caliber, ')
          ..write('bulletWeight: $bulletWeight, ')
          ..write('bulletDiameter: $bulletDiameter, ')
          ..write('muzzleVelocity: $muzzleVelocity, ')
          ..write('bcG1: $bcG1, ')
          ..write('bcG7: $bcG7, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('lotNumber: $lotNumber, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $LoadoutsTable extends Loadouts with TableInfo<$LoadoutsTable, Loadout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoadoutsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gunIdMeta = const VerificationMeta('gunId');
  @override
  late final GeneratedColumn<int> gunId = GeneratedColumn<int>(
    'gun_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES guns (id)',
    ),
  );
  static const VerificationMeta _scopeIdMeta = const VerificationMeta(
    'scopeId',
  );
  @override
  late final GeneratedColumn<int> scopeId = GeneratedColumn<int>(
    'scope_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES scopes (id)',
    ),
  );
  static const VerificationMeta _loadIdMeta = const VerificationMeta('loadId');
  @override
  late final GeneratedColumn<int> loadId = GeneratedColumn<int>(
    'load_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES loads (id)',
    ),
  );
  static const VerificationMeta _sightHeightMeta = const VerificationMeta(
    'sightHeight',
  );
  @override
  late final GeneratedColumn<double> sightHeight = GeneratedColumn<double>(
    'sight_height',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zeroDistanceMeta = const VerificationMeta(
    'zeroDistance',
  );
  @override
  late final GeneratedColumn<double> zeroDistance = GeneratedColumn<double>(
    'zero_distance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    gunId,
    scopeId,
    loadId,
    sightHeight,
    zeroDistance,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loadouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Loadout> instance, {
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
    if (data.containsKey('gun_id')) {
      context.handle(
        _gunIdMeta,
        gunId.isAcceptableOrUnknown(data['gun_id']!, _gunIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gunIdMeta);
    }
    if (data.containsKey('scope_id')) {
      context.handle(
        _scopeIdMeta,
        scopeId.isAcceptableOrUnknown(data['scope_id']!, _scopeIdMeta),
      );
    }
    if (data.containsKey('load_id')) {
      context.handle(
        _loadIdMeta,
        loadId.isAcceptableOrUnknown(data['load_id']!, _loadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loadIdMeta);
    }
    if (data.containsKey('sight_height')) {
      context.handle(
        _sightHeightMeta,
        sightHeight.isAcceptableOrUnknown(
          data['sight_height']!,
          _sightHeightMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sightHeightMeta);
    }
    if (data.containsKey('zero_distance')) {
      context.handle(
        _zeroDistanceMeta,
        zeroDistance.isAcceptableOrUnknown(
          data['zero_distance']!,
          _zeroDistanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_zeroDistanceMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Loadout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Loadout(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      gunId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gun_id'],
      )!,
      scopeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scope_id'],
      ),
      loadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}load_id'],
      )!,
      sightHeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sight_height'],
      )!,
      zeroDistance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}zero_distance'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LoadoutsTable createAlias(String alias) {
    return $LoadoutsTable(attachedDatabase, alias);
  }
}

class Loadout extends DataClass implements Insertable<Loadout> {
  final int id;
  final String name;
  final int gunId;
  final int? scopeId;
  final int loadId;
  final double sightHeight;
  final double zeroDistance;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Loadout({
    required this.id,
    required this.name,
    required this.gunId,
    this.scopeId,
    required this.loadId,
    required this.sightHeight,
    required this.zeroDistance,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['gun_id'] = Variable<int>(gunId);
    if (!nullToAbsent || scopeId != null) {
      map['scope_id'] = Variable<int>(scopeId);
    }
    map['load_id'] = Variable<int>(loadId);
    map['sight_height'] = Variable<double>(sightHeight);
    map['zero_distance'] = Variable<double>(zeroDistance);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LoadoutsCompanion toCompanion(bool nullToAbsent) {
    return LoadoutsCompanion(
      id: Value(id),
      name: Value(name),
      gunId: Value(gunId),
      scopeId: scopeId == null && nullToAbsent
          ? const Value.absent()
          : Value(scopeId),
      loadId: Value(loadId),
      sightHeight: Value(sightHeight),
      zeroDistance: Value(zeroDistance),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Loadout.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Loadout(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      gunId: serializer.fromJson<int>(json['gunId']),
      scopeId: serializer.fromJson<int?>(json['scopeId']),
      loadId: serializer.fromJson<int>(json['loadId']),
      sightHeight: serializer.fromJson<double>(json['sightHeight']),
      zeroDistance: serializer.fromJson<double>(json['zeroDistance']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'gunId': serializer.toJson<int>(gunId),
      'scopeId': serializer.toJson<int?>(scopeId),
      'loadId': serializer.toJson<int>(loadId),
      'sightHeight': serializer.toJson<double>(sightHeight),
      'zeroDistance': serializer.toJson<double>(zeroDistance),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Loadout copyWith({
    int? id,
    String? name,
    int? gunId,
    Value<int?> scopeId = const Value.absent(),
    int? loadId,
    double? sightHeight,
    double? zeroDistance,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Loadout(
    id: id ?? this.id,
    name: name ?? this.name,
    gunId: gunId ?? this.gunId,
    scopeId: scopeId.present ? scopeId.value : this.scopeId,
    loadId: loadId ?? this.loadId,
    sightHeight: sightHeight ?? this.sightHeight,
    zeroDistance: zeroDistance ?? this.zeroDistance,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Loadout copyWithCompanion(LoadoutsCompanion data) {
    return Loadout(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      gunId: data.gunId.present ? data.gunId.value : this.gunId,
      scopeId: data.scopeId.present ? data.scopeId.value : this.scopeId,
      loadId: data.loadId.present ? data.loadId.value : this.loadId,
      sightHeight: data.sightHeight.present
          ? data.sightHeight.value
          : this.sightHeight,
      zeroDistance: data.zeroDistance.present
          ? data.zeroDistance.value
          : this.zeroDistance,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Loadout(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('gunId: $gunId, ')
          ..write('scopeId: $scopeId, ')
          ..write('loadId: $loadId, ')
          ..write('sightHeight: $sightHeight, ')
          ..write('zeroDistance: $zeroDistance, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    gunId,
    scopeId,
    loadId,
    sightHeight,
    zeroDistance,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Loadout &&
          other.id == this.id &&
          other.name == this.name &&
          other.gunId == this.gunId &&
          other.scopeId == this.scopeId &&
          other.loadId == this.loadId &&
          other.sightHeight == this.sightHeight &&
          other.zeroDistance == this.zeroDistance &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LoadoutsCompanion extends UpdateCompanion<Loadout> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> gunId;
  final Value<int?> scopeId;
  final Value<int> loadId;
  final Value<double> sightHeight;
  final Value<double> zeroDistance;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const LoadoutsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.gunId = const Value.absent(),
    this.scopeId = const Value.absent(),
    this.loadId = const Value.absent(),
    this.sightHeight = const Value.absent(),
    this.zeroDistance = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LoadoutsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int gunId,
    this.scopeId = const Value.absent(),
    required int loadId,
    required double sightHeight,
    required double zeroDistance,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       gunId = Value(gunId),
       loadId = Value(loadId),
       sightHeight = Value(sightHeight),
       zeroDistance = Value(zeroDistance),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Loadout> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? gunId,
    Expression<int>? scopeId,
    Expression<int>? loadId,
    Expression<double>? sightHeight,
    Expression<double>? zeroDistance,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (gunId != null) 'gun_id': gunId,
      if (scopeId != null) 'scope_id': scopeId,
      if (loadId != null) 'load_id': loadId,
      if (sightHeight != null) 'sight_height': sightHeight,
      if (zeroDistance != null) 'zero_distance': zeroDistance,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LoadoutsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? gunId,
    Value<int?>? scopeId,
    Value<int>? loadId,
    Value<double>? sightHeight,
    Value<double>? zeroDistance,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return LoadoutsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      gunId: gunId ?? this.gunId,
      scopeId: scopeId ?? this.scopeId,
      loadId: loadId ?? this.loadId,
      sightHeight: sightHeight ?? this.sightHeight,
      zeroDistance: zeroDistance ?? this.zeroDistance,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (gunId.present) {
      map['gun_id'] = Variable<int>(gunId.value);
    }
    if (scopeId.present) {
      map['scope_id'] = Variable<int>(scopeId.value);
    }
    if (loadId.present) {
      map['load_id'] = Variable<int>(loadId.value);
    }
    if (sightHeight.present) {
      map['sight_height'] = Variable<double>(sightHeight.value);
    }
    if (zeroDistance.present) {
      map['zero_distance'] = Variable<double>(zeroDistance.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoadoutsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('gunId: $gunId, ')
          ..write('scopeId: $scopeId, ')
          ..write('loadId: $loadId, ')
          ..write('sightHeight: $sightHeight, ')
          ..write('zeroDistance: $zeroDistance, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DopeEntriesTable extends DopeEntries
    with TableInfo<$DopeEntriesTable, DopeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DopeEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _loadoutIdMeta = const VerificationMeta(
    'loadoutId',
  );
  @override
  late final GeneratedColumn<int> loadoutId = GeneratedColumn<int>(
    'loadout_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES loadouts (id)',
    ),
  );
  static const VerificationMeta _distanceMeta = const VerificationMeta(
    'distance',
  );
  @override
  late final GeneratedColumn<double> distance = GeneratedColumn<double>(
    'distance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _elevationHoldMeta = const VerificationMeta(
    'elevationHold',
  );
  @override
  late final GeneratedColumn<double> elevationHold = GeneratedColumn<double>(
    'elevation_hold',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windageHoldMeta = const VerificationMeta(
    'windageHold',
  );
  @override
  late final GeneratedColumn<double> windageHold = GeneratedColumn<double>(
    'windage_hold',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windSpeedMeta = const VerificationMeta(
    'windSpeed',
  );
  @override
  late final GeneratedColumn<double> windSpeed = GeneratedColumn<double>(
    'wind_speed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WindDirectionClock?, String>
  windDirection =
      GeneratedColumn<String>(
        'wind_direction',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<WindDirectionClock?>(
        $DopeEntriesTable.$converterwindDirectionn,
      );
  static const VerificationMeta _temperatureMeta = const VerificationMeta(
    'temperature',
  );
  @override
  late final GeneratedColumn<double> temperature = GeneratedColumn<double>(
    'temperature',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pressureMeta = const VerificationMeta(
    'pressure',
  );
  @override
  late final GeneratedColumn<double> pressure = GeneratedColumn<double>(
    'pressure',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _humidityMeta = const VerificationMeta(
    'humidity',
  );
  @override
  late final GeneratedColumn<double> humidity = GeneratedColumn<double>(
    'humidity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _altitudeMeta = const VerificationMeta(
    'altitude',
  );
  @override
  late final GeneratedColumn<double> altitude = GeneratedColumn<double>(
    'altitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DopeSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DopeSource>($DopeEntriesTable.$convertersource);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    loadoutId,
    distance,
    elevationHold,
    windageHold,
    windSpeed,
    windDirection,
    temperature,
    pressure,
    humidity,
    altitude,
    source,
    notes,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dope_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DopeEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('loadout_id')) {
      context.handle(
        _loadoutIdMeta,
        loadoutId.isAcceptableOrUnknown(data['loadout_id']!, _loadoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loadoutIdMeta);
    }
    if (data.containsKey('distance')) {
      context.handle(
        _distanceMeta,
        distance.isAcceptableOrUnknown(data['distance']!, _distanceMeta),
      );
    } else if (isInserting) {
      context.missing(_distanceMeta);
    }
    if (data.containsKey('elevation_hold')) {
      context.handle(
        _elevationHoldMeta,
        elevationHold.isAcceptableOrUnknown(
          data['elevation_hold']!,
          _elevationHoldMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_elevationHoldMeta);
    }
    if (data.containsKey('windage_hold')) {
      context.handle(
        _windageHoldMeta,
        windageHold.isAcceptableOrUnknown(
          data['windage_hold']!,
          _windageHoldMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_windageHoldMeta);
    }
    if (data.containsKey('wind_speed')) {
      context.handle(
        _windSpeedMeta,
        windSpeed.isAcceptableOrUnknown(data['wind_speed']!, _windSpeedMeta),
      );
    }
    if (data.containsKey('temperature')) {
      context.handle(
        _temperatureMeta,
        temperature.isAcceptableOrUnknown(
          data['temperature']!,
          _temperatureMeta,
        ),
      );
    }
    if (data.containsKey('pressure')) {
      context.handle(
        _pressureMeta,
        pressure.isAcceptableOrUnknown(data['pressure']!, _pressureMeta),
      );
    }
    if (data.containsKey('humidity')) {
      context.handle(
        _humidityMeta,
        humidity.isAcceptableOrUnknown(data['humidity']!, _humidityMeta),
      );
    }
    if (data.containsKey('altitude')) {
      context.handle(
        _altitudeMeta,
        altitude.isAcceptableOrUnknown(data['altitude']!, _altitudeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DopeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DopeEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      loadoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}loadout_id'],
      )!,
      distance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance'],
      )!,
      elevationHold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}elevation_hold'],
      )!,
      windageHold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}windage_hold'],
      )!,
      windSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wind_speed'],
      ),
      windDirection: $DopeEntriesTable.$converterwindDirectionn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}wind_direction'],
        ),
      ),
      temperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature'],
      ),
      pressure: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pressure'],
      ),
      humidity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}humidity'],
      ),
      altitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude'],
      ),
      source: $DopeEntriesTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $DopeEntriesTable createAlias(String alias) {
    return $DopeEntriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<WindDirectionClock, String, String>
  $converterwindDirection = const EnumNameConverter<WindDirectionClock>(
    WindDirectionClock.values,
  );
  static JsonTypeConverter2<WindDirectionClock?, String?, String?>
  $converterwindDirectionn = JsonTypeConverter2.asNullable(
    $converterwindDirection,
  );
  static JsonTypeConverter2<DopeSource, String, String> $convertersource =
      const EnumNameConverter<DopeSource>(DopeSource.values);
}

class DopeEntry extends DataClass implements Insertable<DopeEntry> {
  final int id;
  final int loadoutId;
  final double distance;
  final double elevationHold;
  final double windageHold;
  final double? windSpeed;
  final WindDirectionClock? windDirection;
  final double? temperature;
  final double? pressure;
  final double? humidity;
  final double? altitude;
  final DopeSource source;
  final String? notes;
  final DateTime recordedAt;
  const DopeEntry({
    required this.id,
    required this.loadoutId,
    required this.distance,
    required this.elevationHold,
    required this.windageHold,
    this.windSpeed,
    this.windDirection,
    this.temperature,
    this.pressure,
    this.humidity,
    this.altitude,
    required this.source,
    this.notes,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['loadout_id'] = Variable<int>(loadoutId);
    map['distance'] = Variable<double>(distance);
    map['elevation_hold'] = Variable<double>(elevationHold);
    map['windage_hold'] = Variable<double>(windageHold);
    if (!nullToAbsent || windSpeed != null) {
      map['wind_speed'] = Variable<double>(windSpeed);
    }
    if (!nullToAbsent || windDirection != null) {
      map['wind_direction'] = Variable<String>(
        $DopeEntriesTable.$converterwindDirectionn.toSql(windDirection),
      );
    }
    if (!nullToAbsent || temperature != null) {
      map['temperature'] = Variable<double>(temperature);
    }
    if (!nullToAbsent || pressure != null) {
      map['pressure'] = Variable<double>(pressure);
    }
    if (!nullToAbsent || humidity != null) {
      map['humidity'] = Variable<double>(humidity);
    }
    if (!nullToAbsent || altitude != null) {
      map['altitude'] = Variable<double>(altitude);
    }
    {
      map['source'] = Variable<String>(
        $DopeEntriesTable.$convertersource.toSql(source),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  DopeEntriesCompanion toCompanion(bool nullToAbsent) {
    return DopeEntriesCompanion(
      id: Value(id),
      loadoutId: Value(loadoutId),
      distance: Value(distance),
      elevationHold: Value(elevationHold),
      windageHold: Value(windageHold),
      windSpeed: windSpeed == null && nullToAbsent
          ? const Value.absent()
          : Value(windSpeed),
      windDirection: windDirection == null && nullToAbsent
          ? const Value.absent()
          : Value(windDirection),
      temperature: temperature == null && nullToAbsent
          ? const Value.absent()
          : Value(temperature),
      pressure: pressure == null && nullToAbsent
          ? const Value.absent()
          : Value(pressure),
      humidity: humidity == null && nullToAbsent
          ? const Value.absent()
          : Value(humidity),
      altitude: altitude == null && nullToAbsent
          ? const Value.absent()
          : Value(altitude),
      source: Value(source),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      recordedAt: Value(recordedAt),
    );
  }

  factory DopeEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DopeEntry(
      id: serializer.fromJson<int>(json['id']),
      loadoutId: serializer.fromJson<int>(json['loadoutId']),
      distance: serializer.fromJson<double>(json['distance']),
      elevationHold: serializer.fromJson<double>(json['elevationHold']),
      windageHold: serializer.fromJson<double>(json['windageHold']),
      windSpeed: serializer.fromJson<double?>(json['windSpeed']),
      windDirection: $DopeEntriesTable.$converterwindDirectionn.fromJson(
        serializer.fromJson<String?>(json['windDirection']),
      ),
      temperature: serializer.fromJson<double?>(json['temperature']),
      pressure: serializer.fromJson<double?>(json['pressure']),
      humidity: serializer.fromJson<double?>(json['humidity']),
      altitude: serializer.fromJson<double?>(json['altitude']),
      source: $DopeEntriesTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'loadoutId': serializer.toJson<int>(loadoutId),
      'distance': serializer.toJson<double>(distance),
      'elevationHold': serializer.toJson<double>(elevationHold),
      'windageHold': serializer.toJson<double>(windageHold),
      'windSpeed': serializer.toJson<double?>(windSpeed),
      'windDirection': serializer.toJson<String?>(
        $DopeEntriesTable.$converterwindDirectionn.toJson(windDirection),
      ),
      'temperature': serializer.toJson<double?>(temperature),
      'pressure': serializer.toJson<double?>(pressure),
      'humidity': serializer.toJson<double?>(humidity),
      'altitude': serializer.toJson<double?>(altitude),
      'source': serializer.toJson<String>(
        $DopeEntriesTable.$convertersource.toJson(source),
      ),
      'notes': serializer.toJson<String?>(notes),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  DopeEntry copyWith({
    int? id,
    int? loadoutId,
    double? distance,
    double? elevationHold,
    double? windageHold,
    Value<double?> windSpeed = const Value.absent(),
    Value<WindDirectionClock?> windDirection = const Value.absent(),
    Value<double?> temperature = const Value.absent(),
    Value<double?> pressure = const Value.absent(),
    Value<double?> humidity = const Value.absent(),
    Value<double?> altitude = const Value.absent(),
    DopeSource? source,
    Value<String?> notes = const Value.absent(),
    DateTime? recordedAt,
  }) => DopeEntry(
    id: id ?? this.id,
    loadoutId: loadoutId ?? this.loadoutId,
    distance: distance ?? this.distance,
    elevationHold: elevationHold ?? this.elevationHold,
    windageHold: windageHold ?? this.windageHold,
    windSpeed: windSpeed.present ? windSpeed.value : this.windSpeed,
    windDirection: windDirection.present
        ? windDirection.value
        : this.windDirection,
    temperature: temperature.present ? temperature.value : this.temperature,
    pressure: pressure.present ? pressure.value : this.pressure,
    humidity: humidity.present ? humidity.value : this.humidity,
    altitude: altitude.present ? altitude.value : this.altitude,
    source: source ?? this.source,
    notes: notes.present ? notes.value : this.notes,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  DopeEntry copyWithCompanion(DopeEntriesCompanion data) {
    return DopeEntry(
      id: data.id.present ? data.id.value : this.id,
      loadoutId: data.loadoutId.present ? data.loadoutId.value : this.loadoutId,
      distance: data.distance.present ? data.distance.value : this.distance,
      elevationHold: data.elevationHold.present
          ? data.elevationHold.value
          : this.elevationHold,
      windageHold: data.windageHold.present
          ? data.windageHold.value
          : this.windageHold,
      windSpeed: data.windSpeed.present ? data.windSpeed.value : this.windSpeed,
      windDirection: data.windDirection.present
          ? data.windDirection.value
          : this.windDirection,
      temperature: data.temperature.present
          ? data.temperature.value
          : this.temperature,
      pressure: data.pressure.present ? data.pressure.value : this.pressure,
      humidity: data.humidity.present ? data.humidity.value : this.humidity,
      altitude: data.altitude.present ? data.altitude.value : this.altitude,
      source: data.source.present ? data.source.value : this.source,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DopeEntry(')
          ..write('id: $id, ')
          ..write('loadoutId: $loadoutId, ')
          ..write('distance: $distance, ')
          ..write('elevationHold: $elevationHold, ')
          ..write('windageHold: $windageHold, ')
          ..write('windSpeed: $windSpeed, ')
          ..write('windDirection: $windDirection, ')
          ..write('temperature: $temperature, ')
          ..write('pressure: $pressure, ')
          ..write('humidity: $humidity, ')
          ..write('altitude: $altitude, ')
          ..write('source: $source, ')
          ..write('notes: $notes, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    loadoutId,
    distance,
    elevationHold,
    windageHold,
    windSpeed,
    windDirection,
    temperature,
    pressure,
    humidity,
    altitude,
    source,
    notes,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DopeEntry &&
          other.id == this.id &&
          other.loadoutId == this.loadoutId &&
          other.distance == this.distance &&
          other.elevationHold == this.elevationHold &&
          other.windageHold == this.windageHold &&
          other.windSpeed == this.windSpeed &&
          other.windDirection == this.windDirection &&
          other.temperature == this.temperature &&
          other.pressure == this.pressure &&
          other.humidity == this.humidity &&
          other.altitude == this.altitude &&
          other.source == this.source &&
          other.notes == this.notes &&
          other.recordedAt == this.recordedAt);
}

class DopeEntriesCompanion extends UpdateCompanion<DopeEntry> {
  final Value<int> id;
  final Value<int> loadoutId;
  final Value<double> distance;
  final Value<double> elevationHold;
  final Value<double> windageHold;
  final Value<double?> windSpeed;
  final Value<WindDirectionClock?> windDirection;
  final Value<double?> temperature;
  final Value<double?> pressure;
  final Value<double?> humidity;
  final Value<double?> altitude;
  final Value<DopeSource> source;
  final Value<String?> notes;
  final Value<DateTime> recordedAt;
  const DopeEntriesCompanion({
    this.id = const Value.absent(),
    this.loadoutId = const Value.absent(),
    this.distance = const Value.absent(),
    this.elevationHold = const Value.absent(),
    this.windageHold = const Value.absent(),
    this.windSpeed = const Value.absent(),
    this.windDirection = const Value.absent(),
    this.temperature = const Value.absent(),
    this.pressure = const Value.absent(),
    this.humidity = const Value.absent(),
    this.altitude = const Value.absent(),
    this.source = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedAt = const Value.absent(),
  });
  DopeEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int loadoutId,
    required double distance,
    required double elevationHold,
    required double windageHold,
    this.windSpeed = const Value.absent(),
    this.windDirection = const Value.absent(),
    this.temperature = const Value.absent(),
    this.pressure = const Value.absent(),
    this.humidity = const Value.absent(),
    this.altitude = const Value.absent(),
    required DopeSource source,
    this.notes = const Value.absent(),
    required DateTime recordedAt,
  }) : loadoutId = Value(loadoutId),
       distance = Value(distance),
       elevationHold = Value(elevationHold),
       windageHold = Value(windageHold),
       source = Value(source),
       recordedAt = Value(recordedAt);
  static Insertable<DopeEntry> custom({
    Expression<int>? id,
    Expression<int>? loadoutId,
    Expression<double>? distance,
    Expression<double>? elevationHold,
    Expression<double>? windageHold,
    Expression<double>? windSpeed,
    Expression<String>? windDirection,
    Expression<double>? temperature,
    Expression<double>? pressure,
    Expression<double>? humidity,
    Expression<double>? altitude,
    Expression<String>? source,
    Expression<String>? notes,
    Expression<DateTime>? recordedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (loadoutId != null) 'loadout_id': loadoutId,
      if (distance != null) 'distance': distance,
      if (elevationHold != null) 'elevation_hold': elevationHold,
      if (windageHold != null) 'windage_hold': windageHold,
      if (windSpeed != null) 'wind_speed': windSpeed,
      if (windDirection != null) 'wind_direction': windDirection,
      if (temperature != null) 'temperature': temperature,
      if (pressure != null) 'pressure': pressure,
      if (humidity != null) 'humidity': humidity,
      if (altitude != null) 'altitude': altitude,
      if (source != null) 'source': source,
      if (notes != null) 'notes': notes,
      if (recordedAt != null) 'recorded_at': recordedAt,
    });
  }

  DopeEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? loadoutId,
    Value<double>? distance,
    Value<double>? elevationHold,
    Value<double>? windageHold,
    Value<double?>? windSpeed,
    Value<WindDirectionClock?>? windDirection,
    Value<double?>? temperature,
    Value<double?>? pressure,
    Value<double?>? humidity,
    Value<double?>? altitude,
    Value<DopeSource>? source,
    Value<String?>? notes,
    Value<DateTime>? recordedAt,
  }) {
    return DopeEntriesCompanion(
      id: id ?? this.id,
      loadoutId: loadoutId ?? this.loadoutId,
      distance: distance ?? this.distance,
      elevationHold: elevationHold ?? this.elevationHold,
      windageHold: windageHold ?? this.windageHold,
      windSpeed: windSpeed ?? this.windSpeed,
      windDirection: windDirection ?? this.windDirection,
      temperature: temperature ?? this.temperature,
      pressure: pressure ?? this.pressure,
      humidity: humidity ?? this.humidity,
      altitude: altitude ?? this.altitude,
      source: source ?? this.source,
      notes: notes ?? this.notes,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (loadoutId.present) {
      map['loadout_id'] = Variable<int>(loadoutId.value);
    }
    if (distance.present) {
      map['distance'] = Variable<double>(distance.value);
    }
    if (elevationHold.present) {
      map['elevation_hold'] = Variable<double>(elevationHold.value);
    }
    if (windageHold.present) {
      map['windage_hold'] = Variable<double>(windageHold.value);
    }
    if (windSpeed.present) {
      map['wind_speed'] = Variable<double>(windSpeed.value);
    }
    if (windDirection.present) {
      map['wind_direction'] = Variable<String>(
        $DopeEntriesTable.$converterwindDirectionn.toSql(windDirection.value),
      );
    }
    if (temperature.present) {
      map['temperature'] = Variable<double>(temperature.value);
    }
    if (pressure.present) {
      map['pressure'] = Variable<double>(pressure.value);
    }
    if (humidity.present) {
      map['humidity'] = Variable<double>(humidity.value);
    }
    if (altitude.present) {
      map['altitude'] = Variable<double>(altitude.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $DopeEntriesTable.$convertersource.toSql(source.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DopeEntriesCompanion(')
          ..write('id: $id, ')
          ..write('loadoutId: $loadoutId, ')
          ..write('distance: $distance, ')
          ..write('elevationHold: $elevationHold, ')
          ..write('windageHold: $windageHold, ')
          ..write('windSpeed: $windSpeed, ')
          ..write('windDirection: $windDirection, ')
          ..write('temperature: $temperature, ')
          ..write('pressure: $pressure, ')
          ..write('humidity: $humidity, ')
          ..write('altitude: $altitude, ')
          ..write('source: $source, ')
          ..write('notes: $notes, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }
}

class $RangeSessionsTable extends RangeSessions
    with TableInfo<$RangeSessionsTable, RangeSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RangeSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _temperatureMeta = const VerificationMeta(
    'temperature',
  );
  @override
  late final GeneratedColumn<double> temperature = GeneratedColumn<double>(
    'temperature',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pressureMeta = const VerificationMeta(
    'pressure',
  );
  @override
  late final GeneratedColumn<double> pressure = GeneratedColumn<double>(
    'pressure',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _humidityMeta = const VerificationMeta(
    'humidity',
  );
  @override
  late final GeneratedColumn<double> humidity = GeneratedColumn<double>(
    'humidity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _altitudeMeta = const VerificationMeta(
    'altitude',
  );
  @override
  late final GeneratedColumn<double> altitude = GeneratedColumn<double>(
    'altitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _windSpeedMeta = const VerificationMeta(
    'windSpeed',
  );
  @override
  late final GeneratedColumn<double> windSpeed = GeneratedColumn<double>(
    'wind_speed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WindDirectionClock?, String>
  windDirection =
      GeneratedColumn<String>(
        'wind_direction',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<WindDirectionClock?>(
        $RangeSessionsTable.$converterwindDirectionn,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    startedAt,
    endedAt,
    location,
    temperature,
    pressure,
    humidity,
    altitude,
    windSpeed,
    windDirection,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'range_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RangeSession> instance, {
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
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('temperature')) {
      context.handle(
        _temperatureMeta,
        temperature.isAcceptableOrUnknown(
          data['temperature']!,
          _temperatureMeta,
        ),
      );
    }
    if (data.containsKey('pressure')) {
      context.handle(
        _pressureMeta,
        pressure.isAcceptableOrUnknown(data['pressure']!, _pressureMeta),
      );
    }
    if (data.containsKey('humidity')) {
      context.handle(
        _humidityMeta,
        humidity.isAcceptableOrUnknown(data['humidity']!, _humidityMeta),
      );
    }
    if (data.containsKey('altitude')) {
      context.handle(
        _altitudeMeta,
        altitude.isAcceptableOrUnknown(data['altitude']!, _altitudeMeta),
      );
    }
    if (data.containsKey('wind_speed')) {
      context.handle(
        _windSpeedMeta,
        windSpeed.isAcceptableOrUnknown(data['wind_speed']!, _windSpeedMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RangeSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RangeSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      temperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temperature'],
      ),
      pressure: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pressure'],
      ),
      humidity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}humidity'],
      ),
      altitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude'],
      ),
      windSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wind_speed'],
      ),
      windDirection: $RangeSessionsTable.$converterwindDirectionn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}wind_direction'],
        ),
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $RangeSessionsTable createAlias(String alias) {
    return $RangeSessionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<WindDirectionClock, String, String>
  $converterwindDirection = const EnumNameConverter<WindDirectionClock>(
    WindDirectionClock.values,
  );
  static JsonTypeConverter2<WindDirectionClock?, String?, String?>
  $converterwindDirectionn = JsonTypeConverter2.asNullable(
    $converterwindDirection,
  );
}

class RangeSession extends DataClass implements Insertable<RangeSession> {
  final int id;
  final String name;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? location;
  final double? temperature;
  final double? pressure;
  final double? humidity;
  final double? altitude;
  final double? windSpeed;
  final WindDirectionClock? windDirection;
  final String? notes;
  const RangeSession({
    required this.id,
    required this.name,
    required this.startedAt,
    this.endedAt,
    this.location,
    this.temperature,
    this.pressure,
    this.humidity,
    this.altitude,
    this.windSpeed,
    this.windDirection,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || temperature != null) {
      map['temperature'] = Variable<double>(temperature);
    }
    if (!nullToAbsent || pressure != null) {
      map['pressure'] = Variable<double>(pressure);
    }
    if (!nullToAbsent || humidity != null) {
      map['humidity'] = Variable<double>(humidity);
    }
    if (!nullToAbsent || altitude != null) {
      map['altitude'] = Variable<double>(altitude);
    }
    if (!nullToAbsent || windSpeed != null) {
      map['wind_speed'] = Variable<double>(windSpeed);
    }
    if (!nullToAbsent || windDirection != null) {
      map['wind_direction'] = Variable<String>(
        $RangeSessionsTable.$converterwindDirectionn.toSql(windDirection),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  RangeSessionsCompanion toCompanion(bool nullToAbsent) {
    return RangeSessionsCompanion(
      id: Value(id),
      name: Value(name),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      temperature: temperature == null && nullToAbsent
          ? const Value.absent()
          : Value(temperature),
      pressure: pressure == null && nullToAbsent
          ? const Value.absent()
          : Value(pressure),
      humidity: humidity == null && nullToAbsent
          ? const Value.absent()
          : Value(humidity),
      altitude: altitude == null && nullToAbsent
          ? const Value.absent()
          : Value(altitude),
      windSpeed: windSpeed == null && nullToAbsent
          ? const Value.absent()
          : Value(windSpeed),
      windDirection: windDirection == null && nullToAbsent
          ? const Value.absent()
          : Value(windDirection),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory RangeSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RangeSession(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      location: serializer.fromJson<String?>(json['location']),
      temperature: serializer.fromJson<double?>(json['temperature']),
      pressure: serializer.fromJson<double?>(json['pressure']),
      humidity: serializer.fromJson<double?>(json['humidity']),
      altitude: serializer.fromJson<double?>(json['altitude']),
      windSpeed: serializer.fromJson<double?>(json['windSpeed']),
      windDirection: $RangeSessionsTable.$converterwindDirectionn.fromJson(
        serializer.fromJson<String?>(json['windDirection']),
      ),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'location': serializer.toJson<String?>(location),
      'temperature': serializer.toJson<double?>(temperature),
      'pressure': serializer.toJson<double?>(pressure),
      'humidity': serializer.toJson<double?>(humidity),
      'altitude': serializer.toJson<double?>(altitude),
      'windSpeed': serializer.toJson<double?>(windSpeed),
      'windDirection': serializer.toJson<String?>(
        $RangeSessionsTable.$converterwindDirectionn.toJson(windDirection),
      ),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  RangeSession copyWith({
    int? id,
    String? name,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> location = const Value.absent(),
    Value<double?> temperature = const Value.absent(),
    Value<double?> pressure = const Value.absent(),
    Value<double?> humidity = const Value.absent(),
    Value<double?> altitude = const Value.absent(),
    Value<double?> windSpeed = const Value.absent(),
    Value<WindDirectionClock?> windDirection = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => RangeSession(
    id: id ?? this.id,
    name: name ?? this.name,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    location: location.present ? location.value : this.location,
    temperature: temperature.present ? temperature.value : this.temperature,
    pressure: pressure.present ? pressure.value : this.pressure,
    humidity: humidity.present ? humidity.value : this.humidity,
    altitude: altitude.present ? altitude.value : this.altitude,
    windSpeed: windSpeed.present ? windSpeed.value : this.windSpeed,
    windDirection: windDirection.present
        ? windDirection.value
        : this.windDirection,
    notes: notes.present ? notes.value : this.notes,
  );
  RangeSession copyWithCompanion(RangeSessionsCompanion data) {
    return RangeSession(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      location: data.location.present ? data.location.value : this.location,
      temperature: data.temperature.present
          ? data.temperature.value
          : this.temperature,
      pressure: data.pressure.present ? data.pressure.value : this.pressure,
      humidity: data.humidity.present ? data.humidity.value : this.humidity,
      altitude: data.altitude.present ? data.altitude.value : this.altitude,
      windSpeed: data.windSpeed.present ? data.windSpeed.value : this.windSpeed,
      windDirection: data.windDirection.present
          ? data.windDirection.value
          : this.windDirection,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RangeSession(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('location: $location, ')
          ..write('temperature: $temperature, ')
          ..write('pressure: $pressure, ')
          ..write('humidity: $humidity, ')
          ..write('altitude: $altitude, ')
          ..write('windSpeed: $windSpeed, ')
          ..write('windDirection: $windDirection, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    startedAt,
    endedAt,
    location,
    temperature,
    pressure,
    humidity,
    altitude,
    windSpeed,
    windDirection,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RangeSession &&
          other.id == this.id &&
          other.name == this.name &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.location == this.location &&
          other.temperature == this.temperature &&
          other.pressure == this.pressure &&
          other.humidity == this.humidity &&
          other.altitude == this.altitude &&
          other.windSpeed == this.windSpeed &&
          other.windDirection == this.windDirection &&
          other.notes == this.notes);
}

class RangeSessionsCompanion extends UpdateCompanion<RangeSession> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> location;
  final Value<double?> temperature;
  final Value<double?> pressure;
  final Value<double?> humidity;
  final Value<double?> altitude;
  final Value<double?> windSpeed;
  final Value<WindDirectionClock?> windDirection;
  final Value<String?> notes;
  const RangeSessionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.location = const Value.absent(),
    this.temperature = const Value.absent(),
    this.pressure = const Value.absent(),
    this.humidity = const Value.absent(),
    this.altitude = const Value.absent(),
    this.windSpeed = const Value.absent(),
    this.windDirection = const Value.absent(),
    this.notes = const Value.absent(),
  });
  RangeSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.location = const Value.absent(),
    this.temperature = const Value.absent(),
    this.pressure = const Value.absent(),
    this.humidity = const Value.absent(),
    this.altitude = const Value.absent(),
    this.windSpeed = const Value.absent(),
    this.windDirection = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       startedAt = Value(startedAt);
  static Insertable<RangeSession> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? location,
    Expression<double>? temperature,
    Expression<double>? pressure,
    Expression<double>? humidity,
    Expression<double>? altitude,
    Expression<double>? windSpeed,
    Expression<String>? windDirection,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (location != null) 'location': location,
      if (temperature != null) 'temperature': temperature,
      if (pressure != null) 'pressure': pressure,
      if (humidity != null) 'humidity': humidity,
      if (altitude != null) 'altitude': altitude,
      if (windSpeed != null) 'wind_speed': windSpeed,
      if (windDirection != null) 'wind_direction': windDirection,
      if (notes != null) 'notes': notes,
    });
  }

  RangeSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String?>? location,
    Value<double?>? temperature,
    Value<double?>? pressure,
    Value<double?>? humidity,
    Value<double?>? altitude,
    Value<double?>? windSpeed,
    Value<WindDirectionClock?>? windDirection,
    Value<String?>? notes,
  }) {
    return RangeSessionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      location: location ?? this.location,
      temperature: temperature ?? this.temperature,
      pressure: pressure ?? this.pressure,
      humidity: humidity ?? this.humidity,
      altitude: altitude ?? this.altitude,
      windSpeed: windSpeed ?? this.windSpeed,
      windDirection: windDirection ?? this.windDirection,
      notes: notes ?? this.notes,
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
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (temperature.present) {
      map['temperature'] = Variable<double>(temperature.value);
    }
    if (pressure.present) {
      map['pressure'] = Variable<double>(pressure.value);
    }
    if (humidity.present) {
      map['humidity'] = Variable<double>(humidity.value);
    }
    if (altitude.present) {
      map['altitude'] = Variable<double>(altitude.value);
    }
    if (windSpeed.present) {
      map['wind_speed'] = Variable<double>(windSpeed.value);
    }
    if (windDirection.present) {
      map['wind_direction'] = Variable<String>(
        $RangeSessionsTable.$converterwindDirectionn.toSql(windDirection.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RangeSessionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('location: $location, ')
          ..write('temperature: $temperature, ')
          ..write('pressure: $pressure, ')
          ..write('humidity: $humidity, ')
          ..write('altitude: $altitude, ')
          ..write('windSpeed: $windSpeed, ')
          ..write('windDirection: $windDirection, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $ShotsTable extends Shots with TableInfo<$ShotsTable, Shot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShotsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES range_sessions (id)',
    ),
  );
  static const VerificationMeta _loadoutIdMeta = const VerificationMeta(
    'loadoutId',
  );
  @override
  late final GeneratedColumn<int> loadoutId = GeneratedColumn<int>(
    'loadout_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES loadouts (id)',
    ),
  );
  static const VerificationMeta _distanceMeta = const VerificationMeta(
    'distance',
  );
  @override
  late final GeneratedColumn<double> distance = GeneratedColumn<double>(
    'distance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _elevationHoldMeta = const VerificationMeta(
    'elevationHold',
  );
  @override
  late final GeneratedColumn<double> elevationHold = GeneratedColumn<double>(
    'elevation_hold',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _windageHoldMeta = const VerificationMeta(
    'windageHold',
  );
  @override
  late final GeneratedColumn<double> windageHold = GeneratedColumn<double>(
    'windage_hold',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _impactOffsetVerticalMeta =
      const VerificationMeta('impactOffsetVertical');
  @override
  late final GeneratedColumn<double> impactOffsetVertical =
      GeneratedColumn<double>(
        'impact_offset_vertical',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _impactOffsetHorizontalMeta =
      const VerificationMeta('impactOffsetHorizontal');
  @override
  late final GeneratedColumn<double> impactOffsetHorizontal =
      GeneratedColumn<double>(
        'impact_offset_horizontal',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hitMeta = const VerificationMeta('hit');
  @override
  late final GeneratedColumn<bool> hit = GeneratedColumn<bool>(
    'hit',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hit" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firedAtMeta = const VerificationMeta(
    'firedAt',
  );
  @override
  late final GeneratedColumn<DateTime> firedAt = GeneratedColumn<DateTime>(
    'fired_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    loadoutId,
    distance,
    elevationHold,
    windageHold,
    impactOffsetVertical,
    impactOffsetHorizontal,
    hit,
    notes,
    firedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shots';
  @override
  VerificationContext validateIntegrity(
    Insertable<Shot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('loadout_id')) {
      context.handle(
        _loadoutIdMeta,
        loadoutId.isAcceptableOrUnknown(data['loadout_id']!, _loadoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loadoutIdMeta);
    }
    if (data.containsKey('distance')) {
      context.handle(
        _distanceMeta,
        distance.isAcceptableOrUnknown(data['distance']!, _distanceMeta),
      );
    } else if (isInserting) {
      context.missing(_distanceMeta);
    }
    if (data.containsKey('elevation_hold')) {
      context.handle(
        _elevationHoldMeta,
        elevationHold.isAcceptableOrUnknown(
          data['elevation_hold']!,
          _elevationHoldMeta,
        ),
      );
    }
    if (data.containsKey('windage_hold')) {
      context.handle(
        _windageHoldMeta,
        windageHold.isAcceptableOrUnknown(
          data['windage_hold']!,
          _windageHoldMeta,
        ),
      );
    }
    if (data.containsKey('impact_offset_vertical')) {
      context.handle(
        _impactOffsetVerticalMeta,
        impactOffsetVertical.isAcceptableOrUnknown(
          data['impact_offset_vertical']!,
          _impactOffsetVerticalMeta,
        ),
      );
    }
    if (data.containsKey('impact_offset_horizontal')) {
      context.handle(
        _impactOffsetHorizontalMeta,
        impactOffsetHorizontal.isAcceptableOrUnknown(
          data['impact_offset_horizontal']!,
          _impactOffsetHorizontalMeta,
        ),
      );
    }
    if (data.containsKey('hit')) {
      context.handle(
        _hitMeta,
        hit.isAcceptableOrUnknown(data['hit']!, _hitMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('fired_at')) {
      context.handle(
        _firedAtMeta,
        firedAt.isAcceptableOrUnknown(data['fired_at']!, _firedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_firedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Shot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Shot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      loadoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}loadout_id'],
      )!,
      distance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance'],
      )!,
      elevationHold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}elevation_hold'],
      ),
      windageHold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}windage_hold'],
      ),
      impactOffsetVertical: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}impact_offset_vertical'],
      ),
      impactOffsetHorizontal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}impact_offset_horizontal'],
      ),
      hit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hit'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      firedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fired_at'],
      )!,
    );
  }

  @override
  $ShotsTable createAlias(String alias) {
    return $ShotsTable(attachedDatabase, alias);
  }
}

class Shot extends DataClass implements Insertable<Shot> {
  final int id;
  final int sessionId;
  final int loadoutId;
  final double distance;
  final double? elevationHold;
  final double? windageHold;
  final double? impactOffsetVertical;
  final double? impactOffsetHorizontal;
  final bool hit;
  final String? notes;
  final DateTime firedAt;
  const Shot({
    required this.id,
    required this.sessionId,
    required this.loadoutId,
    required this.distance,
    this.elevationHold,
    this.windageHold,
    this.impactOffsetVertical,
    this.impactOffsetHorizontal,
    required this.hit,
    this.notes,
    required this.firedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['loadout_id'] = Variable<int>(loadoutId);
    map['distance'] = Variable<double>(distance);
    if (!nullToAbsent || elevationHold != null) {
      map['elevation_hold'] = Variable<double>(elevationHold);
    }
    if (!nullToAbsent || windageHold != null) {
      map['windage_hold'] = Variable<double>(windageHold);
    }
    if (!nullToAbsent || impactOffsetVertical != null) {
      map['impact_offset_vertical'] = Variable<double>(impactOffsetVertical);
    }
    if (!nullToAbsent || impactOffsetHorizontal != null) {
      map['impact_offset_horizontal'] = Variable<double>(
        impactOffsetHorizontal,
      );
    }
    map['hit'] = Variable<bool>(hit);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['fired_at'] = Variable<DateTime>(firedAt);
    return map;
  }

  ShotsCompanion toCompanion(bool nullToAbsent) {
    return ShotsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      loadoutId: Value(loadoutId),
      distance: Value(distance),
      elevationHold: elevationHold == null && nullToAbsent
          ? const Value.absent()
          : Value(elevationHold),
      windageHold: windageHold == null && nullToAbsent
          ? const Value.absent()
          : Value(windageHold),
      impactOffsetVertical: impactOffsetVertical == null && nullToAbsent
          ? const Value.absent()
          : Value(impactOffsetVertical),
      impactOffsetHorizontal: impactOffsetHorizontal == null && nullToAbsent
          ? const Value.absent()
          : Value(impactOffsetHorizontal),
      hit: Value(hit),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      firedAt: Value(firedAt),
    );
  }

  factory Shot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Shot(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      loadoutId: serializer.fromJson<int>(json['loadoutId']),
      distance: serializer.fromJson<double>(json['distance']),
      elevationHold: serializer.fromJson<double?>(json['elevationHold']),
      windageHold: serializer.fromJson<double?>(json['windageHold']),
      impactOffsetVertical: serializer.fromJson<double?>(
        json['impactOffsetVertical'],
      ),
      impactOffsetHorizontal: serializer.fromJson<double?>(
        json['impactOffsetHorizontal'],
      ),
      hit: serializer.fromJson<bool>(json['hit']),
      notes: serializer.fromJson<String?>(json['notes']),
      firedAt: serializer.fromJson<DateTime>(json['firedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'loadoutId': serializer.toJson<int>(loadoutId),
      'distance': serializer.toJson<double>(distance),
      'elevationHold': serializer.toJson<double?>(elevationHold),
      'windageHold': serializer.toJson<double?>(windageHold),
      'impactOffsetVertical': serializer.toJson<double?>(impactOffsetVertical),
      'impactOffsetHorizontal': serializer.toJson<double?>(
        impactOffsetHorizontal,
      ),
      'hit': serializer.toJson<bool>(hit),
      'notes': serializer.toJson<String?>(notes),
      'firedAt': serializer.toJson<DateTime>(firedAt),
    };
  }

  Shot copyWith({
    int? id,
    int? sessionId,
    int? loadoutId,
    double? distance,
    Value<double?> elevationHold = const Value.absent(),
    Value<double?> windageHold = const Value.absent(),
    Value<double?> impactOffsetVertical = const Value.absent(),
    Value<double?> impactOffsetHorizontal = const Value.absent(),
    bool? hit,
    Value<String?> notes = const Value.absent(),
    DateTime? firedAt,
  }) => Shot(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    loadoutId: loadoutId ?? this.loadoutId,
    distance: distance ?? this.distance,
    elevationHold: elevationHold.present
        ? elevationHold.value
        : this.elevationHold,
    windageHold: windageHold.present ? windageHold.value : this.windageHold,
    impactOffsetVertical: impactOffsetVertical.present
        ? impactOffsetVertical.value
        : this.impactOffsetVertical,
    impactOffsetHorizontal: impactOffsetHorizontal.present
        ? impactOffsetHorizontal.value
        : this.impactOffsetHorizontal,
    hit: hit ?? this.hit,
    notes: notes.present ? notes.value : this.notes,
    firedAt: firedAt ?? this.firedAt,
  );
  Shot copyWithCompanion(ShotsCompanion data) {
    return Shot(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      loadoutId: data.loadoutId.present ? data.loadoutId.value : this.loadoutId,
      distance: data.distance.present ? data.distance.value : this.distance,
      elevationHold: data.elevationHold.present
          ? data.elevationHold.value
          : this.elevationHold,
      windageHold: data.windageHold.present
          ? data.windageHold.value
          : this.windageHold,
      impactOffsetVertical: data.impactOffsetVertical.present
          ? data.impactOffsetVertical.value
          : this.impactOffsetVertical,
      impactOffsetHorizontal: data.impactOffsetHorizontal.present
          ? data.impactOffsetHorizontal.value
          : this.impactOffsetHorizontal,
      hit: data.hit.present ? data.hit.value : this.hit,
      notes: data.notes.present ? data.notes.value : this.notes,
      firedAt: data.firedAt.present ? data.firedAt.value : this.firedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Shot(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('loadoutId: $loadoutId, ')
          ..write('distance: $distance, ')
          ..write('elevationHold: $elevationHold, ')
          ..write('windageHold: $windageHold, ')
          ..write('impactOffsetVertical: $impactOffsetVertical, ')
          ..write('impactOffsetHorizontal: $impactOffsetHorizontal, ')
          ..write('hit: $hit, ')
          ..write('notes: $notes, ')
          ..write('firedAt: $firedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    loadoutId,
    distance,
    elevationHold,
    windageHold,
    impactOffsetVertical,
    impactOffsetHorizontal,
    hit,
    notes,
    firedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Shot &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.loadoutId == this.loadoutId &&
          other.distance == this.distance &&
          other.elevationHold == this.elevationHold &&
          other.windageHold == this.windageHold &&
          other.impactOffsetVertical == this.impactOffsetVertical &&
          other.impactOffsetHorizontal == this.impactOffsetHorizontal &&
          other.hit == this.hit &&
          other.notes == this.notes &&
          other.firedAt == this.firedAt);
}

class ShotsCompanion extends UpdateCompanion<Shot> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int> loadoutId;
  final Value<double> distance;
  final Value<double?> elevationHold;
  final Value<double?> windageHold;
  final Value<double?> impactOffsetVertical;
  final Value<double?> impactOffsetHorizontal;
  final Value<bool> hit;
  final Value<String?> notes;
  final Value<DateTime> firedAt;
  const ShotsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.loadoutId = const Value.absent(),
    this.distance = const Value.absent(),
    this.elevationHold = const Value.absent(),
    this.windageHold = const Value.absent(),
    this.impactOffsetVertical = const Value.absent(),
    this.impactOffsetHorizontal = const Value.absent(),
    this.hit = const Value.absent(),
    this.notes = const Value.absent(),
    this.firedAt = const Value.absent(),
  });
  ShotsCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required int loadoutId,
    required double distance,
    this.elevationHold = const Value.absent(),
    this.windageHold = const Value.absent(),
    this.impactOffsetVertical = const Value.absent(),
    this.impactOffsetHorizontal = const Value.absent(),
    this.hit = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime firedAt,
  }) : sessionId = Value(sessionId),
       loadoutId = Value(loadoutId),
       distance = Value(distance),
       firedAt = Value(firedAt);
  static Insertable<Shot> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? loadoutId,
    Expression<double>? distance,
    Expression<double>? elevationHold,
    Expression<double>? windageHold,
    Expression<double>? impactOffsetVertical,
    Expression<double>? impactOffsetHorizontal,
    Expression<bool>? hit,
    Expression<String>? notes,
    Expression<DateTime>? firedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (loadoutId != null) 'loadout_id': loadoutId,
      if (distance != null) 'distance': distance,
      if (elevationHold != null) 'elevation_hold': elevationHold,
      if (windageHold != null) 'windage_hold': windageHold,
      if (impactOffsetVertical != null)
        'impact_offset_vertical': impactOffsetVertical,
      if (impactOffsetHorizontal != null)
        'impact_offset_horizontal': impactOffsetHorizontal,
      if (hit != null) 'hit': hit,
      if (notes != null) 'notes': notes,
      if (firedAt != null) 'fired_at': firedAt,
    });
  }

  ShotsCompanion copyWith({
    Value<int>? id,
    Value<int>? sessionId,
    Value<int>? loadoutId,
    Value<double>? distance,
    Value<double?>? elevationHold,
    Value<double?>? windageHold,
    Value<double?>? impactOffsetVertical,
    Value<double?>? impactOffsetHorizontal,
    Value<bool>? hit,
    Value<String?>? notes,
    Value<DateTime>? firedAt,
  }) {
    return ShotsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      loadoutId: loadoutId ?? this.loadoutId,
      distance: distance ?? this.distance,
      elevationHold: elevationHold ?? this.elevationHold,
      windageHold: windageHold ?? this.windageHold,
      impactOffsetVertical: impactOffsetVertical ?? this.impactOffsetVertical,
      impactOffsetHorizontal:
          impactOffsetHorizontal ?? this.impactOffsetHorizontal,
      hit: hit ?? this.hit,
      notes: notes ?? this.notes,
      firedAt: firedAt ?? this.firedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (loadoutId.present) {
      map['loadout_id'] = Variable<int>(loadoutId.value);
    }
    if (distance.present) {
      map['distance'] = Variable<double>(distance.value);
    }
    if (elevationHold.present) {
      map['elevation_hold'] = Variable<double>(elevationHold.value);
    }
    if (windageHold.present) {
      map['windage_hold'] = Variable<double>(windageHold.value);
    }
    if (impactOffsetVertical.present) {
      map['impact_offset_vertical'] = Variable<double>(
        impactOffsetVertical.value,
      );
    }
    if (impactOffsetHorizontal.present) {
      map['impact_offset_horizontal'] = Variable<double>(
        impactOffsetHorizontal.value,
      );
    }
    if (hit.present) {
      map['hit'] = Variable<bool>(hit.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (firedAt.present) {
      map['fired_at'] = Variable<DateTime>(firedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShotsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('loadoutId: $loadoutId, ')
          ..write('distance: $distance, ')
          ..write('elevationHold: $elevationHold, ')
          ..write('windageHold: $windageHold, ')
          ..write('impactOffsetVertical: $impactOffsetVertical, ')
          ..write('impactOffsetHorizontal: $impactOffsetHorizontal, ')
          ..write('hit: $hit, ')
          ..write('notes: $notes, ')
          ..write('firedAt: $firedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GunsTable guns = $GunsTable(this);
  late final $ScopesTable scopes = $ScopesTable(this);
  late final $LoadsTable loads = $LoadsTable(this);
  late final $LoadoutsTable loadouts = $LoadoutsTable(this);
  late final $DopeEntriesTable dopeEntries = $DopeEntriesTable(this);
  late final $RangeSessionsTable rangeSessions = $RangeSessionsTable(this);
  late final $ShotsTable shots = $ShotsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    guns,
    scopes,
    loads,
    loadouts,
    dopeEntries,
    rangeSessions,
    shots,
  ];
}

typedef $$GunsTableCreateCompanionBuilder =
    GunsCompanion Function({
      Value<int> id,
      required String name,
      required FirearmCategory category,
      Value<String?> manufacturer,
      Value<String?> model,
      Value<String?> serialNumber,
      required String caliber,
      Value<double?> barrelLength,
      Value<String?> twistRate,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$GunsTableUpdateCompanionBuilder =
    GunsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<FirearmCategory> category,
      Value<String?> manufacturer,
      Value<String?> model,
      Value<String?> serialNumber,
      Value<String> caliber,
      Value<double?> barrelLength,
      Value<String?> twistRate,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$GunsTableReferences
    extends BaseReferences<_$AppDatabase, $GunsTable, Gun> {
  $$GunsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LoadoutsTable, List<Loadout>> _loadoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.loadouts,
    aliasName: $_aliasNameGenerator(db.guns.id, db.loadouts.gunId),
  );

  $$LoadoutsTableProcessedTableManager get loadoutsRefs {
    final manager = $$LoadoutsTableTableManager(
      $_db,
      $_db.loadouts,
    ).filter((f) => f.gunId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loadoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GunsTableFilterComposer extends Composer<_$AppDatabase, $GunsTable> {
  $$GunsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<FirearmCategory, FirearmCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caliber => $composableBuilder(
    column: $table.caliber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get barrelLength => $composableBuilder(
    column: $table.barrelLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get twistRate => $composableBuilder(
    column: $table.twistRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> loadoutsRefs(
    Expression<bool> Function($$LoadoutsTableFilterComposer f) f,
  ) {
    final $$LoadoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.gunId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableFilterComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GunsTableOrderingComposer extends Composer<_$AppDatabase, $GunsTable> {
  $$GunsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caliber => $composableBuilder(
    column: $table.caliber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get barrelLength => $composableBuilder(
    column: $table.barrelLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get twistRate => $composableBuilder(
    column: $table.twistRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GunsTable> {
  $$GunsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<FirearmCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caliber =>
      $composableBuilder(column: $table.caliber, builder: (column) => column);

  GeneratedColumn<double> get barrelLength => $composableBuilder(
    column: $table.barrelLength,
    builder: (column) => column,
  );

  GeneratedColumn<String> get twistRate =>
      $composableBuilder(column: $table.twistRate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> loadoutsRefs<T extends Object>(
    Expression<T> Function($$LoadoutsTableAnnotationComposer a) f,
  ) {
    final $$LoadoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.gunId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GunsTable,
          Gun,
          $$GunsTableFilterComposer,
          $$GunsTableOrderingComposer,
          $$GunsTableAnnotationComposer,
          $$GunsTableCreateCompanionBuilder,
          $$GunsTableUpdateCompanionBuilder,
          (Gun, $$GunsTableReferences),
          Gun,
          PrefetchHooks Function({bool loadoutsRefs})
        > {
  $$GunsTableTableManager(_$AppDatabase db, $GunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<FirearmCategory> category = const Value.absent(),
                Value<String?> manufacturer = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> serialNumber = const Value.absent(),
                Value<String> caliber = const Value.absent(),
                Value<double?> barrelLength = const Value.absent(),
                Value<String?> twistRate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => GunsCompanion(
                id: id,
                name: name,
                category: category,
                manufacturer: manufacturer,
                model: model,
                serialNumber: serialNumber,
                caliber: caliber,
                barrelLength: barrelLength,
                twistRate: twistRate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required FirearmCategory category,
                Value<String?> manufacturer = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> serialNumber = const Value.absent(),
                required String caliber,
                Value<double?> barrelLength = const Value.absent(),
                Value<String?> twistRate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => GunsCompanion.insert(
                id: id,
                name: name,
                category: category,
                manufacturer: manufacturer,
                model: model,
                serialNumber: serialNumber,
                caliber: caliber,
                barrelLength: barrelLength,
                twistRate: twistRate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$GunsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({loadoutsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (loadoutsRefs) db.loadouts],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (loadoutsRefs)
                    await $_getPrefetchedData<Gun, $GunsTable, Loadout>(
                      currentTable: table,
                      referencedTable: $$GunsTableReferences._loadoutsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$GunsTableReferences(db, table, p0).loadoutsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.gunId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$GunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GunsTable,
      Gun,
      $$GunsTableFilterComposer,
      $$GunsTableOrderingComposer,
      $$GunsTableAnnotationComposer,
      $$GunsTableCreateCompanionBuilder,
      $$GunsTableUpdateCompanionBuilder,
      (Gun, $$GunsTableReferences),
      Gun,
      PrefetchHooks Function({bool loadoutsRefs})
    >;
typedef $$ScopesTableCreateCompanionBuilder =
    ScopesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> manufacturer,
      Value<String?> model,
      required ClickUnit clickUnit,
      required double clickValue,
      Value<double?> magnificationMin,
      Value<double?> magnificationMax,
      Value<String?> reticle,
      Value<double?> objectiveDiameter,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ScopesTableUpdateCompanionBuilder =
    ScopesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> manufacturer,
      Value<String?> model,
      Value<ClickUnit> clickUnit,
      Value<double> clickValue,
      Value<double?> magnificationMin,
      Value<double?> magnificationMax,
      Value<String?> reticle,
      Value<double?> objectiveDiameter,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ScopesTableReferences
    extends BaseReferences<_$AppDatabase, $ScopesTable, Scope> {
  $$ScopesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LoadoutsTable, List<Loadout>> _loadoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.loadouts,
    aliasName: $_aliasNameGenerator(db.scopes.id, db.loadouts.scopeId),
  );

  $$LoadoutsTableProcessedTableManager get loadoutsRefs {
    final manager = $$LoadoutsTableTableManager(
      $_db,
      $_db.loadouts,
    ).filter((f) => f.scopeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loadoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ScopesTableFilterComposer
    extends Composer<_$AppDatabase, $ScopesTable> {
  $$ScopesTableFilterComposer({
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

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ClickUnit, ClickUnit, String> get clickUnit =>
      $composableBuilder(
        column: $table.clickUnit,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get clickValue => $composableBuilder(
    column: $table.clickValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get magnificationMin => $composableBuilder(
    column: $table.magnificationMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get magnificationMax => $composableBuilder(
    column: $table.magnificationMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reticle => $composableBuilder(
    column: $table.reticle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get objectiveDiameter => $composableBuilder(
    column: $table.objectiveDiameter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> loadoutsRefs(
    Expression<bool> Function($$LoadoutsTableFilterComposer f) f,
  ) {
    final $$LoadoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.scopeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableFilterComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ScopesTableOrderingComposer
    extends Composer<_$AppDatabase, $ScopesTable> {
  $$ScopesTableOrderingComposer({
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

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clickUnit => $composableBuilder(
    column: $table.clickUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get clickValue => $composableBuilder(
    column: $table.clickValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get magnificationMin => $composableBuilder(
    column: $table.magnificationMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get magnificationMax => $composableBuilder(
    column: $table.magnificationMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reticle => $composableBuilder(
    column: $table.reticle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get objectiveDiameter => $composableBuilder(
    column: $table.objectiveDiameter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScopesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScopesTable> {
  $$ScopesTableAnnotationComposer({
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

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ClickUnit, String> get clickUnit =>
      $composableBuilder(column: $table.clickUnit, builder: (column) => column);

  GeneratedColumn<double> get clickValue => $composableBuilder(
    column: $table.clickValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get magnificationMin => $composableBuilder(
    column: $table.magnificationMin,
    builder: (column) => column,
  );

  GeneratedColumn<double> get magnificationMax => $composableBuilder(
    column: $table.magnificationMax,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reticle =>
      $composableBuilder(column: $table.reticle, builder: (column) => column);

  GeneratedColumn<double> get objectiveDiameter => $composableBuilder(
    column: $table.objectiveDiameter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> loadoutsRefs<T extends Object>(
    Expression<T> Function($$LoadoutsTableAnnotationComposer a) f,
  ) {
    final $$LoadoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.scopeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ScopesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScopesTable,
          Scope,
          $$ScopesTableFilterComposer,
          $$ScopesTableOrderingComposer,
          $$ScopesTableAnnotationComposer,
          $$ScopesTableCreateCompanionBuilder,
          $$ScopesTableUpdateCompanionBuilder,
          (Scope, $$ScopesTableReferences),
          Scope,
          PrefetchHooks Function({bool loadoutsRefs})
        > {
  $$ScopesTableTableManager(_$AppDatabase db, $ScopesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScopesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScopesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScopesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> manufacturer = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<ClickUnit> clickUnit = const Value.absent(),
                Value<double> clickValue = const Value.absent(),
                Value<double?> magnificationMin = const Value.absent(),
                Value<double?> magnificationMax = const Value.absent(),
                Value<String?> reticle = const Value.absent(),
                Value<double?> objectiveDiameter = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ScopesCompanion(
                id: id,
                name: name,
                manufacturer: manufacturer,
                model: model,
                clickUnit: clickUnit,
                clickValue: clickValue,
                magnificationMin: magnificationMin,
                magnificationMax: magnificationMax,
                reticle: reticle,
                objectiveDiameter: objectiveDiameter,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> manufacturer = const Value.absent(),
                Value<String?> model = const Value.absent(),
                required ClickUnit clickUnit,
                required double clickValue,
                Value<double?> magnificationMin = const Value.absent(),
                Value<double?> magnificationMax = const Value.absent(),
                Value<String?> reticle = const Value.absent(),
                Value<double?> objectiveDiameter = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ScopesCompanion.insert(
                id: id,
                name: name,
                manufacturer: manufacturer,
                model: model,
                clickUnit: clickUnit,
                clickValue: clickValue,
                magnificationMin: magnificationMin,
                magnificationMax: magnificationMax,
                reticle: reticle,
                objectiveDiameter: objectiveDiameter,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ScopesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({loadoutsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (loadoutsRefs) db.loadouts],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (loadoutsRefs)
                    await $_getPrefetchedData<Scope, $ScopesTable, Loadout>(
                      currentTable: table,
                      referencedTable: $$ScopesTableReferences
                          ._loadoutsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ScopesTableReferences(db, table, p0).loadoutsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.scopeId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ScopesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScopesTable,
      Scope,
      $$ScopesTableFilterComposer,
      $$ScopesTableOrderingComposer,
      $$ScopesTableAnnotationComposer,
      $$ScopesTableCreateCompanionBuilder,
      $$ScopesTableUpdateCompanionBuilder,
      (Scope, $$ScopesTableReferences),
      Scope,
      PrefetchHooks Function({bool loadoutsRefs})
    >;
typedef $$LoadsTableCreateCompanionBuilder =
    LoadsCompanion Function({
      Value<int> id,
      required String name,
      required String caliber,
      required double bulletWeight,
      Value<double?> bulletDiameter,
      required double muzzleVelocity,
      Value<double?> bcG1,
      Value<double?> bcG7,
      Value<String?> manufacturer,
      Value<String?> lotNumber,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$LoadsTableUpdateCompanionBuilder =
    LoadsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> caliber,
      Value<double> bulletWeight,
      Value<double?> bulletDiameter,
      Value<double> muzzleVelocity,
      Value<double?> bcG1,
      Value<double?> bcG7,
      Value<String?> manufacturer,
      Value<String?> lotNumber,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$LoadsTableReferences
    extends BaseReferences<_$AppDatabase, $LoadsTable, Load> {
  $$LoadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LoadoutsTable, List<Loadout>> _loadoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.loadouts,
    aliasName: $_aliasNameGenerator(db.loads.id, db.loadouts.loadId),
  );

  $$LoadoutsTableProcessedTableManager get loadoutsRefs {
    final manager = $$LoadoutsTableTableManager(
      $_db,
      $_db.loadouts,
    ).filter((f) => f.loadId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loadoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LoadsTableFilterComposer extends Composer<_$AppDatabase, $LoadsTable> {
  $$LoadsTableFilterComposer({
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

  ColumnFilters<String> get caliber => $composableBuilder(
    column: $table.caliber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bulletWeight => $composableBuilder(
    column: $table.bulletWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bulletDiameter => $composableBuilder(
    column: $table.bulletDiameter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get muzzleVelocity => $composableBuilder(
    column: $table.muzzleVelocity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bcG1 => $composableBuilder(
    column: $table.bcG1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bcG7 => $composableBuilder(
    column: $table.bcG7,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lotNumber => $composableBuilder(
    column: $table.lotNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> loadoutsRefs(
    Expression<bool> Function($$LoadoutsTableFilterComposer f) f,
  ) {
    final $$LoadoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.loadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableFilterComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoadsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoadsTable> {
  $$LoadsTableOrderingComposer({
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

  ColumnOrderings<String> get caliber => $composableBuilder(
    column: $table.caliber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bulletWeight => $composableBuilder(
    column: $table.bulletWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bulletDiameter => $composableBuilder(
    column: $table.bulletDiameter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get muzzleVelocity => $composableBuilder(
    column: $table.muzzleVelocity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bcG1 => $composableBuilder(
    column: $table.bcG1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bcG7 => $composableBuilder(
    column: $table.bcG7,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lotNumber => $composableBuilder(
    column: $table.lotNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LoadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoadsTable> {
  $$LoadsTableAnnotationComposer({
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

  GeneratedColumn<String> get caliber =>
      $composableBuilder(column: $table.caliber, builder: (column) => column);

  GeneratedColumn<double> get bulletWeight => $composableBuilder(
    column: $table.bulletWeight,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bulletDiameter => $composableBuilder(
    column: $table.bulletDiameter,
    builder: (column) => column,
  );

  GeneratedColumn<double> get muzzleVelocity => $composableBuilder(
    column: $table.muzzleVelocity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bcG1 =>
      $composableBuilder(column: $table.bcG1, builder: (column) => column);

  GeneratedColumn<double> get bcG7 =>
      $composableBuilder(column: $table.bcG7, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lotNumber =>
      $composableBuilder(column: $table.lotNumber, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> loadoutsRefs<T extends Object>(
    Expression<T> Function($$LoadoutsTableAnnotationComposer a) f,
  ) {
    final $$LoadoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.loadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoadsTable,
          Load,
          $$LoadsTableFilterComposer,
          $$LoadsTableOrderingComposer,
          $$LoadsTableAnnotationComposer,
          $$LoadsTableCreateCompanionBuilder,
          $$LoadsTableUpdateCompanionBuilder,
          (Load, $$LoadsTableReferences),
          Load,
          PrefetchHooks Function({bool loadoutsRefs})
        > {
  $$LoadsTableTableManager(_$AppDatabase db, $LoadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> caliber = const Value.absent(),
                Value<double> bulletWeight = const Value.absent(),
                Value<double?> bulletDiameter = const Value.absent(),
                Value<double> muzzleVelocity = const Value.absent(),
                Value<double?> bcG1 = const Value.absent(),
                Value<double?> bcG7 = const Value.absent(),
                Value<String?> manufacturer = const Value.absent(),
                Value<String?> lotNumber = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => LoadsCompanion(
                id: id,
                name: name,
                caliber: caliber,
                bulletWeight: bulletWeight,
                bulletDiameter: bulletDiameter,
                muzzleVelocity: muzzleVelocity,
                bcG1: bcG1,
                bcG7: bcG7,
                manufacturer: manufacturer,
                lotNumber: lotNumber,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String caliber,
                required double bulletWeight,
                Value<double?> bulletDiameter = const Value.absent(),
                required double muzzleVelocity,
                Value<double?> bcG1 = const Value.absent(),
                Value<double?> bcG7 = const Value.absent(),
                Value<String?> manufacturer = const Value.absent(),
                Value<String?> lotNumber = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => LoadsCompanion.insert(
                id: id,
                name: name,
                caliber: caliber,
                bulletWeight: bulletWeight,
                bulletDiameter: bulletDiameter,
                muzzleVelocity: muzzleVelocity,
                bcG1: bcG1,
                bcG7: bcG7,
                manufacturer: manufacturer,
                lotNumber: lotNumber,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$LoadsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({loadoutsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (loadoutsRefs) db.loadouts],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (loadoutsRefs)
                    await $_getPrefetchedData<Load, $LoadsTable, Loadout>(
                      currentTable: table,
                      referencedTable: $$LoadsTableReferences
                          ._loadoutsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LoadsTableReferences(db, table, p0).loadoutsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.loadId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LoadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoadsTable,
      Load,
      $$LoadsTableFilterComposer,
      $$LoadsTableOrderingComposer,
      $$LoadsTableAnnotationComposer,
      $$LoadsTableCreateCompanionBuilder,
      $$LoadsTableUpdateCompanionBuilder,
      (Load, $$LoadsTableReferences),
      Load,
      PrefetchHooks Function({bool loadoutsRefs})
    >;
typedef $$LoadoutsTableCreateCompanionBuilder =
    LoadoutsCompanion Function({
      Value<int> id,
      required String name,
      required int gunId,
      Value<int?> scopeId,
      required int loadId,
      required double sightHeight,
      required double zeroDistance,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$LoadoutsTableUpdateCompanionBuilder =
    LoadoutsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> gunId,
      Value<int?> scopeId,
      Value<int> loadId,
      Value<double> sightHeight,
      Value<double> zeroDistance,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$LoadoutsTableReferences
    extends BaseReferences<_$AppDatabase, $LoadoutsTable, Loadout> {
  $$LoadoutsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GunsTable _gunIdTable(_$AppDatabase db) =>
      db.guns.createAlias($_aliasNameGenerator(db.loadouts.gunId, db.guns.id));

  $$GunsTableProcessedTableManager get gunId {
    final $_column = $_itemColumn<int>('gun_id')!;

    final manager = $$GunsTableTableManager(
      $_db,
      $_db.guns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_gunIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ScopesTable _scopeIdTable(_$AppDatabase db) => db.scopes.createAlias(
    $_aliasNameGenerator(db.loadouts.scopeId, db.scopes.id),
  );

  $$ScopesTableProcessedTableManager? get scopeId {
    final $_column = $_itemColumn<int>('scope_id');
    if ($_column == null) return null;
    final manager = $$ScopesTableTableManager(
      $_db,
      $_db.scopes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scopeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LoadsTable _loadIdTable(_$AppDatabase db) => db.loads.createAlias(
    $_aliasNameGenerator(db.loadouts.loadId, db.loads.id),
  );

  $$LoadsTableProcessedTableManager get loadId {
    final $_column = $_itemColumn<int>('load_id')!;

    final manager = $$LoadsTableTableManager(
      $_db,
      $_db.loads,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DopeEntriesTable, List<DopeEntry>>
  _dopeEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dopeEntries,
    aliasName: $_aliasNameGenerator(db.loadouts.id, db.dopeEntries.loadoutId),
  );

  $$DopeEntriesTableProcessedTableManager get dopeEntriesRefs {
    final manager = $$DopeEntriesTableTableManager(
      $_db,
      $_db.dopeEntries,
    ).filter((f) => f.loadoutId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dopeEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ShotsTable, List<Shot>> _shotsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.shots,
    aliasName: $_aliasNameGenerator(db.loadouts.id, db.shots.loadoutId),
  );

  $$ShotsTableProcessedTableManager get shotsRefs {
    final manager = $$ShotsTableTableManager(
      $_db,
      $_db.shots,
    ).filter((f) => f.loadoutId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_shotsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LoadoutsTableFilterComposer
    extends Composer<_$AppDatabase, $LoadoutsTable> {
  $$LoadoutsTableFilterComposer({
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

  ColumnFilters<double> get sightHeight => $composableBuilder(
    column: $table.sightHeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get zeroDistance => $composableBuilder(
    column: $table.zeroDistance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$GunsTableFilterComposer get gunId {
    final $$GunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.gunId,
      referencedTable: $db.guns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GunsTableFilterComposer(
            $db: $db,
            $table: $db.guns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ScopesTableFilterComposer get scopeId {
    final $$ScopesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scopeId,
      referencedTable: $db.scopes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScopesTableFilterComposer(
            $db: $db,
            $table: $db.scopes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LoadsTableFilterComposer get loadId {
    final $$LoadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadId,
      referencedTable: $db.loads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadsTableFilterComposer(
            $db: $db,
            $table: $db.loads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> dopeEntriesRefs(
    Expression<bool> Function($$DopeEntriesTableFilterComposer f) f,
  ) {
    final $$DopeEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dopeEntries,
      getReferencedColumn: (t) => t.loadoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DopeEntriesTableFilterComposer(
            $db: $db,
            $table: $db.dopeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> shotsRefs(
    Expression<bool> Function($$ShotsTableFilterComposer f) f,
  ) {
    final $$ShotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shots,
      getReferencedColumn: (t) => t.loadoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShotsTableFilterComposer(
            $db: $db,
            $table: $db.shots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoadoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoadoutsTable> {
  $$LoadoutsTableOrderingComposer({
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

  ColumnOrderings<double> get sightHeight => $composableBuilder(
    column: $table.sightHeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get zeroDistance => $composableBuilder(
    column: $table.zeroDistance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$GunsTableOrderingComposer get gunId {
    final $$GunsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.gunId,
      referencedTable: $db.guns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GunsTableOrderingComposer(
            $db: $db,
            $table: $db.guns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ScopesTableOrderingComposer get scopeId {
    final $$ScopesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scopeId,
      referencedTable: $db.scopes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScopesTableOrderingComposer(
            $db: $db,
            $table: $db.scopes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LoadsTableOrderingComposer get loadId {
    final $$LoadsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadId,
      referencedTable: $db.loads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadsTableOrderingComposer(
            $db: $db,
            $table: $db.loads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoadoutsTable> {
  $$LoadoutsTableAnnotationComposer({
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

  GeneratedColumn<double> get sightHeight => $composableBuilder(
    column: $table.sightHeight,
    builder: (column) => column,
  );

  GeneratedColumn<double> get zeroDistance => $composableBuilder(
    column: $table.zeroDistance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$GunsTableAnnotationComposer get gunId {
    final $$GunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.gunId,
      referencedTable: $db.guns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GunsTableAnnotationComposer(
            $db: $db,
            $table: $db.guns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ScopesTableAnnotationComposer get scopeId {
    final $$ScopesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scopeId,
      referencedTable: $db.scopes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScopesTableAnnotationComposer(
            $db: $db,
            $table: $db.scopes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LoadsTableAnnotationComposer get loadId {
    final $$LoadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadId,
      referencedTable: $db.loads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadsTableAnnotationComposer(
            $db: $db,
            $table: $db.loads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> dopeEntriesRefs<T extends Object>(
    Expression<T> Function($$DopeEntriesTableAnnotationComposer a) f,
  ) {
    final $$DopeEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dopeEntries,
      getReferencedColumn: (t) => t.loadoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DopeEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.dopeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> shotsRefs<T extends Object>(
    Expression<T> Function($$ShotsTableAnnotationComposer a) f,
  ) {
    final $$ShotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shots,
      getReferencedColumn: (t) => t.loadoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShotsTableAnnotationComposer(
            $db: $db,
            $table: $db.shots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoadoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoadoutsTable,
          Loadout,
          $$LoadoutsTableFilterComposer,
          $$LoadoutsTableOrderingComposer,
          $$LoadoutsTableAnnotationComposer,
          $$LoadoutsTableCreateCompanionBuilder,
          $$LoadoutsTableUpdateCompanionBuilder,
          (Loadout, $$LoadoutsTableReferences),
          Loadout,
          PrefetchHooks Function({
            bool gunId,
            bool scopeId,
            bool loadId,
            bool dopeEntriesRefs,
            bool shotsRefs,
          })
        > {
  $$LoadoutsTableTableManager(_$AppDatabase db, $LoadoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoadoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoadoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoadoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> gunId = const Value.absent(),
                Value<int?> scopeId = const Value.absent(),
                Value<int> loadId = const Value.absent(),
                Value<double> sightHeight = const Value.absent(),
                Value<double> zeroDistance = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => LoadoutsCompanion(
                id: id,
                name: name,
                gunId: gunId,
                scopeId: scopeId,
                loadId: loadId,
                sightHeight: sightHeight,
                zeroDistance: zeroDistance,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int gunId,
                Value<int?> scopeId = const Value.absent(),
                required int loadId,
                required double sightHeight,
                required double zeroDistance,
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => LoadoutsCompanion.insert(
                id: id,
                name: name,
                gunId: gunId,
                scopeId: scopeId,
                loadId: loadId,
                sightHeight: sightHeight,
                zeroDistance: zeroDistance,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LoadoutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                gunId = false,
                scopeId = false,
                loadId = false,
                dopeEntriesRefs = false,
                shotsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (dopeEntriesRefs) db.dopeEntries,
                    if (shotsRefs) db.shots,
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
                        if (gunId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.gunId,
                                    referencedTable: $$LoadoutsTableReferences
                                        ._gunIdTable(db),
                                    referencedColumn: $$LoadoutsTableReferences
                                        ._gunIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (scopeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.scopeId,
                                    referencedTable: $$LoadoutsTableReferences
                                        ._scopeIdTable(db),
                                    referencedColumn: $$LoadoutsTableReferences
                                        ._scopeIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (loadId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.loadId,
                                    referencedTable: $$LoadoutsTableReferences
                                        ._loadIdTable(db),
                                    referencedColumn: $$LoadoutsTableReferences
                                        ._loadIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (dopeEntriesRefs)
                        await $_getPrefetchedData<
                          Loadout,
                          $LoadoutsTable,
                          DopeEntry
                        >(
                          currentTable: table,
                          referencedTable: $$LoadoutsTableReferences
                              ._dopeEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LoadoutsTableReferences(
                                db,
                                table,
                                p0,
                              ).dopeEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loadoutId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (shotsRefs)
                        await $_getPrefetchedData<
                          Loadout,
                          $LoadoutsTable,
                          Shot
                        >(
                          currentTable: table,
                          referencedTable: $$LoadoutsTableReferences
                              ._shotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LoadoutsTableReferences(
                                db,
                                table,
                                p0,
                              ).shotsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.loadoutId == item.id,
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

typedef $$LoadoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoadoutsTable,
      Loadout,
      $$LoadoutsTableFilterComposer,
      $$LoadoutsTableOrderingComposer,
      $$LoadoutsTableAnnotationComposer,
      $$LoadoutsTableCreateCompanionBuilder,
      $$LoadoutsTableUpdateCompanionBuilder,
      (Loadout, $$LoadoutsTableReferences),
      Loadout,
      PrefetchHooks Function({
        bool gunId,
        bool scopeId,
        bool loadId,
        bool dopeEntriesRefs,
        bool shotsRefs,
      })
    >;
typedef $$DopeEntriesTableCreateCompanionBuilder =
    DopeEntriesCompanion Function({
      Value<int> id,
      required int loadoutId,
      required double distance,
      required double elevationHold,
      required double windageHold,
      Value<double?> windSpeed,
      Value<WindDirectionClock?> windDirection,
      Value<double?> temperature,
      Value<double?> pressure,
      Value<double?> humidity,
      Value<double?> altitude,
      required DopeSource source,
      Value<String?> notes,
      required DateTime recordedAt,
    });
typedef $$DopeEntriesTableUpdateCompanionBuilder =
    DopeEntriesCompanion Function({
      Value<int> id,
      Value<int> loadoutId,
      Value<double> distance,
      Value<double> elevationHold,
      Value<double> windageHold,
      Value<double?> windSpeed,
      Value<WindDirectionClock?> windDirection,
      Value<double?> temperature,
      Value<double?> pressure,
      Value<double?> humidity,
      Value<double?> altitude,
      Value<DopeSource> source,
      Value<String?> notes,
      Value<DateTime> recordedAt,
    });

final class $$DopeEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $DopeEntriesTable, DopeEntry> {
  $$DopeEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LoadoutsTable _loadoutIdTable(_$AppDatabase db) =>
      db.loadouts.createAlias(
        $_aliasNameGenerator(db.dopeEntries.loadoutId, db.loadouts.id),
      );

  $$LoadoutsTableProcessedTableManager get loadoutId {
    final $_column = $_itemColumn<int>('loadout_id')!;

    final manager = $$LoadoutsTableTableManager(
      $_db,
      $_db.loadouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loadoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DopeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DopeEntriesTable> {
  $$DopeEntriesTableFilterComposer({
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

  ColumnFilters<double> get distance => $composableBuilder(
    column: $table.distance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get elevationHold => $composableBuilder(
    column: $table.elevationHold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windageHold => $composableBuilder(
    column: $table.windageHold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windSpeed => $composableBuilder(
    column: $table.windSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    WindDirectionClock?,
    WindDirectionClock,
    String
  >
  get windDirection => $composableBuilder(
    column: $table.windDirection,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pressure => $composableBuilder(
    column: $table.pressure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get humidity => $composableBuilder(
    column: $table.humidity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DopeSource, DopeSource, String> get source =>
      $composableBuilder(
        column: $table.source,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LoadoutsTableFilterComposer get loadoutId {
    final $$LoadoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadoutId,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableFilterComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DopeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DopeEntriesTable> {
  $$DopeEntriesTableOrderingComposer({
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

  ColumnOrderings<double> get distance => $composableBuilder(
    column: $table.distance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get elevationHold => $composableBuilder(
    column: $table.elevationHold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windageHold => $composableBuilder(
    column: $table.windageHold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windSpeed => $composableBuilder(
    column: $table.windSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get windDirection => $composableBuilder(
    column: $table.windDirection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pressure => $composableBuilder(
    column: $table.pressure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get humidity => $composableBuilder(
    column: $table.humidity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LoadoutsTableOrderingComposer get loadoutId {
    final $$LoadoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadoutId,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableOrderingComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DopeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DopeEntriesTable> {
  $$DopeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get distance =>
      $composableBuilder(column: $table.distance, builder: (column) => column);

  GeneratedColumn<double> get elevationHold => $composableBuilder(
    column: $table.elevationHold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get windageHold => $composableBuilder(
    column: $table.windageHold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get windSpeed =>
      $composableBuilder(column: $table.windSpeed, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WindDirectionClock?, String>
  get windDirection => $composableBuilder(
    column: $table.windDirection,
    builder: (column) => column,
  );

  GeneratedColumn<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pressure =>
      $composableBuilder(column: $table.pressure, builder: (column) => column);

  GeneratedColumn<double> get humidity =>
      $composableBuilder(column: $table.humidity, builder: (column) => column);

  GeneratedColumn<double> get altitude =>
      $composableBuilder(column: $table.altitude, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DopeSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  $$LoadoutsTableAnnotationComposer get loadoutId {
    final $$LoadoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadoutId,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DopeEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DopeEntriesTable,
          DopeEntry,
          $$DopeEntriesTableFilterComposer,
          $$DopeEntriesTableOrderingComposer,
          $$DopeEntriesTableAnnotationComposer,
          $$DopeEntriesTableCreateCompanionBuilder,
          $$DopeEntriesTableUpdateCompanionBuilder,
          (DopeEntry, $$DopeEntriesTableReferences),
          DopeEntry,
          PrefetchHooks Function({bool loadoutId})
        > {
  $$DopeEntriesTableTableManager(_$AppDatabase db, $DopeEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DopeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DopeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DopeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> loadoutId = const Value.absent(),
                Value<double> distance = const Value.absent(),
                Value<double> elevationHold = const Value.absent(),
                Value<double> windageHold = const Value.absent(),
                Value<double?> windSpeed = const Value.absent(),
                Value<WindDirectionClock?> windDirection = const Value.absent(),
                Value<double?> temperature = const Value.absent(),
                Value<double?> pressure = const Value.absent(),
                Value<double?> humidity = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                Value<DopeSource> source = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
              }) => DopeEntriesCompanion(
                id: id,
                loadoutId: loadoutId,
                distance: distance,
                elevationHold: elevationHold,
                windageHold: windageHold,
                windSpeed: windSpeed,
                windDirection: windDirection,
                temperature: temperature,
                pressure: pressure,
                humidity: humidity,
                altitude: altitude,
                source: source,
                notes: notes,
                recordedAt: recordedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int loadoutId,
                required double distance,
                required double elevationHold,
                required double windageHold,
                Value<double?> windSpeed = const Value.absent(),
                Value<WindDirectionClock?> windDirection = const Value.absent(),
                Value<double?> temperature = const Value.absent(),
                Value<double?> pressure = const Value.absent(),
                Value<double?> humidity = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                required DopeSource source,
                Value<String?> notes = const Value.absent(),
                required DateTime recordedAt,
              }) => DopeEntriesCompanion.insert(
                id: id,
                loadoutId: loadoutId,
                distance: distance,
                elevationHold: elevationHold,
                windageHold: windageHold,
                windSpeed: windSpeed,
                windDirection: windDirection,
                temperature: temperature,
                pressure: pressure,
                humidity: humidity,
                altitude: altitude,
                source: source,
                notes: notes,
                recordedAt: recordedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DopeEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({loadoutId = false}) {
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
                    if (loadoutId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.loadoutId,
                                referencedTable: $$DopeEntriesTableReferences
                                    ._loadoutIdTable(db),
                                referencedColumn: $$DopeEntriesTableReferences
                                    ._loadoutIdTable(db)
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

typedef $$DopeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DopeEntriesTable,
      DopeEntry,
      $$DopeEntriesTableFilterComposer,
      $$DopeEntriesTableOrderingComposer,
      $$DopeEntriesTableAnnotationComposer,
      $$DopeEntriesTableCreateCompanionBuilder,
      $$DopeEntriesTableUpdateCompanionBuilder,
      (DopeEntry, $$DopeEntriesTableReferences),
      DopeEntry,
      PrefetchHooks Function({bool loadoutId})
    >;
typedef $$RangeSessionsTableCreateCompanionBuilder =
    RangeSessionsCompanion Function({
      Value<int> id,
      required String name,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<String?> location,
      Value<double?> temperature,
      Value<double?> pressure,
      Value<double?> humidity,
      Value<double?> altitude,
      Value<double?> windSpeed,
      Value<WindDirectionClock?> windDirection,
      Value<String?> notes,
    });
typedef $$RangeSessionsTableUpdateCompanionBuilder =
    RangeSessionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String?> location,
      Value<double?> temperature,
      Value<double?> pressure,
      Value<double?> humidity,
      Value<double?> altitude,
      Value<double?> windSpeed,
      Value<WindDirectionClock?> windDirection,
      Value<String?> notes,
    });

final class $$RangeSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $RangeSessionsTable, RangeSession> {
  $$RangeSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ShotsTable, List<Shot>> _shotsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.shots,
    aliasName: $_aliasNameGenerator(db.rangeSessions.id, db.shots.sessionId),
  );

  $$ShotsTableProcessedTableManager get shotsRefs {
    final manager = $$ShotsTableTableManager(
      $_db,
      $_db.shots,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_shotsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RangeSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $RangeSessionsTable> {
  $$RangeSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pressure => $composableBuilder(
    column: $table.pressure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get humidity => $composableBuilder(
    column: $table.humidity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windSpeed => $composableBuilder(
    column: $table.windSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    WindDirectionClock?,
    WindDirectionClock,
    String
  >
  get windDirection => $composableBuilder(
    column: $table.windDirection,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> shotsRefs(
    Expression<bool> Function($$ShotsTableFilterComposer f) f,
  ) {
    final $$ShotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shots,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShotsTableFilterComposer(
            $db: $db,
            $table: $db.shots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RangeSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RangeSessionsTable> {
  $$RangeSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pressure => $composableBuilder(
    column: $table.pressure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get humidity => $composableBuilder(
    column: $table.humidity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windSpeed => $composableBuilder(
    column: $table.windSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get windDirection => $composableBuilder(
    column: $table.windDirection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RangeSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RangeSessionsTable> {
  $$RangeSessionsTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<double> get temperature => $composableBuilder(
    column: $table.temperature,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pressure =>
      $composableBuilder(column: $table.pressure, builder: (column) => column);

  GeneratedColumn<double> get humidity =>
      $composableBuilder(column: $table.humidity, builder: (column) => column);

  GeneratedColumn<double> get altitude =>
      $composableBuilder(column: $table.altitude, builder: (column) => column);

  GeneratedColumn<double> get windSpeed =>
      $composableBuilder(column: $table.windSpeed, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WindDirectionClock?, String>
  get windDirection => $composableBuilder(
    column: $table.windDirection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> shotsRefs<T extends Object>(
    Expression<T> Function($$ShotsTableAnnotationComposer a) f,
  ) {
    final $$ShotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shots,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShotsTableAnnotationComposer(
            $db: $db,
            $table: $db.shots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RangeSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RangeSessionsTable,
          RangeSession,
          $$RangeSessionsTableFilterComposer,
          $$RangeSessionsTableOrderingComposer,
          $$RangeSessionsTableAnnotationComposer,
          $$RangeSessionsTableCreateCompanionBuilder,
          $$RangeSessionsTableUpdateCompanionBuilder,
          (RangeSession, $$RangeSessionsTableReferences),
          RangeSession,
          PrefetchHooks Function({bool shotsRefs})
        > {
  $$RangeSessionsTableTableManager(_$AppDatabase db, $RangeSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RangeSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RangeSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RangeSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<double?> temperature = const Value.absent(),
                Value<double?> pressure = const Value.absent(),
                Value<double?> humidity = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                Value<double?> windSpeed = const Value.absent(),
                Value<WindDirectionClock?> windDirection = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => RangeSessionsCompanion(
                id: id,
                name: name,
                startedAt: startedAt,
                endedAt: endedAt,
                location: location,
                temperature: temperature,
                pressure: pressure,
                humidity: humidity,
                altitude: altitude,
                windSpeed: windSpeed,
                windDirection: windDirection,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<double?> temperature = const Value.absent(),
                Value<double?> pressure = const Value.absent(),
                Value<double?> humidity = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                Value<double?> windSpeed = const Value.absent(),
                Value<WindDirectionClock?> windDirection = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => RangeSessionsCompanion.insert(
                id: id,
                name: name,
                startedAt: startedAt,
                endedAt: endedAt,
                location: location,
                temperature: temperature,
                pressure: pressure,
                humidity: humidity,
                altitude: altitude,
                windSpeed: windSpeed,
                windDirection: windDirection,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RangeSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shotsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (shotsRefs) db.shots],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (shotsRefs)
                    await $_getPrefetchedData<
                      RangeSession,
                      $RangeSessionsTable,
                      Shot
                    >(
                      currentTable: table,
                      referencedTable: $$RangeSessionsTableReferences
                          ._shotsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RangeSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).shotsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sessionId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RangeSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RangeSessionsTable,
      RangeSession,
      $$RangeSessionsTableFilterComposer,
      $$RangeSessionsTableOrderingComposer,
      $$RangeSessionsTableAnnotationComposer,
      $$RangeSessionsTableCreateCompanionBuilder,
      $$RangeSessionsTableUpdateCompanionBuilder,
      (RangeSession, $$RangeSessionsTableReferences),
      RangeSession,
      PrefetchHooks Function({bool shotsRefs})
    >;
typedef $$ShotsTableCreateCompanionBuilder =
    ShotsCompanion Function({
      Value<int> id,
      required int sessionId,
      required int loadoutId,
      required double distance,
      Value<double?> elevationHold,
      Value<double?> windageHold,
      Value<double?> impactOffsetVertical,
      Value<double?> impactOffsetHorizontal,
      Value<bool> hit,
      Value<String?> notes,
      required DateTime firedAt,
    });
typedef $$ShotsTableUpdateCompanionBuilder =
    ShotsCompanion Function({
      Value<int> id,
      Value<int> sessionId,
      Value<int> loadoutId,
      Value<double> distance,
      Value<double?> elevationHold,
      Value<double?> windageHold,
      Value<double?> impactOffsetVertical,
      Value<double?> impactOffsetHorizontal,
      Value<bool> hit,
      Value<String?> notes,
      Value<DateTime> firedAt,
    });

final class $$ShotsTableReferences
    extends BaseReferences<_$AppDatabase, $ShotsTable, Shot> {
  $$ShotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RangeSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.rangeSessions.createAlias(
        $_aliasNameGenerator(db.shots.sessionId, db.rangeSessions.id),
      );

  $$RangeSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$RangeSessionsTableTableManager(
      $_db,
      $_db.rangeSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LoadoutsTable _loadoutIdTable(_$AppDatabase db) => db.loadouts
      .createAlias($_aliasNameGenerator(db.shots.loadoutId, db.loadouts.id));

  $$LoadoutsTableProcessedTableManager get loadoutId {
    final $_column = $_itemColumn<int>('loadout_id')!;

    final manager = $$LoadoutsTableTableManager(
      $_db,
      $_db.loadouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loadoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShotsTableFilterComposer extends Composer<_$AppDatabase, $ShotsTable> {
  $$ShotsTableFilterComposer({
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

  ColumnFilters<double> get distance => $composableBuilder(
    column: $table.distance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get elevationHold => $composableBuilder(
    column: $table.elevationHold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windageHold => $composableBuilder(
    column: $table.windageHold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get impactOffsetVertical => $composableBuilder(
    column: $table.impactOffsetVertical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get impactOffsetHorizontal => $composableBuilder(
    column: $table.impactOffsetHorizontal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hit => $composableBuilder(
    column: $table.hit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firedAt => $composableBuilder(
    column: $table.firedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RangeSessionsTableFilterComposer get sessionId {
    final $$RangeSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.rangeSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RangeSessionsTableFilterComposer(
            $db: $db,
            $table: $db.rangeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LoadoutsTableFilterComposer get loadoutId {
    final $$LoadoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadoutId,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableFilterComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShotsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShotsTable> {
  $$ShotsTableOrderingComposer({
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

  ColumnOrderings<double> get distance => $composableBuilder(
    column: $table.distance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get elevationHold => $composableBuilder(
    column: $table.elevationHold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windageHold => $composableBuilder(
    column: $table.windageHold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get impactOffsetVertical => $composableBuilder(
    column: $table.impactOffsetVertical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get impactOffsetHorizontal => $composableBuilder(
    column: $table.impactOffsetHorizontal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hit => $composableBuilder(
    column: $table.hit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firedAt => $composableBuilder(
    column: $table.firedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RangeSessionsTableOrderingComposer get sessionId {
    final $$RangeSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.rangeSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RangeSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.rangeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LoadoutsTableOrderingComposer get loadoutId {
    final $$LoadoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadoutId,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableOrderingComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShotsTable> {
  $$ShotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get distance =>
      $composableBuilder(column: $table.distance, builder: (column) => column);

  GeneratedColumn<double> get elevationHold => $composableBuilder(
    column: $table.elevationHold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get windageHold => $composableBuilder(
    column: $table.windageHold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get impactOffsetVertical => $composableBuilder(
    column: $table.impactOffsetVertical,
    builder: (column) => column,
  );

  GeneratedColumn<double> get impactOffsetHorizontal => $composableBuilder(
    column: $table.impactOffsetHorizontal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hit =>
      $composableBuilder(column: $table.hit, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get firedAt =>
      $composableBuilder(column: $table.firedAt, builder: (column) => column);

  $$RangeSessionsTableAnnotationComposer get sessionId {
    final $$RangeSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.rangeSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RangeSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.rangeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LoadoutsTableAnnotationComposer get loadoutId {
    final $$LoadoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadoutId,
      referencedTable: $db.loadouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.loadouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShotsTable,
          Shot,
          $$ShotsTableFilterComposer,
          $$ShotsTableOrderingComposer,
          $$ShotsTableAnnotationComposer,
          $$ShotsTableCreateCompanionBuilder,
          $$ShotsTableUpdateCompanionBuilder,
          (Shot, $$ShotsTableReferences),
          Shot,
          PrefetchHooks Function({bool sessionId, bool loadoutId})
        > {
  $$ShotsTableTableManager(_$AppDatabase db, $ShotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<int> loadoutId = const Value.absent(),
                Value<double> distance = const Value.absent(),
                Value<double?> elevationHold = const Value.absent(),
                Value<double?> windageHold = const Value.absent(),
                Value<double?> impactOffsetVertical = const Value.absent(),
                Value<double?> impactOffsetHorizontal = const Value.absent(),
                Value<bool> hit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> firedAt = const Value.absent(),
              }) => ShotsCompanion(
                id: id,
                sessionId: sessionId,
                loadoutId: loadoutId,
                distance: distance,
                elevationHold: elevationHold,
                windageHold: windageHold,
                impactOffsetVertical: impactOffsetVertical,
                impactOffsetHorizontal: impactOffsetHorizontal,
                hit: hit,
                notes: notes,
                firedAt: firedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sessionId,
                required int loadoutId,
                required double distance,
                Value<double?> elevationHold = const Value.absent(),
                Value<double?> windageHold = const Value.absent(),
                Value<double?> impactOffsetVertical = const Value.absent(),
                Value<double?> impactOffsetHorizontal = const Value.absent(),
                Value<bool> hit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime firedAt,
              }) => ShotsCompanion.insert(
                id: id,
                sessionId: sessionId,
                loadoutId: loadoutId,
                distance: distance,
                elevationHold: elevationHold,
                windageHold: windageHold,
                impactOffsetVertical: impactOffsetVertical,
                impactOffsetHorizontal: impactOffsetHorizontal,
                hit: hit,
                notes: notes,
                firedAt: firedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ShotsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, loadoutId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$ShotsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$ShotsTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (loadoutId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.loadoutId,
                                referencedTable: $$ShotsTableReferences
                                    ._loadoutIdTable(db),
                                referencedColumn: $$ShotsTableReferences
                                    ._loadoutIdTable(db)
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

typedef $$ShotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShotsTable,
      Shot,
      $$ShotsTableFilterComposer,
      $$ShotsTableOrderingComposer,
      $$ShotsTableAnnotationComposer,
      $$ShotsTableCreateCompanionBuilder,
      $$ShotsTableUpdateCompanionBuilder,
      (Shot, $$ShotsTableReferences),
      Shot,
      PrefetchHooks Function({bool sessionId, bool loadoutId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GunsTableTableManager get guns => $$GunsTableTableManager(_db, _db.guns);
  $$ScopesTableTableManager get scopes =>
      $$ScopesTableTableManager(_db, _db.scopes);
  $$LoadsTableTableManager get loads =>
      $$LoadsTableTableManager(_db, _db.loads);
  $$LoadoutsTableTableManager get loadouts =>
      $$LoadoutsTableTableManager(_db, _db.loadouts);
  $$DopeEntriesTableTableManager get dopeEntries =>
      $$DopeEntriesTableTableManager(_db, _db.dopeEntries);
  $$RangeSessionsTableTableManager get rangeSessions =>
      $$RangeSessionsTableTableManager(_db, _db.rangeSessions);
  $$ShotsTableTableManager get shots =>
      $$ShotsTableTableManager(_db, _db.shots);
}
