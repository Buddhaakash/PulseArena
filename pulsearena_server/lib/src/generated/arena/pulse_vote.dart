/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class PulseVote
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PulseVote._({
    this.id,
    required this.roomId,
    required this.playerId,
    required this.emoji,
  });

  factory PulseVote({
    int? id,
    required int roomId,
    required int playerId,
    required String emoji,
  }) = _PulseVoteImpl;

  factory PulseVote.fromJson(Map<String, dynamic> jsonSerialization) {
    return PulseVote(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      playerId: jsonSerialization['playerId'] as int,
      emoji: jsonSerialization['emoji'] as String,
    );
  }

  static final t = PulseVoteTable();

  static const db = PulseVoteRepository._();

  @override
  int? id;

  int roomId;

  int playerId;

  String emoji;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PulseVote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PulseVote copyWith({
    int? id,
    int? roomId,
    int? playerId,
    String? emoji,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PulseVote',
      if (id != null) 'id': id,
      'roomId': roomId,
      'playerId': playerId,
      'emoji': emoji,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static PulseVoteInclude include() {
    return PulseVoteInclude._();
  }

  static PulseVoteIncludeList includeList({
    _is.WhereExpressionBuilder<PulseVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    PulseVoteInclude? include,
  }) {
    return PulseVoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PulseVoteImpl extends PulseVote {
  _PulseVoteImpl({
    int? id,
    required int roomId,
    required int playerId,
    required String emoji,
  }) : super._(
         id: id,
         roomId: roomId,
         playerId: playerId,
         emoji: emoji,
       );

  /// Returns a shallow copy of this [PulseVote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PulseVote copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? playerId,
    String? emoji,
  }) {
    return PulseVote(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      playerId: playerId ?? this.playerId,
      emoji: emoji ?? this.emoji,
    );
  }
}

class PulseVoteUpdateTable extends _is.UpdateTable<PulseVoteTable> {
  PulseVoteUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> playerId(int value) => _is.ColumnValue(
    table.playerId,
    value,
  );

  _is.ColumnValue<String, String> emoji(String value) => _is.ColumnValue(
    table.emoji,
    value,
  );
}

class PulseVoteTable extends _is.Table<int?> {
  PulseVoteTable({super.tableRelation}) : super(tableName: 'pulse_vote') {
    updateTable = PulseVoteUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    playerId = _is.ColumnInt(
      'playerId',
      this,
    );
    emoji = _is.ColumnString(
      'emoji',
      this,
    );
  }

  late final PulseVoteUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt playerId;

  late final _is.ColumnString emoji;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    playerId,
    emoji,
  ];
}

class PulseVoteInclude extends _is.IncludeObject {
  PulseVoteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PulseVote.t;
}

class PulseVoteIncludeList extends _is.IncludeList {
  PulseVoteIncludeList._({
    _is.WhereExpressionBuilder<PulseVoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PulseVote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PulseVote.t;
}

class PulseVoteRepository {
  const PulseVoteRepository._();

  /// Returns a list of [PulseVote]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<PulseVote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PulseVote>(
      where: where?.call(PulseVote.t),
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PulseVote]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `PulseVote.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<PulseVote>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PulseVote>(
      where: where?.call(PulseVote.t),
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PulseVote] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<PulseVote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseVoteTable>? where,
    int? offset,
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PulseVote>(
      where: where?.call(PulseVote.t),
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PulseVote] by its [id] or null if no such row exists.
  Future<PulseVote?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PulseVote>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PulseVote]s in the list and returns the inserted rows.
  ///
  /// The returned [PulseVote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseVote>> insert(
    _is.DatabaseSession session,
    List<PulseVote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PulseVote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PulseVote] and returns the inserted row.
  ///
  /// The returned [PulseVote] will have its `id` field set.
  Future<PulseVote> insertRow(
    _is.DatabaseSession session,
    PulseVote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PulseVote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PulseVote]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [PulseVote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseVote>> upsert(
    _is.DatabaseSession session,
    List<PulseVote> rows, {
    required _is.ColumnSelections<PulseVoteTable> conflictColumns,
    _is.ColumnSelections<PulseVoteTable>? updateColumns,
    _is.WhereExpressionBuilder<PulseVoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PulseVote>(
      rows,
      conflictColumns: conflictColumns(PulseVote.t),
      updateColumns: updateColumns?.call(PulseVote.t),
      updateWhere: updateWhere?.call(PulseVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PulseVote] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [PulseVote] will have its `id` field set.
  Future<PulseVote?> upsertRow(
    _is.DatabaseSession session,
    PulseVote row, {
    required _is.ColumnSelections<PulseVoteTable> conflictColumns,
    _is.ColumnSelections<PulseVoteTable>? updateColumns,
    _is.WhereExpressionBuilder<PulseVoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PulseVote>(
      row,
      conflictColumns: conflictColumns(PulseVote.t),
      updateColumns: updateColumns?.call(PulseVote.t),
      updateWhere: updateWhere?.call(PulseVote.t),
      transaction: transaction,
    );
  }

  /// Updates all [PulseVote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseVote>> update(
    _is.DatabaseSession session,
    List<PulseVote> rows, {
    _is.ColumnSelections<PulseVoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PulseVote>(
      rows,
      columns: columns?.call(PulseVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PulseVote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PulseVote> updateRow(
    _is.DatabaseSession session,
    PulseVote row, {
    _is.ColumnSelections<PulseVoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PulseVote>(
      row,
      columns: columns?.call(PulseVote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PulseVote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PulseVote?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PulseVoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PulseVote>(
      id,
      columnValues: columnValues(PulseVote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PulseVote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseVote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PulseVoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PulseVoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PulseVote>(
      columnValues: columnValues(PulseVote.t.updateTable),
      where: where(PulseVote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PulseVote]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseVote>> delete(
    _is.DatabaseSession session,
    List<PulseVote> rows, {
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PulseVote>(
      rows,
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PulseVote].
  Future<PulseVote> deleteRow(
    _is.DatabaseSession session,
    PulseVote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PulseVote>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseVote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PulseVoteTable> where,
    _is.OrderByBuilder<PulseVoteTable>? orderBy,
    _is.OrderByListBuilder<PulseVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PulseVote>(
      where: where(PulseVote.t),
      orderBy: orderBy?.call(PulseVote.t),
      orderByList: orderByList?.call(PulseVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseVoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PulseVote>(
      where: where?.call(PulseVote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PulseVote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PulseVoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PulseVote>(
      where: where(PulseVote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
