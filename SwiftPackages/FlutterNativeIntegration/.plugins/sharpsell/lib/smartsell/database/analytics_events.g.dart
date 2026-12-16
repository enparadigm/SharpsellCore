// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_events.dart';

// ignore_for_file: type=lint
class $EventsTable extends Events with TableInfo<$EventsTable, Event> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isUploadedMeta =
      const VerificationMeta('isUploaded');
  @override
  late final GeneratedColumn<bool> isUploaded = GeneratedColumn<bool>(
      'is_uploaded', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_uploaded" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [id, content, isUploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(Insertable<Event> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('is_uploaded')) {
      context.handle(
          _isUploadedMeta,
          isUploaded.isAcceptableOrUnknown(
              data['is_uploaded']!, _isUploadedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Event map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Event(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      isUploaded: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_uploaded'])!,
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class Event extends DataClass implements Insertable<Event> {
  final int id;
  final String content;
  final bool isUploaded;
  const Event(
      {required this.id, required this.content, required this.isUploaded});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content'] = Variable<String>(content);
    map['is_uploaded'] = Variable<bool>(isUploaded);
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      id: Value(id),
      content: Value(content),
      isUploaded: Value(isUploaded),
    );
  }

  factory Event.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Event(
      id: serializer.fromJson<int>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      isUploaded: serializer.fromJson<bool>(json['isUploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'content': serializer.toJson<String>(content),
      'isUploaded': serializer.toJson<bool>(isUploaded),
    };
  }

  Event copyWith({int? id, String? content, bool? isUploaded}) => Event(
        id: id ?? this.id,
        content: content ?? this.content,
        isUploaded: isUploaded ?? this.isUploaded,
      );
  @override
  String toString() {
    return (StringBuffer('Event(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('isUploaded: $isUploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, isUploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Event &&
          other.id == this.id &&
          other.content == this.content &&
          other.isUploaded == this.isUploaded);
}

class EventsCompanion extends UpdateCompanion<Event> {
  final Value<int> id;
  final Value<String> content;
  final Value<bool> isUploaded;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.isUploaded = const Value.absent(),
  });
  EventsCompanion.insert({
    this.id = const Value.absent(),
    required String content,
    this.isUploaded = const Value.absent(),
  }) : content = Value(content);
  static Insertable<Event> custom({
    Expression<int>? id,
    Expression<String>? content,
    Expression<bool>? isUploaded,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (isUploaded != null) 'is_uploaded': isUploaded,
    });
  }

  EventsCompanion copyWith(
      {Value<int>? id, Value<String>? content, Value<bool>? isUploaded}) {
    return EventsCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      isUploaded: isUploaded ?? this.isUploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (isUploaded.present) {
      map['is_uploaded'] = Variable<bool>(isUploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('isUploaded: $isUploaded')
          ..write(')'))
        .toString();
  }
}

class $LmsTrackEventsTable extends LmsTrackEvents
    with TableInfo<$LmsTrackEventsTable, LmsTrackEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LmsTrackEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isUploadedMeta =
      const VerificationMeta('isUploaded');
  @override
  late final GeneratedColumn<bool> isUploaded = GeneratedColumn<bool>(
      'is_uploaded', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_uploaded" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [id, content, isUploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lms_track_events';
  @override
  VerificationContext validateIntegrity(Insertable<LmsTrackEvent> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('is_uploaded')) {
      context.handle(
          _isUploadedMeta,
          isUploaded.isAcceptableOrUnknown(
              data['is_uploaded']!, _isUploadedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LmsTrackEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LmsTrackEvent(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      isUploaded: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_uploaded'])!,
    );
  }

  @override
  $LmsTrackEventsTable createAlias(String alias) {
    return $LmsTrackEventsTable(attachedDatabase, alias);
  }
}

class LmsTrackEvent extends DataClass implements Insertable<LmsTrackEvent> {
  final int id;
  final String content;
  final bool isUploaded;
  const LmsTrackEvent(
      {required this.id, required this.content, required this.isUploaded});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content'] = Variable<String>(content);
    map['is_uploaded'] = Variable<bool>(isUploaded);
    return map;
  }

  LmsTrackEventsCompanion toCompanion(bool nullToAbsent) {
    return LmsTrackEventsCompanion(
      id: Value(id),
      content: Value(content),
      isUploaded: Value(isUploaded),
    );
  }

  factory LmsTrackEvent.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LmsTrackEvent(
      id: serializer.fromJson<int>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      isUploaded: serializer.fromJson<bool>(json['isUploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'content': serializer.toJson<String>(content),
      'isUploaded': serializer.toJson<bool>(isUploaded),
    };
  }

  LmsTrackEvent copyWith(
          {int? id, String? content, bool? isUploaded}) =>
      LmsTrackEvent(
        id: id ?? this.id,
        content: content ?? this.content,
        isUploaded: isUploaded ?? this.isUploaded,
      );
  @override
  String toString() {
    return (StringBuffer('LmsTrackEvent(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('isUploaded: $isUploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, isUploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LmsTrackEvent &&
          other.id == this.id &&
          other.content == this.content &&
          other.isUploaded == this.isUploaded);
}

class LmsTrackEventsCompanion extends UpdateCompanion<LmsTrackEvent> {
  final Value<int> id;
  final Value<String> content;
  final Value<bool> isUploaded;
  const LmsTrackEventsCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.isUploaded = const Value.absent(),
  });
  LmsTrackEventsCompanion.insert({
    this.id = const Value.absent(),
    required String content,
    this.isUploaded = const Value.absent(),
  }) : content = Value(content);
  static Insertable<LmsTrackEvent> custom({
    Expression<int>? id,
    Expression<String>? content,
    Expression<bool>? isUploaded,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (isUploaded != null) 'is_uploaded': isUploaded,
    });
  }

  LmsTrackEventsCompanion copyWith(
      {Value<int>? id, Value<String>? content, Value<bool>? isUploaded}) {
    return LmsTrackEventsCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      isUploaded: isUploaded ?? this.isUploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (isUploaded.present) {
      map['is_uploaded'] = Variable<bool>(isUploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LmsTrackEventsCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('isUploaded: $isUploaded')
          ..write(')'))
        .toString();
  }
}

abstract class _$AnalyticsDb extends GeneratedDatabase {
  _$AnalyticsDb(QueryExecutor e) : super(e);
  late final $EventsTable events = $EventsTable(this);
  late final $LmsTrackEventsTable lmsTrackEvents =
      $LmsTrackEventsTable(this);
  late final AnalyticsDao analyticsDao = AnalyticsDao(this as AnalyticsDb);
  late final LmsTrackDao lmsTrackDao = LmsTrackDao(this as AnalyticsDb);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [events, lmsTrackEvents];
}
