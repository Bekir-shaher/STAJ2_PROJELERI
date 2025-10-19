// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_db.dart';

// ignore_for_file: type=lint
class $EmployeeEntitiyTable extends EmployeeEntitiy
    with TableInfo<$EmployeeEntitiyTable, EmployeeEntitiyData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeeEntitiyTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firsttNameMeta = const VerificationMeta(
    'firsttName',
  );
  @override
  late final GeneratedColumn<String> firsttName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<String> birthDate = GeneratedColumn<String>(
    'lbirth_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userName,
    firsttName,
    lastName,
    birthDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employee_entitiy';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmployeeEntitiyData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firsttNameMeta,
        firsttName.isAcceptableOrUnknown(data['first_name']!, _firsttNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firsttNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('lbirth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['lbirth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmployeeEntitiyData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmployeeEntitiyData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      firsttName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lbirth_date'],
      )!,
    );
  }

  @override
  $EmployeeEntitiyTable createAlias(String alias) {
    return $EmployeeEntitiyTable(attachedDatabase, alias);
  }
}

class EmployeeEntitiyData extends DataClass
    implements Insertable<EmployeeEntitiyData> {
  final int id;
  final String userName;
  final String firsttName;
  final String lastName;
  final String birthDate;
  const EmployeeEntitiyData({
    required this.id,
    required this.userName,
    required this.firsttName,
    required this.lastName,
    required this.birthDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_name'] = Variable<String>(userName);
    map['first_name'] = Variable<String>(firsttName);
    map['last_name'] = Variable<String>(lastName);
    map['lbirth_date'] = Variable<String>(birthDate);
    return map;
  }

  EmployeeEntitiyCompanion toCompanion(bool nullToAbsent) {
    return EmployeeEntitiyCompanion(
      id: Value(id),
      userName: Value(userName),
      firsttName: Value(firsttName),
      lastName: Value(lastName),
      birthDate: Value(birthDate),
    );
  }

  factory EmployeeEntitiyData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmployeeEntitiyData(
      id: serializer.fromJson<int>(json['id']),
      userName: serializer.fromJson<String>(json['userName']),
      firsttName: serializer.fromJson<String>(json['firsttName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      birthDate: serializer.fromJson<String>(json['birthDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userName': serializer.toJson<String>(userName),
      'firsttName': serializer.toJson<String>(firsttName),
      'lastName': serializer.toJson<String>(lastName),
      'birthDate': serializer.toJson<String>(birthDate),
    };
  }

  EmployeeEntitiyData copyWith({
    int? id,
    String? userName,
    String? firsttName,
    String? lastName,
    String? birthDate,
  }) => EmployeeEntitiyData(
    id: id ?? this.id,
    userName: userName ?? this.userName,
    firsttName: firsttName ?? this.firsttName,
    lastName: lastName ?? this.lastName,
    birthDate: birthDate ?? this.birthDate,
  );
  EmployeeEntitiyData copyWithCompanion(EmployeeEntitiyCompanion data) {
    return EmployeeEntitiyData(
      id: data.id.present ? data.id.value : this.id,
      userName: data.userName.present ? data.userName.value : this.userName,
      firsttName: data.firsttName.present
          ? data.firsttName.value
          : this.firsttName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeEntitiyData(')
          ..write('id: $id, ')
          ..write('userName: $userName, ')
          ..write('firsttName: $firsttName, ')
          ..write('lastName: $lastName, ')
          ..write('birthDate: $birthDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userName, firsttName, lastName, birthDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmployeeEntitiyData &&
          other.id == this.id &&
          other.userName == this.userName &&
          other.firsttName == this.firsttName &&
          other.lastName == this.lastName &&
          other.birthDate == this.birthDate);
}

class EmployeeEntitiyCompanion extends UpdateCompanion<EmployeeEntitiyData> {
  final Value<int> id;
  final Value<String> userName;
  final Value<String> firsttName;
  final Value<String> lastName;
  final Value<String> birthDate;
  const EmployeeEntitiyCompanion({
    this.id = const Value.absent(),
    this.userName = const Value.absent(),
    this.firsttName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.birthDate = const Value.absent(),
  });
  EmployeeEntitiyCompanion.insert({
    this.id = const Value.absent(),
    required String userName,
    required String firsttName,
    required String lastName,
    required String birthDate,
  }) : userName = Value(userName),
       firsttName = Value(firsttName),
       lastName = Value(lastName),
       birthDate = Value(birthDate);
  static Insertable<EmployeeEntitiyData> custom({
    Expression<int>? id,
    Expression<String>? userName,
    Expression<String>? firsttName,
    Expression<String>? lastName,
    Expression<String>? birthDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userName != null) 'user_name': userName,
      if (firsttName != null) 'first_name': firsttName,
      if (lastName != null) 'last_name': lastName,
      if (birthDate != null) 'lbirth_date': birthDate,
    });
  }

  EmployeeEntitiyCompanion copyWith({
    Value<int>? id,
    Value<String>? userName,
    Value<String>? firsttName,
    Value<String>? lastName,
    Value<String>? birthDate,
  }) {
    return EmployeeEntitiyCompanion(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      firsttName: firsttName ?? this.firsttName,
      lastName: lastName ?? this.lastName,
      birthDate: birthDate ?? this.birthDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (firsttName.present) {
      map['first_name'] = Variable<String>(firsttName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (birthDate.present) {
      map['lbirth_date'] = Variable<String>(birthDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeEntitiyCompanion(')
          ..write('id: $id, ')
          ..write('userName: $userName, ')
          ..write('firsttName: $firsttName, ')
          ..write('lastName: $lastName, ')
          ..write('birthDate: $birthDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $EmployeeEntitiyTable employeeEntitiy = $EmployeeEntitiyTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [employeeEntitiy];
}

typedef $$EmployeeEntitiyTableCreateCompanionBuilder =
    EmployeeEntitiyCompanion Function({
      Value<int> id,
      required String userName,
      required String firsttName,
      required String lastName,
      required String birthDate,
    });
typedef $$EmployeeEntitiyTableUpdateCompanionBuilder =
    EmployeeEntitiyCompanion Function({
      Value<int> id,
      Value<String> userName,
      Value<String> firsttName,
      Value<String> lastName,
      Value<String> birthDate,
    });

class $$EmployeeEntitiyTableFilterComposer
    extends Composer<_$AppDb, $EmployeeEntitiyTable> {
  $$EmployeeEntitiyTableFilterComposer({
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

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firsttName => $composableBuilder(
    column: $table.firsttName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmployeeEntitiyTableOrderingComposer
    extends Composer<_$AppDb, $EmployeeEntitiyTable> {
  $$EmployeeEntitiyTableOrderingComposer({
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

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firsttName => $composableBuilder(
    column: $table.firsttName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmployeeEntitiyTableAnnotationComposer
    extends Composer<_$AppDb, $EmployeeEntitiyTable> {
  $$EmployeeEntitiyTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get firsttName => $composableBuilder(
    column: $table.firsttName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);
}

class $$EmployeeEntitiyTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $EmployeeEntitiyTable,
          EmployeeEntitiyData,
          $$EmployeeEntitiyTableFilterComposer,
          $$EmployeeEntitiyTableOrderingComposer,
          $$EmployeeEntitiyTableAnnotationComposer,
          $$EmployeeEntitiyTableCreateCompanionBuilder,
          $$EmployeeEntitiyTableUpdateCompanionBuilder,
          (
            EmployeeEntitiyData,
            BaseReferences<_$AppDb, $EmployeeEntitiyTable, EmployeeEntitiyData>,
          ),
          EmployeeEntitiyData,
          PrefetchHooks Function()
        > {
  $$EmployeeEntitiyTableTableManager(_$AppDb db, $EmployeeEntitiyTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeeEntitiyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeeEntitiyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeeEntitiyTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<String> firsttName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> birthDate = const Value.absent(),
              }) => EmployeeEntitiyCompanion(
                id: id,
                userName: userName,
                firsttName: firsttName,
                lastName: lastName,
                birthDate: birthDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String userName,
                required String firsttName,
                required String lastName,
                required String birthDate,
              }) => EmployeeEntitiyCompanion.insert(
                id: id,
                userName: userName,
                firsttName: firsttName,
                lastName: lastName,
                birthDate: birthDate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmployeeEntitiyTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $EmployeeEntitiyTable,
      EmployeeEntitiyData,
      $$EmployeeEntitiyTableFilterComposer,
      $$EmployeeEntitiyTableOrderingComposer,
      $$EmployeeEntitiyTableAnnotationComposer,
      $$EmployeeEntitiyTableCreateCompanionBuilder,
      $$EmployeeEntitiyTableUpdateCompanionBuilder,
      (
        EmployeeEntitiyData,
        BaseReferences<_$AppDb, $EmployeeEntitiyTable, EmployeeEntitiyData>,
      ),
      EmployeeEntitiyData,
      PrefetchHooks Function()
    >;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$EmployeeEntitiyTableTableManager get employeeEntitiy =>
      $$EmployeeEntitiyTableTableManager(_db, _db.employeeEntitiy);
}
