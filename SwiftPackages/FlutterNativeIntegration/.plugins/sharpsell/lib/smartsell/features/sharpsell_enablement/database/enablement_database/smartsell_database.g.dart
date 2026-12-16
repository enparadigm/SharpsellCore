// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'smartsell_database.dart';

// **************************************************************************
// DriftDatabaseGenerator
// **************************************************************************

// ignore_for_file: type=lint
class NotificationHistoryCompanion extends UpdateCompanion<Notification> {
  final Value<NotificationData> notificationData;
  final Value<int> createdAt;
  const NotificationHistoryCompanion({
    this.notificationData = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  NotificationHistoryCompanion.insert({
    required NotificationData notificationData,
    required int createdAt,
  })  : notificationData = Value(notificationData),
        createdAt = Value(createdAt);
  static Insertable<Notification> custom({
    Expression<String>? notificationData,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (notificationData != null) 'notification_data': notificationData,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  NotificationHistoryCompanion copyWith({Value<NotificationData>? notificationData, Value<int>? createdAt}) {
    return NotificationHistoryCompanion(
      notificationData: notificationData ?? this.notificationData,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (notificationData.present) {
      final converter = NotificationHistory.$converter0;
      map['notification_data'] = Variable<String>(converter.toSql(notificationData.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationHistoryCompanion(')
          ..write('notificationData: $notificationData, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class NotificationHistory extends Table with TableInfo<NotificationHistory, Notification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  NotificationHistory(this.attachedDatabase, [this._alias]);
  final VerificationMeta _notificationDataMeta = const VerificationMeta('notificationData');
  late final GeneratedColumnWithTypeConverter<NotificationData, String> notificationData = GeneratedColumn<String>('notification_data', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL').withConverter<NotificationData>(NotificationHistory.$converter0);
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>('created_at', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [notificationData, createdAt];
  @override
  String get aliasedName => _alias ?? 'notification_history';
  @override
  String get actualTableName => 'notification_history';
  @override
  VerificationContext validateIntegrity(Insertable<Notification> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    context.handle(_notificationDataMeta, const VerificationResult.success());
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => <GeneratedColumn>{};
  @override
  Notification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Notification(
      notificationData: NotificationHistory.$converter0.fromSql(attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}notification_data'])!),
      createdAt: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  NotificationHistory createAlias(String alias) {
    return NotificationHistory(attachedDatabase, alias);
  }

  static TypeConverter<NotificationData, String> $converter0 = const NotificationDataConverter();
  @override
  bool get dontWriteConstraints => true;
}

class LookupPresentationCategoryCompanion extends UpdateCompanion<PresentationCategory> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> sequence;
  const LookupPresentationCategoryCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sequence = const Value.absent(),
  });
  LookupPresentationCategoryCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int sequence,
  })  : name = Value(name),
        sequence = Value(sequence);
  static Insertable<PresentationCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? sequence,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sequence != null) 'sequence': sequence,
    });
  }

  LookupPresentationCategoryCompanion copyWith({Value<int>? id, Value<String>? name, Value<int>? sequence}) {
    return LookupPresentationCategoryCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sequence: sequence ?? this.sequence,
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
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupPresentationCategoryCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sequence: $sequence')
          ..write(')'))
        .toString();
  }
}

class LookupPresentationCategory extends Table with TableInfo<LookupPresentationCategory, PresentationCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupPresentationCategory(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, name, sequence];
  @override
  String get aliasedName => _alias ?? 'lookup_presentation_category';
  @override
  String get actualTableName => 'lookup_presentation_category';
  @override
  VerificationContext validateIntegrity(Insertable<PresentationCategory> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PresentationCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PresentationCategory(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
    );
  }

  @override
  LookupPresentationCategory createAlias(String alias) {
    return LookupPresentationCategory(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LookupPresentationMasterCompanion extends UpdateCompanion<Presentation> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> displayName;
  final Value<int> sequence;
  final Value<String?> element1Hint;
  final Value<String?> element2Hint;
  final Value<String?> element3Hint;
  final Value<String?> element1Label;
  final Value<String?> element2Label;
  final Value<String?> element3Label;
  final Value<int?> element1Mandatory;
  final Value<int?> element2Mandatory;
  final Value<int?> element3Mandatory;
  final Value<int?> element1Display;
  final Value<int?> element2Display;
  final Value<int?> element3Display;
  final Value<String?> element1ReadOnly;
  final Value<String?> element2ReadOnly;
  final Value<String?> element3ReadOnly;
  final Value<String?> shareTextSubject;
  final Value<String?> shareTextBody;
  final Value<int> categoryId;
  final Value<String?> elementCustomerNumber;
  const LookupPresentationMasterCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.displayName = const Value.absent(),
    this.sequence = const Value.absent(),
    this.element1Hint = const Value.absent(),
    this.element2Hint = const Value.absent(),
    this.element3Hint = const Value.absent(),
    this.element1Label = const Value.absent(),
    this.element2Label = const Value.absent(),
    this.element3Label = const Value.absent(),
    this.element1Mandatory = const Value.absent(),
    this.element2Mandatory = const Value.absent(),
    this.element3Mandatory = const Value.absent(),
    this.element1Display = const Value.absent(),
    this.element2Display = const Value.absent(),
    this.element3Display = const Value.absent(),
    this.element1ReadOnly = const Value.absent(),
    this.element2ReadOnly = const Value.absent(),
    this.element3ReadOnly = const Value.absent(),
    this.shareTextSubject = const Value.absent(),
    this.shareTextBody = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.elementCustomerNumber = const Value.absent(),
  });
  LookupPresentationMasterCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.displayName = const Value.absent(),
    required int sequence,
    this.element1Hint = const Value.absent(),
    this.element2Hint = const Value.absent(),
    this.element3Hint = const Value.absent(),
    this.element1Label = const Value.absent(),
    this.element2Label = const Value.absent(),
    this.element3Label = const Value.absent(),
    this.element1Mandatory = const Value.absent(),
    this.element2Mandatory = const Value.absent(),
    this.element3Mandatory = const Value.absent(),
    this.element1Display = const Value.absent(),
    this.element2Display = const Value.absent(),
    this.element3Display = const Value.absent(),
    this.element1ReadOnly = const Value.absent(),
    this.element2ReadOnly = const Value.absent(),
    this.element3ReadOnly = const Value.absent(),
    this.shareTextSubject = const Value.absent(),
    this.shareTextBody = const Value.absent(),
    required int categoryId,
    this.elementCustomerNumber = const Value.absent(),
  })  : name = Value(name),
        sequence = Value(sequence),
        categoryId = Value(categoryId);
  static Insertable<Presentation> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? displayName,
    Expression<int>? sequence,
    Expression<String>? element1Hint,
    Expression<String>? element2Hint,
    Expression<String>? element3Hint,
    Expression<String>? element1Label,
    Expression<String>? element2Label,
    Expression<String>? element3Label,
    Expression<int>? element1Mandatory,
    Expression<int>? element2Mandatory,
    Expression<int>? element3Mandatory,
    Expression<int>? element1Display,
    Expression<int>? element2Display,
    Expression<int>? element3Display,
    Expression<String>? element1ReadOnly,
    Expression<String>? element2ReadOnly,
    Expression<String>? element3ReadOnly,
    Expression<String>? shareTextSubject,
    Expression<String>? shareTextBody,
    Expression<int>? categoryId,
    Expression<String>? elementCustomerNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (displayName != null) 'display_name': displayName,
      if (sequence != null) 'sequence': sequence,
      if (element1Hint != null) 'element1_hint': element1Hint,
      if (element2Hint != null) 'element2_hint': element2Hint,
      if (element3Hint != null) 'element3_hint': element3Hint,
      if (element1Label != null) 'element1_label': element1Label,
      if (element2Label != null) 'element2_label': element2Label,
      if (element3Label != null) 'element3_label': element3Label,
      if (element1Mandatory != null) 'element1_mandatory': element1Mandatory,
      if (element2Mandatory != null) 'element2_mandatory': element2Mandatory,
      if (element3Mandatory != null) 'element3_mandatory': element3Mandatory,
      if (element1Display != null) 'element1_display': element1Display,
      if (element2Display != null) 'element2_display': element2Display,
      if (element3Display != null) 'element3_display': element3Display,
      if (element1ReadOnly != null) 'element1_readonly': element1ReadOnly,
      if (element2ReadOnly != null) 'element2_readonly': element2ReadOnly,
      if (element3ReadOnly != null) 'element3_readonly': element3ReadOnly,
      if (shareTextSubject != null) 'share_text_subject': shareTextSubject,
      if (shareTextBody != null) 'share_text_body': shareTextBody,
      if (categoryId != null) 'category_id': categoryId,
      if (elementCustomerNumber != null) 'element_customer_number': elementCustomerNumber,
    });
  }

  LookupPresentationMasterCompanion copyWith({Value<int>? id, Value<String>? name, Value<String?>? displayName, Value<int>? sequence, Value<String?>? element1Hint, Value<String?>? element2Hint, Value<String?>? element3Hint, Value<String?>? element1Label, Value<String?>? element2Label, Value<String?>? element3Label, Value<int?>? element1Mandatory, Value<int?>? element2Mandatory, Value<int?>? element3Mandatory, Value<int?>? element1Display, Value<int?>? element2Display, Value<int?>? element3Display, Value<String?>? element1ReadOnly, Value<String?>? element2ReadOnly, Value<String?>? element3ReadOnly, Value<String?>? shareTextSubject, Value<String?>? shareTextBody, Value<int>? categoryId, Value<String?>? elementCustomerNumber}) {
    return LookupPresentationMasterCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      displayName: displayName ?? this.displayName,
      sequence: sequence ?? this.sequence,
      element1Hint: element1Hint ?? this.element1Hint,
      element2Hint: element2Hint ?? this.element2Hint,
      element3Hint: element3Hint ?? this.element3Hint,
      element1Label: element1Label ?? this.element1Label,
      element2Label: element2Label ?? this.element2Label,
      element3Label: element3Label ?? this.element3Label,
      element1Mandatory: element1Mandatory ?? this.element1Mandatory,
      element2Mandatory: element2Mandatory ?? this.element2Mandatory,
      element3Mandatory: element3Mandatory ?? this.element3Mandatory,
      element1Display: element1Display ?? this.element1Display,
      element2Display: element2Display ?? this.element2Display,
      element3Display: element3Display ?? this.element3Display,
      element1ReadOnly: element1ReadOnly ?? this.element1ReadOnly,
      element2ReadOnly: element2ReadOnly ?? this.element2ReadOnly,
      element3ReadOnly: element3ReadOnly ?? this.element3ReadOnly,
      shareTextSubject: shareTextSubject ?? this.shareTextSubject,
      shareTextBody: shareTextBody ?? this.shareTextBody,
      categoryId: categoryId ?? this.categoryId,
      elementCustomerNumber: elementCustomerNumber ?? this.elementCustomerNumber,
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
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (element1Hint.present) {
      map['element1_hint'] = Variable<String>(element1Hint.value);
    }
    if (element2Hint.present) {
      map['element2_hint'] = Variable<String>(element2Hint.value);
    }
    if (element3Hint.present) {
      map['element3_hint'] = Variable<String>(element3Hint.value);
    }
    if (element1Label.present) {
      map['element1_label'] = Variable<String>(element1Label.value);
    }
    if (element2Label.present) {
      map['element2_label'] = Variable<String>(element2Label.value);
    }
    if (element3Label.present) {
      map['element3_label'] = Variable<String>(element3Label.value);
    }
    if (element1Mandatory.present) {
      map['element1_mandatory'] = Variable<int>(element1Mandatory.value);
    }
    if (element2Mandatory.present) {
      map['element2_mandatory'] = Variable<int>(element2Mandatory.value);
    }
    if (element3Mandatory.present) {
      map['element3_mandatory'] = Variable<int>(element3Mandatory.value);
    }
    if (element1Display.present) {
      map['element1_display'] = Variable<int>(element1Display.value);
    }
    if (element2Display.present) {
      map['element2_display'] = Variable<int>(element2Display.value);
    }
    if (element3Display.present) {
      map['element3_display'] = Variable<int>(element3Display.value);
    }
    if (element1ReadOnly.present) {
      map['element1_readonly'] = Variable<String>(element1ReadOnly.value);
    }
    if (element2ReadOnly.present) {
      map['element2_readonly'] = Variable<String>(element2ReadOnly.value);
    }
    if (element3ReadOnly.present) {
      map['element3_readonly'] = Variable<String>(element3ReadOnly.value);
    }
    if (shareTextSubject.present) {
      map['share_text_subject'] = Variable<String>(shareTextSubject.value);
    }
    if (shareTextBody.present) {
      map['share_text_body'] = Variable<String>(shareTextBody.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (elementCustomerNumber.present) {
      map['element_customer_number'] = Variable<String>(elementCustomerNumber.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupPresentationMasterCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('displayName: $displayName, ')
          ..write('sequence: $sequence, ')
          ..write('element1Hint: $element1Hint, ')
          ..write('element2Hint: $element2Hint, ')
          ..write('element3Hint: $element3Hint, ')
          ..write('element1Label: $element1Label, ')
          ..write('element2Label: $element2Label, ')
          ..write('element3Label: $element3Label, ')
          ..write('element1Mandatory: $element1Mandatory, ')
          ..write('element2Mandatory: $element2Mandatory, ')
          ..write('element3Mandatory: $element3Mandatory, ')
          ..write('element1Display: $element1Display, ')
          ..write('element2Display: $element2Display, ')
          ..write('element3Display: $element3Display, ')
          ..write('element1ReadOnly: $element1ReadOnly, ')
          ..write('element2ReadOnly: $element2ReadOnly, ')
          ..write('element3ReadOnly: $element3ReadOnly, ')
          ..write('shareTextSubject: $shareTextSubject, ')
          ..write('shareTextBody: $shareTextBody, ')
          ..write('categoryId: $categoryId, ')
          ..write('elementCustomerNumber: $elementCustomerNumber')
          ..write(')'))
        .toString();
  }
}

class LookupPresentationMaster extends Table with TableInfo<LookupPresentationMaster, Presentation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupPresentationMaster(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _displayNameMeta = const VerificationMeta('displayName');
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>('display_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _element1HintMeta = const VerificationMeta('element1Hint');
  late final GeneratedColumn<String> element1Hint = GeneratedColumn<String>('element1_hint', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element2HintMeta = const VerificationMeta('element2Hint');
  late final GeneratedColumn<String> element2Hint = GeneratedColumn<String>('element2_hint', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element3HintMeta = const VerificationMeta('element3Hint');
  late final GeneratedColumn<String> element3Hint = GeneratedColumn<String>('element3_hint', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element1LabelMeta = const VerificationMeta('element1Label');
  late final GeneratedColumn<String> element1Label = GeneratedColumn<String>('element1_label', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element2LabelMeta = const VerificationMeta('element2Label');
  late final GeneratedColumn<String> element2Label = GeneratedColumn<String>('element2_label', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element3LabelMeta = const VerificationMeta('element3Label');
  late final GeneratedColumn<String> element3Label = GeneratedColumn<String>('element3_label', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element1MandatoryMeta = const VerificationMeta('element1Mandatory');
  late final GeneratedColumn<int> element1Mandatory = GeneratedColumn<int>('element1_mandatory', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element2MandatoryMeta = const VerificationMeta('element2Mandatory');
  late final GeneratedColumn<int> element2Mandatory = GeneratedColumn<int>('element2_mandatory', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element3MandatoryMeta = const VerificationMeta('element3Mandatory');
  late final GeneratedColumn<int> element3Mandatory = GeneratedColumn<int>('element3_mandatory', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element1DisplayMeta = const VerificationMeta('element1Display');
  late final GeneratedColumn<int> element1Display = GeneratedColumn<int>('element1_display', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element2DisplayMeta = const VerificationMeta('element2Display');
  late final GeneratedColumn<int> element2Display = GeneratedColumn<int>('element2_display', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element3DisplayMeta = const VerificationMeta('element3Display');
  late final GeneratedColumn<int> element3Display = GeneratedColumn<int>('element3_display', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element1ReadOnlyMeta = const VerificationMeta('element1ReadOnly');
  late final GeneratedColumn<String> element1ReadOnly = GeneratedColumn<String>('element1_readonly', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element2ReadOnlyMeta = const VerificationMeta('element2ReadOnly');
  late final GeneratedColumn<String> element2ReadOnly = GeneratedColumn<String>('element2_readonly', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _element3ReadOnlyMeta = const VerificationMeta('element3ReadOnly');
  late final GeneratedColumn<String> element3ReadOnly = GeneratedColumn<String>('element3_readonly', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareTextSubjectMeta = const VerificationMeta('shareTextSubject');
  late final GeneratedColumn<String> shareTextSubject = GeneratedColumn<String>('share_text_subject', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareTextBodyMeta = const VerificationMeta('shareTextBody');
  late final GeneratedColumn<String> shareTextBody = GeneratedColumn<String>('share_text_body', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _categoryIdMeta = const VerificationMeta('categoryId');
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>('category_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _elementCustomerNumberMeta = const VerificationMeta('elementCustomerNumber');
  late final GeneratedColumn<String> elementCustomerNumber = GeneratedColumn<String>('element_customer_number', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, displayName, sequence, element1Hint, element2Hint, element3Hint, element1Label, element2Label, element3Label, element1Mandatory, element2Mandatory, element3Mandatory, element1Display, element2Display, element3Display, element1ReadOnly, element2ReadOnly, element3ReadOnly, shareTextSubject, shareTextBody, categoryId, elementCustomerNumber];
  @override
  String get aliasedName => _alias ?? 'lookup_presentation_master';
  @override
  String get actualTableName => 'lookup_presentation_master';
  @override
  VerificationContext validateIntegrity(Insertable<Presentation> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(_displayNameMeta, displayName.isAcceptableOrUnknown(data['display_name']!, _displayNameMeta));
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('element1_hint')) {
      context.handle(_element1HintMeta, element1Hint.isAcceptableOrUnknown(data['element1_hint']!, _element1HintMeta));
    }
    if (data.containsKey('element2_hint')) {
      context.handle(_element2HintMeta, element2Hint.isAcceptableOrUnknown(data['element2_hint']!, _element2HintMeta));
    }
    if (data.containsKey('element3_hint')) {
      context.handle(_element3HintMeta, element3Hint.isAcceptableOrUnknown(data['element3_hint']!, _element3HintMeta));
    }
    if (data.containsKey('element1_label')) {
      context.handle(_element1LabelMeta, element1Label.isAcceptableOrUnknown(data['element1_label']!, _element1LabelMeta));
    }
    if (data.containsKey('element2_label')) {
      context.handle(_element2LabelMeta, element2Label.isAcceptableOrUnknown(data['element2_label']!, _element2LabelMeta));
    }
    if (data.containsKey('element3_label')) {
      context.handle(_element3LabelMeta, element3Label.isAcceptableOrUnknown(data['element3_label']!, _element3LabelMeta));
    }
    if (data.containsKey('element1_mandatory')) {
      context.handle(_element1MandatoryMeta, element1Mandatory.isAcceptableOrUnknown(data['element1_mandatory']!, _element1MandatoryMeta));
    }
    if (data.containsKey('element2_mandatory')) {
      context.handle(_element2MandatoryMeta, element2Mandatory.isAcceptableOrUnknown(data['element2_mandatory']!, _element2MandatoryMeta));
    }
    if (data.containsKey('element3_mandatory')) {
      context.handle(_element3MandatoryMeta, element3Mandatory.isAcceptableOrUnknown(data['element3_mandatory']!, _element3MandatoryMeta));
    }
    if (data.containsKey('element1_display')) {
      context.handle(_element1DisplayMeta, element1Display.isAcceptableOrUnknown(data['element1_display']!, _element1DisplayMeta));
    }
    if (data.containsKey('element2_display')) {
      context.handle(_element2DisplayMeta, element2Display.isAcceptableOrUnknown(data['element2_display']!, _element2DisplayMeta));
    }
    if (data.containsKey('element3_display')) {
      context.handle(_element3DisplayMeta, element3Display.isAcceptableOrUnknown(data['element3_display']!, _element3DisplayMeta));
    }
    if (data.containsKey('element1_readonly')) {
      context.handle(_element1ReadOnlyMeta, element1ReadOnly.isAcceptableOrUnknown(data['element1_readonly']!, _element1ReadOnlyMeta));
    }
    if (data.containsKey('element2_readonly')) {
      context.handle(_element2ReadOnlyMeta, element2ReadOnly.isAcceptableOrUnknown(data['element2_readonly']!, _element2ReadOnlyMeta));
    }
    if (data.containsKey('element3_readonly')) {
      context.handle(_element3ReadOnlyMeta, element3ReadOnly.isAcceptableOrUnknown(data['element3_readonly']!, _element3ReadOnlyMeta));
    }
    if (data.containsKey('share_text_subject')) {
      context.handle(_shareTextSubjectMeta, shareTextSubject.isAcceptableOrUnknown(data['share_text_subject']!, _shareTextSubjectMeta));
    }
    if (data.containsKey('share_text_body')) {
      context.handle(_shareTextBodyMeta, shareTextBody.isAcceptableOrUnknown(data['share_text_body']!, _shareTextBodyMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(_categoryIdMeta, categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('element_customer_number')) {
      context.handle(_elementCustomerNumberMeta, elementCustomerNumber.isAcceptableOrUnknown(data['element_customer_number']!, _elementCustomerNumberMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Presentation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Presentation(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      displayName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}display_name']),
      element1Hint: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element1_hint']),
      element2Hint: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element2_hint']),
      element3Hint: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element3_hint']),
      element1Label: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element1_label']),
      element2Label: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element2_label']),
      element3Label: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element3_label']),
      element1Mandatory: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}element1_mandatory']),
      element2Mandatory: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}element2_mandatory']),
      element3Mandatory: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}element3_mandatory']),
      element1Display: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}element1_display']),
      element2Display: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}element2_display']),
      element3Display: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}element3_display']),
      element1ReadOnly: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element1_readonly']),
      element2ReadOnly: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element2_readonly']),
      element3ReadOnly: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element3_readonly']),
      shareTextSubject: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text_subject']),
      shareTextBody: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text_body']),
      categoryId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      elementCustomerNumber: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}element_customer_number']),
    );
  }

  @override
  LookupPresentationMaster createAlias(String alias) {
    return LookupPresentationMaster(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['FOREIGN KEY (category_id) REFERENCES lookup_presentation_category(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupPageMasterCompanion extends UpdateCompanion<Page> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> bgImage;
  final Value<int> height;
  final Value<int> width;
  const LookupPageMasterCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.bgImage = const Value.absent(),
    this.height = const Value.absent(),
    this.width = const Value.absent(),
  });
  LookupPageMasterCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String bgImage,
    required int height,
    required int width,
  })  : name = Value(name),
        bgImage = Value(bgImage),
        height = Value(height),
        width = Value(width);
  static Insertable<Page> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? bgImage,
    Expression<int>? height,
    Expression<int>? width,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (bgImage != null) 'bg_image': bgImage,
      if (height != null) 'height': height,
      if (width != null) 'width': width,
    });
  }

  LookupPageMasterCompanion copyWith({Value<int>? id, Value<String>? name, Value<String>? bgImage, Value<int>? height, Value<int>? width}) {
    return LookupPageMasterCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      bgImage: bgImage ?? this.bgImage,
      height: height ?? this.height,
      width: width ?? this.width,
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
    if (bgImage.present) {
      map['bg_image'] = Variable<String>(bgImage.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupPageMasterCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('bgImage: $bgImage, ')
          ..write('height: $height, ')
          ..write('width: $width')
          ..write(')'))
        .toString();
  }
}

class LookupPageMaster extends Table with TableInfo<LookupPageMaster, Page> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupPageMaster(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _bgImageMeta = const VerificationMeta('bgImage');
  late final GeneratedColumn<String> bgImage = GeneratedColumn<String>('bg_image', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _heightMeta = const VerificationMeta('height');
  late final GeneratedColumn<int> height = GeneratedColumn<int>('height', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _widthMeta = const VerificationMeta('width');
  late final GeneratedColumn<int> width = GeneratedColumn<int>('width', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, name, bgImage, height, width];
  @override
  String get aliasedName => _alias ?? 'lookup_page_master';
  @override
  String get actualTableName => 'lookup_page_master';
  @override
  VerificationContext validateIntegrity(Insertable<Page> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('bg_image')) {
      context.handle(_bgImageMeta, bgImage.isAcceptableOrUnknown(data['bg_image']!, _bgImageMeta));
    } else if (isInserting) {
      context.missing(_bgImageMeta);
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta, height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('width')) {
      context.handle(_widthMeta, width.isAcceptableOrUnknown(data['width']!, _widthMeta));
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Page map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Page(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      bgImage: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}bg_image'])!,
      height: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}height'])!,
      width: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}width'])!,
    );
  }

  @override
  LookupPageMaster createAlias(String alias) {
    return LookupPageMaster(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LookupSectionMasterCompanion extends UpdateCompanion<Section> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> overviewName;
  const LookupSectionMasterCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.overviewName = const Value.absent(),
  });
  LookupSectionMasterCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.overviewName = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Section> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? overviewName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (overviewName != null) 'overview_name': overviewName,
    });
  }

  LookupSectionMasterCompanion copyWith({Value<int>? id, Value<String>? name, Value<String?>? overviewName}) {
    return LookupSectionMasterCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      overviewName: overviewName ?? this.overviewName,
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
    if (overviewName.present) {
      map['overview_name'] = Variable<String>(overviewName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupSectionMasterCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('overviewName: $overviewName')
          ..write(')'))
        .toString();
  }
}

class LookupSectionMaster extends Table with TableInfo<LookupSectionMaster, Section> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupSectionMaster(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _overviewNameMeta = const VerificationMeta('overviewName');
  late final GeneratedColumn<String> overviewName = GeneratedColumn<String>('overview_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, overviewName];
  @override
  String get aliasedName => _alias ?? 'lookup_section_master';
  @override
  String get actualTableName => 'lookup_section_master';
  @override
  VerificationContext validateIntegrity(Insertable<Section> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('overview_name')) {
      context.handle(_overviewNameMeta, overviewName.isAcceptableOrUnknown(data['overview_name']!, _overviewNameMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Section map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Section(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      overviewName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}overview_name']),
    );
  }

  @override
  LookupSectionMaster createAlias(String alias) {
    return LookupSectionMaster(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LookupMappingPageToSectionCompanion extends UpdateCompanion<PageToSection> {
  final Value<int> pageId;
  final Value<int> sectionId;
  final Value<int> positionInSection;
  const LookupMappingPageToSectionCompanion({
    this.pageId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.positionInSection = const Value.absent(),
  });
  LookupMappingPageToSectionCompanion.insert({
    required int pageId,
    required int sectionId,
    required int positionInSection,
  })  : pageId = Value(pageId),
        sectionId = Value(sectionId),
        positionInSection = Value(positionInSection);
  static Insertable<PageToSection> custom({
    Expression<int>? pageId,
    Expression<int>? sectionId,
    Expression<int>? positionInSection,
  }) {
    return RawValuesInsertable({
      if (pageId != null) 'page_id': pageId,
      if (sectionId != null) 'section_id': sectionId,
      if (positionInSection != null) 'position_in_section': positionInSection,
    });
  }

  LookupMappingPageToSectionCompanion copyWith({Value<int>? pageId, Value<int>? sectionId, Value<int>? positionInSection}) {
    return LookupMappingPageToSectionCompanion(
      pageId: pageId ?? this.pageId,
      sectionId: sectionId ?? this.sectionId,
      positionInSection: positionInSection ?? this.positionInSection,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pageId.present) {
      map['page_id'] = Variable<int>(pageId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (positionInSection.present) {
      map['position_in_section'] = Variable<int>(positionInSection.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupMappingPageToSectionCompanion(')
          ..write('pageId: $pageId, ')
          ..write('sectionId: $sectionId, ')
          ..write('positionInSection: $positionInSection')
          ..write(')'))
        .toString();
  }
}

class LookupMappingPageToSection extends Table with TableInfo<LookupMappingPageToSection, PageToSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupMappingPageToSection(this.attachedDatabase, [this._alias]);
  final VerificationMeta _pageIdMeta = const VerificationMeta('pageId');
  late final GeneratedColumn<int> pageId = GeneratedColumn<int>('page_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sectionIdMeta = const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>('section_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _positionInSectionMeta = const VerificationMeta('positionInSection');
  late final GeneratedColumn<int> positionInSection = GeneratedColumn<int>('position_in_section', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [pageId, sectionId, positionInSection];
  @override
  String get aliasedName => _alias ?? 'lookup_mapping_page_to_section';
  @override
  String get actualTableName => 'lookup_mapping_page_to_section';
  @override
  VerificationContext validateIntegrity(Insertable<PageToSection> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('page_id')) {
      context.handle(_pageIdMeta, pageId.isAcceptableOrUnknown(data['page_id']!, _pageIdMeta));
    } else if (isInserting) {
      context.missing(_pageIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta, sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('position_in_section')) {
      context.handle(_positionInSectionMeta, positionInSection.isAcceptableOrUnknown(data['position_in_section']!, _positionInSectionMeta));
    } else if (isInserting) {
      context.missing(_positionInSectionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pageId, sectionId};
  @override
  PageToSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PageToSection(
      pageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}page_id'])!,
      sectionId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      positionInSection: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}position_in_section'])!,
    );
  }

  @override
  LookupMappingPageToSection createAlias(String alias) {
    return LookupMappingPageToSection(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (page_id, section_id)', 'FOREIGN KEY (page_id) REFERENCES lookup_page_master(id)', 'FOREIGN KEY (section_id) REFERENCES lookup_section_master(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupMappingSectionToPresentationCompanion extends UpdateCompanion<SectionToPresentation> {
  final Value<int> presentationId;
  final Value<int> sectionId;
  final Value<int> defaultPosition;
  final Value<int> mandatory;
  final Value<int> selectedByDefault;
  final Value<int> positionFixed;
  const LookupMappingSectionToPresentationCompanion({
    this.presentationId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.defaultPosition = const Value.absent(),
    this.mandatory = const Value.absent(),
    this.selectedByDefault = const Value.absent(),
    this.positionFixed = const Value.absent(),
  });
  LookupMappingSectionToPresentationCompanion.insert({
    required int presentationId,
    required int sectionId,
    required int defaultPosition,
    required int mandatory,
    required int selectedByDefault,
    required int positionFixed,
  })  : presentationId = Value(presentationId),
        sectionId = Value(sectionId),
        defaultPosition = Value(defaultPosition),
        mandatory = Value(mandatory),
        selectedByDefault = Value(selectedByDefault),
        positionFixed = Value(positionFixed);
  static Insertable<SectionToPresentation> custom({
    Expression<int>? presentationId,
    Expression<int>? sectionId,
    Expression<int>? defaultPosition,
    Expression<int>? mandatory,
    Expression<int>? selectedByDefault,
    Expression<int>? positionFixed,
  }) {
    return RawValuesInsertable({
      if (presentationId != null) 'presentation_id': presentationId,
      if (sectionId != null) 'section_id': sectionId,
      if (defaultPosition != null) 'default_position': defaultPosition,
      if (mandatory != null) 'mandatory': mandatory,
      if (selectedByDefault != null) 'selected_by_default': selectedByDefault,
      if (positionFixed != null) 'position_fixed': positionFixed,
    });
  }

  LookupMappingSectionToPresentationCompanion copyWith({Value<int>? presentationId, Value<int>? sectionId, Value<int>? defaultPosition, Value<int>? mandatory, Value<int>? selectedByDefault, Value<int>? positionFixed}) {
    return LookupMappingSectionToPresentationCompanion(
      presentationId: presentationId ?? this.presentationId,
      sectionId: sectionId ?? this.sectionId,
      defaultPosition: defaultPosition ?? this.defaultPosition,
      mandatory: mandatory ?? this.mandatory,
      selectedByDefault: selectedByDefault ?? this.selectedByDefault,
      positionFixed: positionFixed ?? this.positionFixed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (presentationId.present) {
      map['presentation_id'] = Variable<int>(presentationId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (defaultPosition.present) {
      map['default_position'] = Variable<int>(defaultPosition.value);
    }
    if (mandatory.present) {
      map['mandatory'] = Variable<int>(mandatory.value);
    }
    if (selectedByDefault.present) {
      map['selected_by_default'] = Variable<int>(selectedByDefault.value);
    }
    if (positionFixed.present) {
      map['position_fixed'] = Variable<int>(positionFixed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupMappingSectionToPresentationCompanion(')
          ..write('presentationId: $presentationId, ')
          ..write('sectionId: $sectionId, ')
          ..write('defaultPosition: $defaultPosition, ')
          ..write('mandatory: $mandatory, ')
          ..write('selectedByDefault: $selectedByDefault, ')
          ..write('positionFixed: $positionFixed')
          ..write(')'))
        .toString();
  }
}

class LookupMappingSectionToPresentation extends Table with TableInfo<LookupMappingSectionToPresentation, SectionToPresentation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupMappingSectionToPresentation(this.attachedDatabase, [this._alias]);
  final VerificationMeta _presentationIdMeta = const VerificationMeta('presentationId');
  late final GeneratedColumn<int> presentationId = GeneratedColumn<int>('presentation_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sectionIdMeta = const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>('section_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _defaultPositionMeta = const VerificationMeta('defaultPosition');
  late final GeneratedColumn<int> defaultPosition = GeneratedColumn<int>('default_position', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _mandatoryMeta = const VerificationMeta('mandatory');
  late final GeneratedColumn<int> mandatory = GeneratedColumn<int>('mandatory', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _selectedByDefaultMeta = const VerificationMeta('selectedByDefault');
  late final GeneratedColumn<int> selectedByDefault = GeneratedColumn<int>('selected_by_default', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _positionFixedMeta = const VerificationMeta('positionFixed');
  late final GeneratedColumn<int> positionFixed = GeneratedColumn<int>('position_fixed', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [presentationId, sectionId, defaultPosition, mandatory, selectedByDefault, positionFixed];
  @override
  String get aliasedName => _alias ?? 'lookup_mapping_section_to_presentation';
  @override
  String get actualTableName => 'lookup_mapping_section_to_presentation';
  @override
  VerificationContext validateIntegrity(Insertable<SectionToPresentation> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('presentation_id')) {
      context.handle(_presentationIdMeta, presentationId.isAcceptableOrUnknown(data['presentation_id']!, _presentationIdMeta));
    } else if (isInserting) {
      context.missing(_presentationIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta, sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('default_position')) {
      context.handle(_defaultPositionMeta, defaultPosition.isAcceptableOrUnknown(data['default_position']!, _defaultPositionMeta));
    } else if (isInserting) {
      context.missing(_defaultPositionMeta);
    }
    if (data.containsKey('mandatory')) {
      context.handle(_mandatoryMeta, mandatory.isAcceptableOrUnknown(data['mandatory']!, _mandatoryMeta));
    } else if (isInserting) {
      context.missing(_mandatoryMeta);
    }
    if (data.containsKey('selected_by_default')) {
      context.handle(_selectedByDefaultMeta, selectedByDefault.isAcceptableOrUnknown(data['selected_by_default']!, _selectedByDefaultMeta));
    } else if (isInserting) {
      context.missing(_selectedByDefaultMeta);
    }
    if (data.containsKey('position_fixed')) {
      context.handle(_positionFixedMeta, positionFixed.isAcceptableOrUnknown(data['position_fixed']!, _positionFixedMeta));
    } else if (isInserting) {
      context.missing(_positionFixedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {presentationId, sectionId};
  @override
  SectionToPresentation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SectionToPresentation(
      presentationId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}presentation_id'])!,
      sectionId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      defaultPosition: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}default_position'])!,
      mandatory: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}mandatory'])!,
      selectedByDefault: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}selected_by_default'])!,
      positionFixed: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}position_fixed'])!,
    );
  }

  @override
  LookupMappingSectionToPresentation createAlias(String alias) {
    return LookupMappingSectionToPresentation(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (presentation_id, section_id)', 'FOREIGN KEY (presentation_id) REFERENCES lookup_presentation_master(id)', 'FOREIGN KEY (section_id) REFERENCES lookup_section_master(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupQuickLinksCompanion extends UpdateCompanion<QuickLink> {
  final Value<int> quickLinkId;
  final Value<String> title;
  final Value<String> message;
  final Value<String> actionText;
  final Value<String> url;
  final Value<int> sequence;
  const LookupQuickLinksCompanion({
    this.quickLinkId = const Value.absent(),
    this.title = const Value.absent(),
    this.message = const Value.absent(),
    this.actionText = const Value.absent(),
    this.url = const Value.absent(),
    this.sequence = const Value.absent(),
  });
  LookupQuickLinksCompanion.insert({
    this.quickLinkId = const Value.absent(),
    required String title,
    required String message,
    required String actionText,
    required String url,
    required int sequence,
  })  : title = Value(title),
        message = Value(message),
        actionText = Value(actionText),
        url = Value(url),
        sequence = Value(sequence);
  static Insertable<QuickLink> custom({
    Expression<int>? quickLinkId,
    Expression<String>? title,
    Expression<String>? message,
    Expression<String>? actionText,
    Expression<String>? url,
    Expression<int>? sequence,
  }) {
    return RawValuesInsertable({
      if (quickLinkId != null) 'quick_link_id': quickLinkId,
      if (title != null) 'title': title,
      if (message != null) 'message': message,
      if (actionText != null) 'action_text': actionText,
      if (url != null) 'url': url,
      if (sequence != null) 'sequence': sequence,
    });
  }

  LookupQuickLinksCompanion copyWith({Value<int>? quickLinkId, Value<String>? title, Value<String>? message, Value<String>? actionText, Value<String>? url, Value<int>? sequence}) {
    return LookupQuickLinksCompanion(
      quickLinkId: quickLinkId ?? this.quickLinkId,
      title: title ?? this.title,
      message: message ?? this.message,
      actionText: actionText ?? this.actionText,
      url: url ?? this.url,
      sequence: sequence ?? this.sequence,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (quickLinkId.present) {
      map['quick_link_id'] = Variable<int>(quickLinkId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (actionText.present) {
      map['action_text'] = Variable<String>(actionText.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupQuickLinksCompanion(')
          ..write('quickLinkId: $quickLinkId, ')
          ..write('title: $title, ')
          ..write('message: $message, ')
          ..write('actionText: $actionText, ')
          ..write('url: $url, ')
          ..write('sequence: $sequence')
          ..write(')'))
        .toString();
  }
}

class LookupQuickLinks extends Table with TableInfo<LookupQuickLinks, QuickLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupQuickLinks(this.attachedDatabase, [this._alias]);
  final VerificationMeta _quickLinkIdMeta = const VerificationMeta('quickLinkId');
  late final GeneratedColumn<int> quickLinkId = GeneratedColumn<int>('quick_link_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>('title', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _messageMeta = const VerificationMeta('message');
  late final GeneratedColumn<String> message = GeneratedColumn<String>('message', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _actionTextMeta = const VerificationMeta('actionText');
  late final GeneratedColumn<String> actionText = GeneratedColumn<String>('action_text', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _urlMeta = const VerificationMeta('url');
  late final GeneratedColumn<String> url = GeneratedColumn<String>('url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [quickLinkId, title, message, actionText, url, sequence];
  @override
  String get aliasedName => _alias ?? 'lookup_quick_links';
  @override
  String get actualTableName => 'lookup_quick_links';
  @override
  VerificationContext validateIntegrity(Insertable<QuickLink> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('quick_link_id')) {
      context.handle(_quickLinkIdMeta, quickLinkId.isAcceptableOrUnknown(data['quick_link_id']!, _quickLinkIdMeta));
    }
    if (data.containsKey('title')) {
      context.handle(_titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('message')) {
      context.handle(_messageMeta, message.isAcceptableOrUnknown(data['message']!, _messageMeta));
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('action_text')) {
      context.handle(_actionTextMeta, actionText.isAcceptableOrUnknown(data['action_text']!, _actionTextMeta));
    } else if (isInserting) {
      context.missing(_actionTextMeta);
    }
    if (data.containsKey('url')) {
      context.handle(_urlMeta, url.isAcceptableOrUnknown(data['url']!, _urlMeta));
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {quickLinkId};
  @override
  QuickLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuickLink(
      title: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      message: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}message'])!,
      actionText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}action_text'])!,
      url: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}url'])!,
      quickLinkId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}quick_link_id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
    );
  }

  @override
  LookupQuickLinks createAlias(String alias) {
    return LookupQuickLinks(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LookupPageMasterImageElementsCompanion extends UpdateCompanion<PageImageElement> {
  final Value<int> id;
  final Value<int> pageId;
  final Value<int> topMargin;
  final Value<int> leftMargin;
  final Value<int> width;
  final Value<int> height;
  final Value<String> shape;
  final Value<int> keepAspectRatio;
  final Value<int> profileImage;
  const LookupPageMasterImageElementsCompanion({
    this.id = const Value.absent(),
    this.pageId = const Value.absent(),
    this.topMargin = const Value.absent(),
    this.leftMargin = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.shape = const Value.absent(),
    this.keepAspectRatio = const Value.absent(),
    this.profileImage = const Value.absent(),
  });
  LookupPageMasterImageElementsCompanion.insert({
    this.id = const Value.absent(),
    required int pageId,
    required int topMargin,
    required int leftMargin,
    required int width,
    required int height,
    required String shape,
    required int keepAspectRatio,
    required int profileImage,
  })  : pageId = Value(pageId),
        topMargin = Value(topMargin),
        leftMargin = Value(leftMargin),
        width = Value(width),
        height = Value(height),
        shape = Value(shape),
        keepAspectRatio = Value(keepAspectRatio),
        profileImage = Value(profileImage);
  static Insertable<PageImageElement> custom({
    Expression<int>? id,
    Expression<int>? pageId,
    Expression<int>? topMargin,
    Expression<int>? leftMargin,
    Expression<int>? width,
    Expression<int>? height,
    Expression<String>? shape,
    Expression<int>? keepAspectRatio,
    Expression<int>? profileImage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pageId != null) 'page_id': pageId,
      if (topMargin != null) 'top_margin': topMargin,
      if (leftMargin != null) 'left_margin': leftMargin,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (shape != null) 'shape': shape,
      if (keepAspectRatio != null) 'keep_aspect_ratio': keepAspectRatio,
      if (profileImage != null) 'profile_image': profileImage,
    });
  }

  LookupPageMasterImageElementsCompanion copyWith({Value<int>? id, Value<int>? pageId, Value<int>? topMargin, Value<int>? leftMargin, Value<int>? width, Value<int>? height, Value<String>? shape, Value<int>? keepAspectRatio, Value<int>? profileImage}) {
    return LookupPageMasterImageElementsCompanion(
      id: id ?? this.id,
      pageId: pageId ?? this.pageId,
      topMargin: topMargin ?? this.topMargin,
      leftMargin: leftMargin ?? this.leftMargin,
      width: width ?? this.width,
      height: height ?? this.height,
      shape: shape ?? this.shape,
      keepAspectRatio: keepAspectRatio ?? this.keepAspectRatio,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pageId.present) {
      map['page_id'] = Variable<int>(pageId.value);
    }
    if (topMargin.present) {
      map['top_margin'] = Variable<int>(topMargin.value);
    }
    if (leftMargin.present) {
      map['left_margin'] = Variable<int>(leftMargin.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (shape.present) {
      map['shape'] = Variable<String>(shape.value);
    }
    if (keepAspectRatio.present) {
      map['keep_aspect_ratio'] = Variable<int>(keepAspectRatio.value);
    }
    if (profileImage.present) {
      map['profile_image'] = Variable<int>(profileImage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupPageMasterImageElementsCompanion(')
          ..write('id: $id, ')
          ..write('pageId: $pageId, ')
          ..write('topMargin: $topMargin, ')
          ..write('leftMargin: $leftMargin, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('shape: $shape, ')
          ..write('keepAspectRatio: $keepAspectRatio, ')
          ..write('profileImage: $profileImage')
          ..write(')'))
        .toString();
  }
}

class LookupPageMasterImageElements extends Table with TableInfo<LookupPageMasterImageElements, PageImageElement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupPageMasterImageElements(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _pageIdMeta = const VerificationMeta('pageId');
  late final GeneratedColumn<int> pageId = GeneratedColumn<int>('page_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _topMarginMeta = const VerificationMeta('topMargin');
  late final GeneratedColumn<int> topMargin = GeneratedColumn<int>('top_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _leftMarginMeta = const VerificationMeta('leftMargin');
  late final GeneratedColumn<int> leftMargin = GeneratedColumn<int>('left_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _widthMeta = const VerificationMeta('width');
  late final GeneratedColumn<int> width = GeneratedColumn<int>('width', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _heightMeta = const VerificationMeta('height');
  late final GeneratedColumn<int> height = GeneratedColumn<int>('height', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _shapeMeta = const VerificationMeta('shape');
  late final GeneratedColumn<String> shape = GeneratedColumn<String>('shape', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _keepAspectRatioMeta = const VerificationMeta('keepAspectRatio');
  late final GeneratedColumn<int> keepAspectRatio = GeneratedColumn<int>('keep_aspect_ratio', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _profileImageMeta = const VerificationMeta('profileImage');
  late final GeneratedColumn<int> profileImage = GeneratedColumn<int>('profile_image', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, pageId, topMargin, leftMargin, width, height, shape, keepAspectRatio, profileImage];
  @override
  String get aliasedName => _alias ?? 'lookup_page_master_image_elements';
  @override
  String get actualTableName => 'lookup_page_master_image_elements';
  @override
  VerificationContext validateIntegrity(Insertable<PageImageElement> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('page_id')) {
      context.handle(_pageIdMeta, pageId.isAcceptableOrUnknown(data['page_id']!, _pageIdMeta));
    } else if (isInserting) {
      context.missing(_pageIdMeta);
    }
    if (data.containsKey('top_margin')) {
      context.handle(_topMarginMeta, topMargin.isAcceptableOrUnknown(data['top_margin']!, _topMarginMeta));
    } else if (isInserting) {
      context.missing(_topMarginMeta);
    }
    if (data.containsKey('left_margin')) {
      context.handle(_leftMarginMeta, leftMargin.isAcceptableOrUnknown(data['left_margin']!, _leftMarginMeta));
    } else if (isInserting) {
      context.missing(_leftMarginMeta);
    }
    if (data.containsKey('width')) {
      context.handle(_widthMeta, width.isAcceptableOrUnknown(data['width']!, _widthMeta));
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta, height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('shape')) {
      context.handle(_shapeMeta, shape.isAcceptableOrUnknown(data['shape']!, _shapeMeta));
    } else if (isInserting) {
      context.missing(_shapeMeta);
    }
    if (data.containsKey('keep_aspect_ratio')) {
      context.handle(_keepAspectRatioMeta, keepAspectRatio.isAcceptableOrUnknown(data['keep_aspect_ratio']!, _keepAspectRatioMeta));
    } else if (isInserting) {
      context.missing(_keepAspectRatioMeta);
    }
    if (data.containsKey('profile_image')) {
      context.handle(_profileImageMeta, profileImage.isAcceptableOrUnknown(data['profile_image']!, _profileImageMeta));
    } else if (isInserting) {
      context.missing(_profileImageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PageImageElement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PageImageElement(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      pageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}page_id'])!,
      topMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}top_margin'])!,
      leftMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}left_margin'])!,
      width: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}width'])!,
      height: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}height'])!,
      shape: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}shape'])!,
      keepAspectRatio: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}keep_aspect_ratio'])!,
      profileImage: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}profile_image'])!,
    );
  }

  @override
  LookupPageMasterImageElements createAlias(String alias) {
    return LookupPageMasterImageElements(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)', 'FOREIGN KEY (page_id) REFERENCES lookup_page_master(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupPageMasterTextElementsCompanion extends UpdateCompanion<PageTextElement> {
  final Value<int> id;
  final Value<int> pageId;
  final Value<String> defaultValue;
  final Value<int> topMargin;
  final Value<int> leftMargin;
  final Value<int> rightMargin;
  final Value<String> textAlignment;
  final Value<String> fontFamily;
  final Value<int> fontSize;
  final Value<String> fontColor;
  const LookupPageMasterTextElementsCompanion({
    this.id = const Value.absent(),
    this.pageId = const Value.absent(),
    this.defaultValue = const Value.absent(),
    this.topMargin = const Value.absent(),
    this.leftMargin = const Value.absent(),
    this.rightMargin = const Value.absent(),
    this.textAlignment = const Value.absent(),
    this.fontFamily = const Value.absent(),
    this.fontSize = const Value.absent(),
    this.fontColor = const Value.absent(),
  });
  LookupPageMasterTextElementsCompanion.insert({
    this.id = const Value.absent(),
    required int pageId,
    required String defaultValue,
    required int topMargin,
    required int leftMargin,
    required int rightMargin,
    required String textAlignment,
    required String fontFamily,
    required int fontSize,
    required String fontColor,
  })  : pageId = Value(pageId),
        defaultValue = Value(defaultValue),
        topMargin = Value(topMargin),
        leftMargin = Value(leftMargin),
        rightMargin = Value(rightMargin),
        textAlignment = Value(textAlignment),
        fontFamily = Value(fontFamily),
        fontSize = Value(fontSize),
        fontColor = Value(fontColor);
  static Insertable<PageTextElement> custom({
    Expression<int>? id,
    Expression<int>? pageId,
    Expression<String>? defaultValue,
    Expression<int>? topMargin,
    Expression<int>? leftMargin,
    Expression<int>? rightMargin,
    Expression<String>? textAlignment,
    Expression<String>? fontFamily,
    Expression<int>? fontSize,
    Expression<String>? fontColor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pageId != null) 'page_id': pageId,
      if (defaultValue != null) 'default_value': defaultValue,
      if (topMargin != null) 'top_margin': topMargin,
      if (leftMargin != null) 'left_margin': leftMargin,
      if (rightMargin != null) 'right_margin': rightMargin,
      if (textAlignment != null) 'text_alignment': textAlignment,
      if (fontFamily != null) 'font_family': fontFamily,
      if (fontSize != null) 'font_size': fontSize,
      if (fontColor != null) 'font_color': fontColor,
    });
  }

  LookupPageMasterTextElementsCompanion copyWith({Value<int>? id, Value<int>? pageId, Value<String>? defaultValue, Value<int>? topMargin, Value<int>? leftMargin, Value<int>? rightMargin, Value<String>? textAlignment, Value<String>? fontFamily, Value<int>? fontSize, Value<String>? fontColor}) {
    return LookupPageMasterTextElementsCompanion(
      id: id ?? this.id,
      pageId: pageId ?? this.pageId,
      defaultValue: defaultValue ?? this.defaultValue,
      topMargin: topMargin ?? this.topMargin,
      leftMargin: leftMargin ?? this.leftMargin,
      rightMargin: rightMargin ?? this.rightMargin,
      textAlignment: textAlignment ?? this.textAlignment,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSize: fontSize ?? this.fontSize,
      fontColor: fontColor ?? this.fontColor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pageId.present) {
      map['page_id'] = Variable<int>(pageId.value);
    }
    if (defaultValue.present) {
      map['default_value'] = Variable<String>(defaultValue.value);
    }
    if (topMargin.present) {
      map['top_margin'] = Variable<int>(topMargin.value);
    }
    if (leftMargin.present) {
      map['left_margin'] = Variable<int>(leftMargin.value);
    }
    if (rightMargin.present) {
      map['right_margin'] = Variable<int>(rightMargin.value);
    }
    if (textAlignment.present) {
      map['text_alignment'] = Variable<String>(textAlignment.value);
    }
    if (fontFamily.present) {
      map['font_family'] = Variable<String>(fontFamily.value);
    }
    if (fontSize.present) {
      map['font_size'] = Variable<int>(fontSize.value);
    }
    if (fontColor.present) {
      map['font_color'] = Variable<String>(fontColor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupPageMasterTextElementsCompanion(')
          ..write('id: $id, ')
          ..write('pageId: $pageId, ')
          ..write('defaultValue: $defaultValue, ')
          ..write('topMargin: $topMargin, ')
          ..write('leftMargin: $leftMargin, ')
          ..write('rightMargin: $rightMargin, ')
          ..write('textAlignment: $textAlignment, ')
          ..write('fontFamily: $fontFamily, ')
          ..write('fontSize: $fontSize, ')
          ..write('fontColor: $fontColor')
          ..write(')'))
        .toString();
  }
}

class LookupPageMasterTextElements extends Table with TableInfo<LookupPageMasterTextElements, PageTextElement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupPageMasterTextElements(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _pageIdMeta = const VerificationMeta('pageId');
  late final GeneratedColumn<int> pageId = GeneratedColumn<int>('page_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _defaultValueMeta = const VerificationMeta('defaultValue');
  late final GeneratedColumn<String> defaultValue = GeneratedColumn<String>('default_value', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _topMarginMeta = const VerificationMeta('topMargin');
  late final GeneratedColumn<int> topMargin = GeneratedColumn<int>('top_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _leftMarginMeta = const VerificationMeta('leftMargin');
  late final GeneratedColumn<int> leftMargin = GeneratedColumn<int>('left_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _rightMarginMeta = const VerificationMeta('rightMargin');
  late final GeneratedColumn<int> rightMargin = GeneratedColumn<int>('right_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _textAlignmentMeta = const VerificationMeta('textAlignment');
  late final GeneratedColumn<String> textAlignment = GeneratedColumn<String>('text_alignment', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _fontFamilyMeta = const VerificationMeta('fontFamily');
  late final GeneratedColumn<String> fontFamily = GeneratedColumn<String>('font_family', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _fontSizeMeta = const VerificationMeta('fontSize');
  late final GeneratedColumn<int> fontSize = GeneratedColumn<int>('font_size', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _fontColorMeta = const VerificationMeta('fontColor');
  late final GeneratedColumn<String> fontColor = GeneratedColumn<String>('font_color', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, pageId, defaultValue, topMargin, leftMargin, rightMargin, textAlignment, fontFamily, fontSize, fontColor];
  @override
  String get aliasedName => _alias ?? 'lookup_page_master_text_elements';
  @override
  String get actualTableName => 'lookup_page_master_text_elements';
  @override
  VerificationContext validateIntegrity(Insertable<PageTextElement> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('page_id')) {
      context.handle(_pageIdMeta, pageId.isAcceptableOrUnknown(data['page_id']!, _pageIdMeta));
    } else if (isInserting) {
      context.missing(_pageIdMeta);
    }
    if (data.containsKey('default_value')) {
      context.handle(_defaultValueMeta, defaultValue.isAcceptableOrUnknown(data['default_value']!, _defaultValueMeta));
    } else if (isInserting) {
      context.missing(_defaultValueMeta);
    }
    if (data.containsKey('top_margin')) {
      context.handle(_topMarginMeta, topMargin.isAcceptableOrUnknown(data['top_margin']!, _topMarginMeta));
    } else if (isInserting) {
      context.missing(_topMarginMeta);
    }
    if (data.containsKey('left_margin')) {
      context.handle(_leftMarginMeta, leftMargin.isAcceptableOrUnknown(data['left_margin']!, _leftMarginMeta));
    } else if (isInserting) {
      context.missing(_leftMarginMeta);
    }
    if (data.containsKey('right_margin')) {
      context.handle(_rightMarginMeta, rightMargin.isAcceptableOrUnknown(data['right_margin']!, _rightMarginMeta));
    } else if (isInserting) {
      context.missing(_rightMarginMeta);
    }
    if (data.containsKey('text_alignment')) {
      context.handle(_textAlignmentMeta, textAlignment.isAcceptableOrUnknown(data['text_alignment']!, _textAlignmentMeta));
    } else if (isInserting) {
      context.missing(_textAlignmentMeta);
    }
    if (data.containsKey('font_family')) {
      context.handle(_fontFamilyMeta, fontFamily.isAcceptableOrUnknown(data['font_family']!, _fontFamilyMeta));
    } else if (isInserting) {
      context.missing(_fontFamilyMeta);
    }
    if (data.containsKey('font_size')) {
      context.handle(_fontSizeMeta, fontSize.isAcceptableOrUnknown(data['font_size']!, _fontSizeMeta));
    } else if (isInserting) {
      context.missing(_fontSizeMeta);
    }
    if (data.containsKey('font_color')) {
      context.handle(_fontColorMeta, fontColor.isAcceptableOrUnknown(data['font_color']!, _fontColorMeta));
    } else if (isInserting) {
      context.missing(_fontColorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PageTextElement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PageTextElement(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      pageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}page_id'])!,
      defaultValue: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}default_value'])!,
      topMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}top_margin'])!,
      leftMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}left_margin'])!,
      rightMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}right_margin'])!,
      textAlignment: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}text_alignment'])!,
      fontFamily: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}font_family'])!,
      fontSize: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}font_size'])!,
      fontColor: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}font_color'])!,
    );
  }

  @override
  LookupPageMasterTextElements createAlias(String alias) {
    return LookupPageMasterTextElements(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)', 'FOREIGN KEY (page_id) REFERENCES lookup_page_master(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductCategoryCompanion extends UpdateCompanion<ProductCategory> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> sequence;
  const LookupProductCategoryCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sequence = const Value.absent(),
  });
  LookupProductCategoryCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int sequence,
  })  : name = Value(name),
        sequence = Value(sequence);
  static Insertable<ProductCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? sequence,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sequence != null) 'sequence': sequence,
    });
  }

  LookupProductCategoryCompanion copyWith({Value<int>? id, Value<String>? name, Value<int>? sequence}) {
    return LookupProductCategoryCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sequence: sequence ?? this.sequence,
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
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductCategoryCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sequence: $sequence')
          ..write(')'))
        .toString();
  }
}

class LookupProductCategory extends Table with TableInfo<LookupProductCategory, ProductCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductCategory(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, name, sequence];
  @override
  String get aliasedName => _alias ?? 'lookup_product_category';
  @override
  String get actualTableName => 'lookup_product_category';
  @override
  VerificationContext validateIntegrity(Insertable<ProductCategory> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductCategory(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
    );
  }

  @override
  LookupProductCategory createAlias(String alias) {
    return LookupProductCategory(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LookupProductCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> categoryId;
  final Value<int> sequence;
  const LookupProductCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.sequence = const Value.absent(),
  });
  LookupProductCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int categoryId,
    required int sequence,
  })  : name = Value(name),
        categoryId = Value(categoryId),
        sequence = Value(sequence);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? categoryId,
    Expression<int>? sequence,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (categoryId != null) 'category_id': categoryId,
      if (sequence != null) 'sequence': sequence,
    });
  }

  LookupProductCompanion copyWith({Value<int>? id, Value<String>? name, Value<int>? categoryId, Value<int>? sequence}) {
    return LookupProductCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      sequence: sequence ?? this.sequence,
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
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('sequence: $sequence')
          ..write(')'))
        .toString();
  }
}

class LookupProduct extends Table with TableInfo<LookupProduct, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProduct(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _categoryIdMeta = const VerificationMeta('categoryId');
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>('category_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, name, categoryId, sequence];
  @override
  String get aliasedName => _alias ?? 'lookup_product';
  @override
  String get actualTableName => 'lookup_product';
  @override
  VerificationContext validateIntegrity(Insertable<Product> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(_categoryIdMeta, categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      categoryId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
    );
  }

  @override
  LookupProduct createAlias(String alias) {
    return LookupProduct(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['FOREIGN KEY (category_id) REFERENCES lookup_product_category(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductSectionCompanion extends UpdateCompanion<ProductSection> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> sectionTypeId;
  const LookupProductSectionCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sectionTypeId = const Value.absent(),
  });
  LookupProductSectionCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int sectionTypeId,
  })  : name = Value(name),
        sectionTypeId = Value(sectionTypeId);
  static Insertable<ProductSection> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? sectionTypeId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sectionTypeId != null) 'sectiontype_id': sectionTypeId,
    });
  }

  LookupProductSectionCompanion copyWith({Value<int>? id, Value<String>? name, Value<int>? sectionTypeId}) {
    return LookupProductSectionCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sectionTypeId: sectionTypeId ?? this.sectionTypeId,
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
    if (sectionTypeId.present) {
      map['sectiontype_id'] = Variable<int>(sectionTypeId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductSectionCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sectionTypeId: $sectionTypeId')
          ..write(')'))
        .toString();
  }
}

class LookupProductSection extends Table with TableInfo<LookupProductSection, ProductSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductSection(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sectionTypeIdMeta = const VerificationMeta('sectionTypeId');
  late final GeneratedColumn<int> sectionTypeId = GeneratedColumn<int>('sectiontype_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, name, sectionTypeId];
  @override
  String get aliasedName => _alias ?? 'lookup_product_section';
  @override
  String get actualTableName => 'lookup_product_section';
  @override
  VerificationContext validateIntegrity(Insertable<ProductSection> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sectiontype_id')) {
      context.handle(_sectionTypeIdMeta, sectionTypeId.isAcceptableOrUnknown(data['sectiontype_id']!, _sectionTypeIdMeta));
    } else if (isInserting) {
      context.missing(_sectionTypeIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductSection(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sectionTypeId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sectiontype_id'])!,
    );
  }

  @override
  LookupProductSection createAlias(String alias) {
    return LookupProductSection(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LookupMappingProductSectionCompanion extends UpdateCompanion<ProductSectionMapping> {
  final Value<int> productId;
  final Value<int> sectionId;
  final Value<int> sequence;
  const LookupMappingProductSectionCompanion({
    this.productId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.sequence = const Value.absent(),
  });
  LookupMappingProductSectionCompanion.insert({
    required int productId,
    required int sectionId,
    required int sequence,
  })  : productId = Value(productId),
        sectionId = Value(sectionId),
        sequence = Value(sequence);
  static Insertable<ProductSectionMapping> custom({
    Expression<int>? productId,
    Expression<int>? sectionId,
    Expression<int>? sequence,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (sectionId != null) 'section_id': sectionId,
      if (sequence != null) 'sequence': sequence,
    });
  }

  LookupMappingProductSectionCompanion copyWith({Value<int>? productId, Value<int>? sectionId, Value<int>? sequence}) {
    return LookupMappingProductSectionCompanion(
      productId: productId ?? this.productId,
      sectionId: sectionId ?? this.sectionId,
      sequence: sequence ?? this.sequence,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupMappingProductSectionCompanion(')
          ..write('productId: $productId, ')
          ..write('sectionId: $sectionId, ')
          ..write('sequence: $sequence')
          ..write(')'))
        .toString();
  }
}

class LookupMappingProductSection extends Table with TableInfo<LookupMappingProductSection, ProductSectionMapping> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupMappingProductSection(this.attachedDatabase, [this._alias]);
  final VerificationMeta _productIdMeta = const VerificationMeta('productId');
  late final GeneratedColumn<int> productId = GeneratedColumn<int>('product_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sectionIdMeta = const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>('section_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [productId, sectionId, sequence];
  @override
  String get aliasedName => _alias ?? 'lookup_mapping_product_section';
  @override
  String get actualTableName => 'lookup_mapping_product_section';
  @override
  VerificationContext validateIntegrity(Insertable<ProductSectionMapping> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta, productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta, sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => <GeneratedColumn>{};
  @override
  ProductSectionMapping map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductSectionMapping(
      productId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}product_id'])!,
      sectionId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
    );
  }

  @override
  LookupMappingProductSection createAlias(String alias) {
    return LookupMappingProductSection(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['FOREIGN KEY (product_id) REFERENCES lookup_product(id)', 'FOREIGN KEY (section_id) REFERENCES lookup_product_section(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductBulletlistMultipleCompanion extends UpdateCompanion<ProductBulletMultiple> {
  final Value<int> id;
  final Value<String> header;
  final Value<int> sectionId;
  final Value<String?> headerDescription;
  final Value<String> points;
  final Value<String?> disclaimer;
  final Value<int> sequence;
  final Value<int?> isShare;
  final Value<String?> shareText;
  const LookupProductBulletlistMultipleCompanion({
    this.id = const Value.absent(),
    this.header = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.headerDescription = const Value.absent(),
    this.points = const Value.absent(),
    this.disclaimer = const Value.absent(),
    this.sequence = const Value.absent(),
    this.isShare = const Value.absent(),
    this.shareText = const Value.absent(),
  });
  LookupProductBulletlistMultipleCompanion.insert({
    this.id = const Value.absent(),
    required String header,
    required int sectionId,
    this.headerDescription = const Value.absent(),
    required String points,
    this.disclaimer = const Value.absent(),
    required int sequence,
    this.isShare = const Value.absent(),
    this.shareText = const Value.absent(),
  })  : header = Value(header),
        sectionId = Value(sectionId),
        points = Value(points),
        sequence = Value(sequence);
  static Insertable<ProductBulletMultiple> custom({
    Expression<int>? id,
    Expression<String>? header,
    Expression<int>? sectionId,
    Expression<String>? headerDescription,
    Expression<String>? points,
    Expression<String>? disclaimer,
    Expression<int>? sequence,
    Expression<int>? isShare,
    Expression<String>? shareText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (header != null) 'header': header,
      if (sectionId != null) 'section_id': sectionId,
      if (headerDescription != null) 'header_description': headerDescription,
      if (points != null) 'points': points,
      if (disclaimer != null) 'disclaimer': disclaimer,
      if (sequence != null) 'sequence': sequence,
      if (isShare != null) 'is_share': isShare,
      if (shareText != null) 'share_text': shareText,
    });
  }

  LookupProductBulletlistMultipleCompanion copyWith({Value<int>? id, Value<String>? header, Value<int>? sectionId, Value<String?>? headerDescription, Value<String>? points, Value<String?>? disclaimer, Value<int>? sequence, Value<int?>? isShare, Value<String?>? shareText}) {
    return LookupProductBulletlistMultipleCompanion(
      id: id ?? this.id,
      header: header ?? this.header,
      sectionId: sectionId ?? this.sectionId,
      headerDescription: headerDescription ?? this.headerDescription,
      points: points ?? this.points,
      disclaimer: disclaimer ?? this.disclaimer,
      sequence: sequence ?? this.sequence,
      isShare: isShare ?? this.isShare,
      shareText: shareText ?? this.shareText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (header.present) {
      map['header'] = Variable<String>(header.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (headerDescription.present) {
      map['header_description'] = Variable<String>(headerDescription.value);
    }
    if (points.present) {
      map['points'] = Variable<String>(points.value);
    }
    if (disclaimer.present) {
      map['disclaimer'] = Variable<String>(disclaimer.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (isShare.present) {
      map['is_share'] = Variable<int>(isShare.value);
    }
    if (shareText.present) {
      map['share_text'] = Variable<String>(shareText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductBulletlistMultipleCompanion(')
          ..write('id: $id, ')
          ..write('header: $header, ')
          ..write('sectionId: $sectionId, ')
          ..write('headerDescription: $headerDescription, ')
          ..write('points: $points, ')
          ..write('disclaimer: $disclaimer, ')
          ..write('sequence: $sequence, ')
          ..write('isShare: $isShare, ')
          ..write('shareText: $shareText')
          ..write(')'))
        .toString();
  }
}

class LookupProductBulletlistMultiple extends Table with TableInfo<LookupProductBulletlistMultiple, ProductBulletMultiple> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductBulletlistMultiple(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _headerMeta = const VerificationMeta('header');
  late final GeneratedColumn<String> header = GeneratedColumn<String>('header', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sectionIdMeta = const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>('section_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _headerDescriptionMeta = const VerificationMeta('headerDescription');
  late final GeneratedColumn<String> headerDescription = GeneratedColumn<String>('header_description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _pointsMeta = const VerificationMeta('points');
  late final GeneratedColumn<String> points = GeneratedColumn<String>('points', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _disclaimerMeta = const VerificationMeta('disclaimer');
  late final GeneratedColumn<String> disclaimer = GeneratedColumn<String>('disclaimer', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isShareMeta = const VerificationMeta('isShare');
  late final GeneratedColumn<int> isShare = GeneratedColumn<int>('is_share', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareTextMeta = const VerificationMeta('shareText');
  late final GeneratedColumn<String> shareText = GeneratedColumn<String>('share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, header, sectionId, headerDescription, points, disclaimer, sequence, isShare, shareText];
  @override
  String get aliasedName => _alias ?? 'lookup_product_bulletlist_multiple';
  @override
  String get actualTableName => 'lookup_product_bulletlist_multiple';
  @override
  VerificationContext validateIntegrity(Insertable<ProductBulletMultiple> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('header')) {
      context.handle(_headerMeta, header.isAcceptableOrUnknown(data['header']!, _headerMeta));
    } else if (isInserting) {
      context.missing(_headerMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta, sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('header_description')) {
      context.handle(_headerDescriptionMeta, headerDescription.isAcceptableOrUnknown(data['header_description']!, _headerDescriptionMeta));
    }
    if (data.containsKey('points')) {
      context.handle(_pointsMeta, points.isAcceptableOrUnknown(data['points']!, _pointsMeta));
    } else if (isInserting) {
      context.missing(_pointsMeta);
    }
    if (data.containsKey('disclaimer')) {
      context.handle(_disclaimerMeta, disclaimer.isAcceptableOrUnknown(data['disclaimer']!, _disclaimerMeta));
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('is_share')) {
      context.handle(_isShareMeta, isShare.isAcceptableOrUnknown(data['is_share']!, _isShareMeta));
    }
    if (data.containsKey('share_text')) {
      context.handle(_shareTextMeta, shareText.isAcceptableOrUnknown(data['share_text']!, _shareTextMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductBulletMultiple map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductBulletMultiple(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      header: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}header'])!,
      sectionId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      headerDescription: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}header_description']),
      points: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}points'])!,
      disclaimer: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}disclaimer']),
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      shareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text']),
      isShare: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_share']),
    );
  }

  @override
  LookupProductBulletlistMultiple createAlias(String alias) {
    return LookupProductBulletlistMultiple(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['FOREIGN KEY (section_id) REFERENCES lookup_product_section(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductBulletlistCollateralCompanion extends UpdateCompanion<ProductBulletCollateral> {
  final Value<int> id;
  final Value<String?> bulletListHeader;
  final Value<int> sectionId;
  final Value<String?> bulletListPoints;
  final Value<String?> bulletListDisclaimer;
  final Value<String?> videoName;
  final Value<String?> videoDescription;
  final Value<String?> videoButtonName;
  final Value<String?> videoUrl;
  final Value<String?> videoThumbnailUrl;
  final Value<String?> onePagerButtonName;
  final Value<String?> onePagerHeader;
  final Value<String?> onePagerUrl;
  final Value<String?> brochureButtonName;
  final Value<String?> brochureLink;
  final Value<String?> shareBulletlistText;
  final Value<String?> shareOnepagerText;
  final Value<String?> shareVideoText;
  final Value<String?> shareBrochureText;
  final Value<int?> isRelatedCollateral;
  final Value<String?> relatedCollateralText;
  final Value<int> isVideo;
  final Value<int> isBullet;
  final Value<int> isOnePager;
  final Value<int> isBrochure;
  final Value<int> isSharingBulletList;
  final Value<int> isSharingOnePager;
  final Value<int> isSharingVideo;
  final Value<int> isSharingBrochure;
  const LookupProductBulletlistCollateralCompanion({
    this.id = const Value.absent(),
    this.bulletListHeader = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.bulletListPoints = const Value.absent(),
    this.bulletListDisclaimer = const Value.absent(),
    this.videoName = const Value.absent(),
    this.videoDescription = const Value.absent(),
    this.videoButtonName = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.videoThumbnailUrl = const Value.absent(),
    this.onePagerButtonName = const Value.absent(),
    this.onePagerHeader = const Value.absent(),
    this.onePagerUrl = const Value.absent(),
    this.brochureButtonName = const Value.absent(),
    this.brochureLink = const Value.absent(),
    this.shareBulletlistText = const Value.absent(),
    this.shareOnepagerText = const Value.absent(),
    this.shareVideoText = const Value.absent(),
    this.shareBrochureText = const Value.absent(),
    this.isRelatedCollateral = const Value.absent(),
    this.relatedCollateralText = const Value.absent(),
    this.isVideo = const Value.absent(),
    this.isBullet = const Value.absent(),
    this.isOnePager = const Value.absent(),
    this.isBrochure = const Value.absent(),
    this.isSharingBulletList = const Value.absent(),
    this.isSharingOnePager = const Value.absent(),
    this.isSharingVideo = const Value.absent(),
    this.isSharingBrochure = const Value.absent(),
  });
  LookupProductBulletlistCollateralCompanion.insert({
    this.id = const Value.absent(),
    this.bulletListHeader = const Value.absent(),
    required int sectionId,
    this.bulletListPoints = const Value.absent(),
    this.bulletListDisclaimer = const Value.absent(),
    this.videoName = const Value.absent(),
    this.videoDescription = const Value.absent(),
    this.videoButtonName = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.videoThumbnailUrl = const Value.absent(),
    this.onePagerButtonName = const Value.absent(),
    this.onePagerHeader = const Value.absent(),
    this.onePagerUrl = const Value.absent(),
    this.brochureButtonName = const Value.absent(),
    this.brochureLink = const Value.absent(),
    this.shareBulletlistText = const Value.absent(),
    this.shareOnepagerText = const Value.absent(),
    this.shareVideoText = const Value.absent(),
    this.shareBrochureText = const Value.absent(),
    this.isRelatedCollateral = const Value.absent(),
    this.relatedCollateralText = const Value.absent(),
    required int isVideo,
    required int isBullet,
    required int isOnePager,
    required int isBrochure,
    required int isSharingBulletList,
    required int isSharingOnePager,
    required int isSharingVideo,
    required int isSharingBrochure,
  })  : sectionId = Value(sectionId),
        isVideo = Value(isVideo),
        isBullet = Value(isBullet),
        isOnePager = Value(isOnePager),
        isBrochure = Value(isBrochure),
        isSharingBulletList = Value(isSharingBulletList),
        isSharingOnePager = Value(isSharingOnePager),
        isSharingVideo = Value(isSharingVideo),
        isSharingBrochure = Value(isSharingBrochure);
  static Insertable<ProductBulletCollateral> custom({
    Expression<int>? id,
    Expression<String>? bulletListHeader,
    Expression<int>? sectionId,
    Expression<String>? bulletListPoints,
    Expression<String>? bulletListDisclaimer,
    Expression<String>? videoName,
    Expression<String>? videoDescription,
    Expression<String>? videoButtonName,
    Expression<String>? videoUrl,
    Expression<String>? videoThumbnailUrl,
    Expression<String>? onePagerButtonName,
    Expression<String>? onePagerHeader,
    Expression<String>? onePagerUrl,
    Expression<String>? brochureButtonName,
    Expression<String>? brochureLink,
    Expression<String>? shareBulletlistText,
    Expression<String>? shareOnepagerText,
    Expression<String>? shareVideoText,
    Expression<String>? shareBrochureText,
    Expression<int>? isRelatedCollateral,
    Expression<String>? relatedCollateralText,
    Expression<int>? isVideo,
    Expression<int>? isBullet,
    Expression<int>? isOnePager,
    Expression<int>? isBrochure,
    Expression<int>? isSharingBulletList,
    Expression<int>? isSharingOnePager,
    Expression<int>? isSharingVideo,
    Expression<int>? isSharingBrochure,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bulletListHeader != null) 'bulletlist_header': bulletListHeader,
      if (sectionId != null) 'section_id': sectionId,
      if (bulletListPoints != null) 'bulletlist_points': bulletListPoints,
      if (bulletListDisclaimer != null) 'bulletlist_disclaimer': bulletListDisclaimer,
      if (videoName != null) 'video_name': videoName,
      if (videoDescription != null) 'video_description': videoDescription,
      if (videoButtonName != null) 'video_button_name': videoButtonName,
      if (videoUrl != null) 'video_url': videoUrl,
      if (videoThumbnailUrl != null) 'video_thumbnail_url': videoThumbnailUrl,
      if (onePagerButtonName != null) 'onepager_button_name': onePagerButtonName,
      if (onePagerHeader != null) 'onepager_header': onePagerHeader,
      if (onePagerUrl != null) 'onepager_url': onePagerUrl,
      if (brochureButtonName != null) 'brochure_button_name': brochureButtonName,
      if (brochureLink != null) 'brochure_link': brochureLink,
      if (shareBulletlistText != null) 'share_bulletlist_text': shareBulletlistText,
      if (shareOnepagerText != null) 'share_onepager_text': shareOnepagerText,
      if (shareVideoText != null) 'share_video_text': shareVideoText,
      if (shareBrochureText != null) 'share_brochure_text': shareBrochureText,
      if (isRelatedCollateral != null) 'is_related_collateral': isRelatedCollateral,
      if (relatedCollateralText != null) 'related_collateral_text': relatedCollateralText,
      if (isVideo != null) 'is_video': isVideo,
      if (isBullet != null) 'is_bullet': isBullet,
      if (isOnePager != null) 'is_onepager': isOnePager,
      if (isBrochure != null) 'is_brochure': isBrochure,
      if (isSharingBulletList != null) 'is_sharing_bulletlist': isSharingBulletList,
      if (isSharingOnePager != null) 'is_sharing_onepager': isSharingOnePager,
      if (isSharingVideo != null) 'is_sharing_video': isSharingVideo,
      if (isSharingBrochure != null) 'is_sharing_brochure': isSharingBrochure,
    });
  }

  LookupProductBulletlistCollateralCompanion copyWith({Value<int>? id, Value<String?>? bulletListHeader, Value<int>? sectionId, Value<String?>? bulletListPoints, Value<String?>? bulletListDisclaimer, Value<String?>? videoName, Value<String?>? videoDescription, Value<String?>? videoButtonName, Value<String?>? videoUrl, Value<String?>? videoThumbnailUrl, Value<String?>? onePagerButtonName, Value<String?>? onePagerHeader, Value<String?>? onePagerUrl, Value<String?>? brochureButtonName, Value<String?>? brochureLink, Value<String?>? shareBulletlistText, Value<String?>? shareOnepagerText, Value<String?>? shareVideoText, Value<String?>? shareBrochureText, Value<int?>? isRelatedCollateral, Value<String?>? relatedCollateralText, Value<int>? isVideo, Value<int>? isBullet, Value<int>? isOnePager, Value<int>? isBrochure, Value<int>? isSharingBulletList, Value<int>? isSharingOnePager, Value<int>? isSharingVideo, Value<int>? isSharingBrochure}) {
    return LookupProductBulletlistCollateralCompanion(
      id: id ?? this.id,
      bulletListHeader: bulletListHeader ?? this.bulletListHeader,
      sectionId: sectionId ?? this.sectionId,
      bulletListPoints: bulletListPoints ?? this.bulletListPoints,
      bulletListDisclaimer: bulletListDisclaimer ?? this.bulletListDisclaimer,
      videoName: videoName ?? this.videoName,
      videoDescription: videoDescription ?? this.videoDescription,
      videoButtonName: videoButtonName ?? this.videoButtonName,
      videoUrl: videoUrl ?? this.videoUrl,
      videoThumbnailUrl: videoThumbnailUrl ?? this.videoThumbnailUrl,
      onePagerButtonName: onePagerButtonName ?? this.onePagerButtonName,
      onePagerHeader: onePagerHeader ?? this.onePagerHeader,
      onePagerUrl: onePagerUrl ?? this.onePagerUrl,
      brochureButtonName: brochureButtonName ?? this.brochureButtonName,
      brochureLink: brochureLink ?? this.brochureLink,
      shareBulletlistText: shareBulletlistText ?? this.shareBulletlistText,
      shareOnepagerText: shareOnepagerText ?? this.shareOnepagerText,
      shareVideoText: shareVideoText ?? this.shareVideoText,
      shareBrochureText: shareBrochureText ?? this.shareBrochureText,
      isRelatedCollateral: isRelatedCollateral ?? this.isRelatedCollateral,
      relatedCollateralText: relatedCollateralText ?? this.relatedCollateralText,
      isVideo: isVideo ?? this.isVideo,
      isBullet: isBullet ?? this.isBullet,
      isOnePager: isOnePager ?? this.isOnePager,
      isBrochure: isBrochure ?? this.isBrochure,
      isSharingBulletList: isSharingBulletList ?? this.isSharingBulletList,
      isSharingOnePager: isSharingOnePager ?? this.isSharingOnePager,
      isSharingVideo: isSharingVideo ?? this.isSharingVideo,
      isSharingBrochure: isSharingBrochure ?? this.isSharingBrochure,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bulletListHeader.present) {
      map['bulletlist_header'] = Variable<String>(bulletListHeader.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (bulletListPoints.present) {
      map['bulletlist_points'] = Variable<String>(bulletListPoints.value);
    }
    if (bulletListDisclaimer.present) {
      map['bulletlist_disclaimer'] = Variable<String>(bulletListDisclaimer.value);
    }
    if (videoName.present) {
      map['video_name'] = Variable<String>(videoName.value);
    }
    if (videoDescription.present) {
      map['video_description'] = Variable<String>(videoDescription.value);
    }
    if (videoButtonName.present) {
      map['video_button_name'] = Variable<String>(videoButtonName.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (videoThumbnailUrl.present) {
      map['video_thumbnail_url'] = Variable<String>(videoThumbnailUrl.value);
    }
    if (onePagerButtonName.present) {
      map['onepager_button_name'] = Variable<String>(onePagerButtonName.value);
    }
    if (onePagerHeader.present) {
      map['onepager_header'] = Variable<String>(onePagerHeader.value);
    }
    if (onePagerUrl.present) {
      map['onepager_url'] = Variable<String>(onePagerUrl.value);
    }
    if (brochureButtonName.present) {
      map['brochure_button_name'] = Variable<String>(brochureButtonName.value);
    }
    if (brochureLink.present) {
      map['brochure_link'] = Variable<String>(brochureLink.value);
    }
    if (shareBulletlistText.present) {
      map['share_bulletlist_text'] = Variable<String>(shareBulletlistText.value);
    }
    if (shareOnepagerText.present) {
      map['share_onepager_text'] = Variable<String>(shareOnepagerText.value);
    }
    if (shareVideoText.present) {
      map['share_video_text'] = Variable<String>(shareVideoText.value);
    }
    if (shareBrochureText.present) {
      map['share_brochure_text'] = Variable<String>(shareBrochureText.value);
    }
    if (isRelatedCollateral.present) {
      map['is_related_collateral'] = Variable<int>(isRelatedCollateral.value);
    }
    if (relatedCollateralText.present) {
      map['related_collateral_text'] = Variable<String>(relatedCollateralText.value);
    }
    if (isVideo.present) {
      map['is_video'] = Variable<int>(isVideo.value);
    }
    if (isBullet.present) {
      map['is_bullet'] = Variable<int>(isBullet.value);
    }
    if (isOnePager.present) {
      map['is_onepager'] = Variable<int>(isOnePager.value);
    }
    if (isBrochure.present) {
      map['is_brochure'] = Variable<int>(isBrochure.value);
    }
    if (isSharingBulletList.present) {
      map['is_sharing_bulletlist'] = Variable<int>(isSharingBulletList.value);
    }
    if (isSharingOnePager.present) {
      map['is_sharing_onepager'] = Variable<int>(isSharingOnePager.value);
    }
    if (isSharingVideo.present) {
      map['is_sharing_video'] = Variable<int>(isSharingVideo.value);
    }
    if (isSharingBrochure.present) {
      map['is_sharing_brochure'] = Variable<int>(isSharingBrochure.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductBulletlistCollateralCompanion(')
          ..write('id: $id, ')
          ..write('bulletListHeader: $bulletListHeader, ')
          ..write('sectionId: $sectionId, ')
          ..write('bulletListPoints: $bulletListPoints, ')
          ..write('bulletListDisclaimer: $bulletListDisclaimer, ')
          ..write('videoName: $videoName, ')
          ..write('videoDescription: $videoDescription, ')
          ..write('videoButtonName: $videoButtonName, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('videoThumbnailUrl: $videoThumbnailUrl, ')
          ..write('onePagerButtonName: $onePagerButtonName, ')
          ..write('onePagerHeader: $onePagerHeader, ')
          ..write('onePagerUrl: $onePagerUrl, ')
          ..write('brochureButtonName: $brochureButtonName, ')
          ..write('brochureLink: $brochureLink, ')
          ..write('shareBulletlistText: $shareBulletlistText, ')
          ..write('shareOnepagerText: $shareOnepagerText, ')
          ..write('shareVideoText: $shareVideoText, ')
          ..write('shareBrochureText: $shareBrochureText, ')
          ..write('isRelatedCollateral: $isRelatedCollateral, ')
          ..write('relatedCollateralText: $relatedCollateralText, ')
          ..write('isVideo: $isVideo, ')
          ..write('isBullet: $isBullet, ')
          ..write('isOnePager: $isOnePager, ')
          ..write('isBrochure: $isBrochure, ')
          ..write('isSharingBulletList: $isSharingBulletList, ')
          ..write('isSharingOnePager: $isSharingOnePager, ')
          ..write('isSharingVideo: $isSharingVideo, ')
          ..write('isSharingBrochure: $isSharingBrochure')
          ..write(')'))
        .toString();
  }
}

class LookupProductBulletlistCollateral extends Table with TableInfo<LookupProductBulletlistCollateral, ProductBulletCollateral> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductBulletlistCollateral(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _bulletListHeaderMeta = const VerificationMeta('bulletListHeader');
  late final GeneratedColumn<String> bulletListHeader = GeneratedColumn<String>('bulletlist_header', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _sectionIdMeta = const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>('section_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _bulletListPointsMeta = const VerificationMeta('bulletListPoints');
  late final GeneratedColumn<String> bulletListPoints = GeneratedColumn<String>('bulletlist_points', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _bulletListDisclaimerMeta = const VerificationMeta('bulletListDisclaimer');
  late final GeneratedColumn<String> bulletListDisclaimer = GeneratedColumn<String>('bulletlist_disclaimer', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoNameMeta = const VerificationMeta('videoName');
  late final GeneratedColumn<String> videoName = GeneratedColumn<String>('video_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoDescriptionMeta = const VerificationMeta('videoDescription');
  late final GeneratedColumn<String> videoDescription = GeneratedColumn<String>('video_description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoButtonNameMeta = const VerificationMeta('videoButtonName');
  late final GeneratedColumn<String> videoButtonName = GeneratedColumn<String>('video_button_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoUrlMeta = const VerificationMeta('videoUrl');
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>('video_url', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoThumbnailUrlMeta = const VerificationMeta('videoThumbnailUrl');
  late final GeneratedColumn<String> videoThumbnailUrl = GeneratedColumn<String>('video_thumbnail_url', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _onePagerButtonNameMeta = const VerificationMeta('onePagerButtonName');
  late final GeneratedColumn<String> onePagerButtonName = GeneratedColumn<String>('onepager_button_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _onePagerHeaderMeta = const VerificationMeta('onePagerHeader');
  late final GeneratedColumn<String> onePagerHeader = GeneratedColumn<String>('onepager_header', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _onePagerUrlMeta = const VerificationMeta('onePagerUrl');
  late final GeneratedColumn<String> onePagerUrl = GeneratedColumn<String>('onepager_url', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _brochureButtonNameMeta = const VerificationMeta('brochureButtonName');
  late final GeneratedColumn<String> brochureButtonName = GeneratedColumn<String>('brochure_button_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _brochureLinkMeta = const VerificationMeta('brochureLink');
  late final GeneratedColumn<String> brochureLink = GeneratedColumn<String>('brochure_link', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareBulletlistTextMeta = const VerificationMeta('shareBulletlistText');
  late final GeneratedColumn<String> shareBulletlistText = GeneratedColumn<String>('share_bulletlist_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareOnepagerTextMeta = const VerificationMeta('shareOnepagerText');
  late final GeneratedColumn<String> shareOnepagerText = GeneratedColumn<String>('share_onepager_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareVideoTextMeta = const VerificationMeta('shareVideoText');
  late final GeneratedColumn<String> shareVideoText = GeneratedColumn<String>('share_video_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareBrochureTextMeta = const VerificationMeta('shareBrochureText');
  late final GeneratedColumn<String> shareBrochureText = GeneratedColumn<String>('share_brochure_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _isRelatedCollateralMeta = const VerificationMeta('isRelatedCollateral');
  late final GeneratedColumn<int> isRelatedCollateral = GeneratedColumn<int>('is_related_collateral', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _relatedCollateralTextMeta = const VerificationMeta('relatedCollateralText');
  late final GeneratedColumn<String> relatedCollateralText = GeneratedColumn<String>('related_collateral_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _isVideoMeta = const VerificationMeta('isVideo');
  late final GeneratedColumn<int> isVideo = GeneratedColumn<int>('is_video', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isBulletMeta = const VerificationMeta('isBullet');
  late final GeneratedColumn<int> isBullet = GeneratedColumn<int>('is_bullet', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isOnePagerMeta = const VerificationMeta('isOnePager');
  late final GeneratedColumn<int> isOnePager = GeneratedColumn<int>('is_onepager', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isBrochureMeta = const VerificationMeta('isBrochure');
  late final GeneratedColumn<int> isBrochure = GeneratedColumn<int>('is_brochure', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isSharingBulletListMeta = const VerificationMeta('isSharingBulletList');
  late final GeneratedColumn<int> isSharingBulletList = GeneratedColumn<int>('is_sharing_bulletlist', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isSharingOnePagerMeta = const VerificationMeta('isSharingOnePager');
  late final GeneratedColumn<int> isSharingOnePager = GeneratedColumn<int>('is_sharing_onepager', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isSharingVideoMeta = const VerificationMeta('isSharingVideo');
  late final GeneratedColumn<int> isSharingVideo = GeneratedColumn<int>('is_sharing_video', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _isSharingBrochureMeta = const VerificationMeta('isSharingBrochure');
  late final GeneratedColumn<int> isSharingBrochure = GeneratedColumn<int>('is_sharing_brochure', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, bulletListHeader, sectionId, bulletListPoints, bulletListDisclaimer, videoName, videoDescription, videoButtonName, videoUrl, videoThumbnailUrl, onePagerButtonName, onePagerHeader, onePagerUrl, brochureButtonName, brochureLink, shareBulletlistText, shareOnepagerText, shareVideoText, shareBrochureText, isRelatedCollateral, relatedCollateralText, isVideo, isBullet, isOnePager, isBrochure, isSharingBulletList, isSharingOnePager, isSharingVideo, isSharingBrochure];
  @override
  String get aliasedName => _alias ?? 'lookup_product_bulletlist_collateral';
  @override
  String get actualTableName => 'lookup_product_bulletlist_collateral';
  @override
  VerificationContext validateIntegrity(Insertable<ProductBulletCollateral> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bulletlist_header')) {
      context.handle(_bulletListHeaderMeta, bulletListHeader.isAcceptableOrUnknown(data['bulletlist_header']!, _bulletListHeaderMeta));
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta, sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('bulletlist_points')) {
      context.handle(_bulletListPointsMeta, bulletListPoints.isAcceptableOrUnknown(data['bulletlist_points']!, _bulletListPointsMeta));
    }
    if (data.containsKey('bulletlist_disclaimer')) {
      context.handle(_bulletListDisclaimerMeta, bulletListDisclaimer.isAcceptableOrUnknown(data['bulletlist_disclaimer']!, _bulletListDisclaimerMeta));
    }
    if (data.containsKey('video_name')) {
      context.handle(_videoNameMeta, videoName.isAcceptableOrUnknown(data['video_name']!, _videoNameMeta));
    }
    if (data.containsKey('video_description')) {
      context.handle(_videoDescriptionMeta, videoDescription.isAcceptableOrUnknown(data['video_description']!, _videoDescriptionMeta));
    }
    if (data.containsKey('video_button_name')) {
      context.handle(_videoButtonNameMeta, videoButtonName.isAcceptableOrUnknown(data['video_button_name']!, _videoButtonNameMeta));
    }
    if (data.containsKey('video_url')) {
      context.handle(_videoUrlMeta, videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta));
    }
    if (data.containsKey('video_thumbnail_url')) {
      context.handle(_videoThumbnailUrlMeta, videoThumbnailUrl.isAcceptableOrUnknown(data['video_thumbnail_url']!, _videoThumbnailUrlMeta));
    }
    if (data.containsKey('onepager_button_name')) {
      context.handle(_onePagerButtonNameMeta, onePagerButtonName.isAcceptableOrUnknown(data['onepager_button_name']!, _onePagerButtonNameMeta));
    }
    if (data.containsKey('onepager_header')) {
      context.handle(_onePagerHeaderMeta, onePagerHeader.isAcceptableOrUnknown(data['onepager_header']!, _onePagerHeaderMeta));
    }
    if (data.containsKey('onepager_url')) {
      context.handle(_onePagerUrlMeta, onePagerUrl.isAcceptableOrUnknown(data['onepager_url']!, _onePagerUrlMeta));
    }
    if (data.containsKey('brochure_button_name')) {
      context.handle(_brochureButtonNameMeta, brochureButtonName.isAcceptableOrUnknown(data['brochure_button_name']!, _brochureButtonNameMeta));
    }
    if (data.containsKey('brochure_link')) {
      context.handle(_brochureLinkMeta, brochureLink.isAcceptableOrUnknown(data['brochure_link']!, _brochureLinkMeta));
    }
    if (data.containsKey('share_bulletlist_text')) {
      context.handle(_shareBulletlistTextMeta, shareBulletlistText.isAcceptableOrUnknown(data['share_bulletlist_text']!, _shareBulletlistTextMeta));
    }
    if (data.containsKey('share_onepager_text')) {
      context.handle(_shareOnepagerTextMeta, shareOnepagerText.isAcceptableOrUnknown(data['share_onepager_text']!, _shareOnepagerTextMeta));
    }
    if (data.containsKey('share_video_text')) {
      context.handle(_shareVideoTextMeta, shareVideoText.isAcceptableOrUnknown(data['share_video_text']!, _shareVideoTextMeta));
    }
    if (data.containsKey('share_brochure_text')) {
      context.handle(_shareBrochureTextMeta, shareBrochureText.isAcceptableOrUnknown(data['share_brochure_text']!, _shareBrochureTextMeta));
    }
    if (data.containsKey('is_related_collateral')) {
      context.handle(_isRelatedCollateralMeta, isRelatedCollateral.isAcceptableOrUnknown(data['is_related_collateral']!, _isRelatedCollateralMeta));
    }
    if (data.containsKey('related_collateral_text')) {
      context.handle(_relatedCollateralTextMeta, relatedCollateralText.isAcceptableOrUnknown(data['related_collateral_text']!, _relatedCollateralTextMeta));
    }
    if (data.containsKey('is_video')) {
      context.handle(_isVideoMeta, isVideo.isAcceptableOrUnknown(data['is_video']!, _isVideoMeta));
    } else if (isInserting) {
      context.missing(_isVideoMeta);
    }
    if (data.containsKey('is_bullet')) {
      context.handle(_isBulletMeta, isBullet.isAcceptableOrUnknown(data['is_bullet']!, _isBulletMeta));
    } else if (isInserting) {
      context.missing(_isBulletMeta);
    }
    if (data.containsKey('is_onepager')) {
      context.handle(_isOnePagerMeta, isOnePager.isAcceptableOrUnknown(data['is_onepager']!, _isOnePagerMeta));
    } else if (isInserting) {
      context.missing(_isOnePagerMeta);
    }
    if (data.containsKey('is_brochure')) {
      context.handle(_isBrochureMeta, isBrochure.isAcceptableOrUnknown(data['is_brochure']!, _isBrochureMeta));
    } else if (isInserting) {
      context.missing(_isBrochureMeta);
    }
    if (data.containsKey('is_sharing_bulletlist')) {
      context.handle(_isSharingBulletListMeta, isSharingBulletList.isAcceptableOrUnknown(data['is_sharing_bulletlist']!, _isSharingBulletListMeta));
    } else if (isInserting) {
      context.missing(_isSharingBulletListMeta);
    }
    if (data.containsKey('is_sharing_onepager')) {
      context.handle(_isSharingOnePagerMeta, isSharingOnePager.isAcceptableOrUnknown(data['is_sharing_onepager']!, _isSharingOnePagerMeta));
    } else if (isInserting) {
      context.missing(_isSharingOnePagerMeta);
    }
    if (data.containsKey('is_sharing_video')) {
      context.handle(_isSharingVideoMeta, isSharingVideo.isAcceptableOrUnknown(data['is_sharing_video']!, _isSharingVideoMeta));
    } else if (isInserting) {
      context.missing(_isSharingVideoMeta);
    }
    if (data.containsKey('is_sharing_brochure')) {
      context.handle(_isSharingBrochureMeta, isSharingBrochure.isAcceptableOrUnknown(data['is_sharing_brochure']!, _isSharingBrochureMeta));
    } else if (isInserting) {
      context.missing(_isSharingBrochureMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductBulletCollateral map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductBulletCollateral(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sectionId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      isVideo: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_video'])!,
      isBullet: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_bullet'])!,
      isOnePager: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_onepager'])!,
      isBrochure: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_brochure'])!,
      bulletListHeader: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}bulletlist_header']),
      bulletListPoints: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}bulletlist_points']),
      bulletListDisclaimer: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}bulletlist_disclaimer']),
      videoName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_name']),
      videoDescription: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_description']),
      videoButtonName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_button_name']),
      videoUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_url']),
      videoThumbnailUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_thumbnail_url']),
      onePagerButtonName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}onepager_button_name']),
      onePagerHeader: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}onepager_header']),
      onePagerUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}onepager_url']),
      brochureButtonName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}brochure_button_name']),
      brochureLink: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}brochure_link']),
      isSharingBulletList: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_sharing_bulletlist'])!,
      isSharingOnePager: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_sharing_onepager'])!,
      isSharingVideo: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_sharing_video'])!,
      isSharingBrochure: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_sharing_brochure'])!,
      shareBulletlistText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_bulletlist_text']),
      isRelatedCollateral: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_related_collateral']),
      relatedCollateralText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}related_collateral_text']),
      shareBrochureText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_brochure_text']),
      shareOnepagerText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_onepager_text']),
      shareVideoText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_video_text']),
    );
  }

  @override
  LookupProductBulletlistCollateral createAlias(String alias) {
    return LookupProductBulletlistCollateral(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['FOREIGN KEY (section_id) REFERENCES lookup_product_section(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductFaqCompanion extends UpdateCompanion<ProductFAQ> {
  final Value<int> id;
  final Value<int> sectionId;
  final Value<String> question;
  final Value<int> sequence;
  final Value<String?> answer;
  final Value<String?> videoName;
  final Value<String?> videoDescription;
  final Value<String?> videoUrl;
  final Value<String?> videoThumbnailUrl;
  final Value<int?> isShare;
  final Value<String?> shareText;
  const LookupProductFaqCompanion({
    this.id = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.question = const Value.absent(),
    this.sequence = const Value.absent(),
    this.answer = const Value.absent(),
    this.videoName = const Value.absent(),
    this.videoDescription = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.videoThumbnailUrl = const Value.absent(),
    this.isShare = const Value.absent(),
    this.shareText = const Value.absent(),
  });
  LookupProductFaqCompanion.insert({
    this.id = const Value.absent(),
    required int sectionId,
    required String question,
    required int sequence,
    this.answer = const Value.absent(),
    this.videoName = const Value.absent(),
    this.videoDescription = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.videoThumbnailUrl = const Value.absent(),
    this.isShare = const Value.absent(),
    this.shareText = const Value.absent(),
  })  : sectionId = Value(sectionId),
        question = Value(question),
        sequence = Value(sequence);
  static Insertable<ProductFAQ> custom({
    Expression<int>? id,
    Expression<int>? sectionId,
    Expression<String>? question,
    Expression<int>? sequence,
    Expression<String>? answer,
    Expression<String>? videoName,
    Expression<String>? videoDescription,
    Expression<String>? videoUrl,
    Expression<String>? videoThumbnailUrl,
    Expression<int>? isShare,
    Expression<String>? shareText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sectionId != null) 'section_id': sectionId,
      if (question != null) 'question': question,
      if (sequence != null) 'sequence': sequence,
      if (answer != null) 'answer': answer,
      if (videoName != null) 'video_name': videoName,
      if (videoDescription != null) 'video_description': videoDescription,
      if (videoUrl != null) 'video_url': videoUrl,
      if (videoThumbnailUrl != null) 'video_thumbnail_url': videoThumbnailUrl,
      if (isShare != null) 'is_share': isShare,
      if (shareText != null) 'share_text': shareText,
    });
  }

  LookupProductFaqCompanion copyWith({Value<int>? id, Value<int>? sectionId, Value<String>? question, Value<int>? sequence, Value<String?>? answer, Value<String?>? videoName, Value<String?>? videoDescription, Value<String?>? videoUrl, Value<String?>? videoThumbnailUrl, Value<int?>? isShare, Value<String?>? shareText}) {
    return LookupProductFaqCompanion(
      id: id ?? this.id,
      sectionId: sectionId ?? this.sectionId,
      question: question ?? this.question,
      sequence: sequence ?? this.sequence,
      answer: answer ?? this.answer,
      videoName: videoName ?? this.videoName,
      videoDescription: videoDescription ?? this.videoDescription,
      videoUrl: videoUrl ?? this.videoUrl,
      videoThumbnailUrl: videoThumbnailUrl ?? this.videoThumbnailUrl,
      isShare: isShare ?? this.isShare,
      shareText: shareText ?? this.shareText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (question.present) {
      map['question'] = Variable<String>(question.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (answer.present) {
      map['answer'] = Variable<String>(answer.value);
    }
    if (videoName.present) {
      map['video_name'] = Variable<String>(videoName.value);
    }
    if (videoDescription.present) {
      map['video_description'] = Variable<String>(videoDescription.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (videoThumbnailUrl.present) {
      map['video_thumbnail_url'] = Variable<String>(videoThumbnailUrl.value);
    }
    if (isShare.present) {
      map['is_share'] = Variable<int>(isShare.value);
    }
    if (shareText.present) {
      map['share_text'] = Variable<String>(shareText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductFaqCompanion(')
          ..write('id: $id, ')
          ..write('sectionId: $sectionId, ')
          ..write('question: $question, ')
          ..write('sequence: $sequence, ')
          ..write('answer: $answer, ')
          ..write('videoName: $videoName, ')
          ..write('videoDescription: $videoDescription, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('videoThumbnailUrl: $videoThumbnailUrl, ')
          ..write('isShare: $isShare, ')
          ..write('shareText: $shareText')
          ..write(')'))
        .toString();
  }
}

class LookupProductFaq extends Table with TableInfo<LookupProductFaq, ProductFAQ> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductFaq(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL PRIMARY KEY');
  final VerificationMeta _sectionIdMeta = const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>('section_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _questionMeta = const VerificationMeta('question');
  late final GeneratedColumn<String> question = GeneratedColumn<String>('question', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _answerMeta = const VerificationMeta('answer');
  late final GeneratedColumn<String> answer = GeneratedColumn<String>('answer', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoNameMeta = const VerificationMeta('videoName');
  late final GeneratedColumn<String> videoName = GeneratedColumn<String>('video_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoDescriptionMeta = const VerificationMeta('videoDescription');
  late final GeneratedColumn<String> videoDescription = GeneratedColumn<String>('video_description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoUrlMeta = const VerificationMeta('videoUrl');
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>('video_url', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _videoThumbnailUrlMeta = const VerificationMeta('videoThumbnailUrl');
  late final GeneratedColumn<String> videoThumbnailUrl = GeneratedColumn<String>('video_thumbnail_url', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _isShareMeta = const VerificationMeta('isShare');
  late final GeneratedColumn<int> isShare = GeneratedColumn<int>('is_share', aliasedName, true, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shareTextMeta = const VerificationMeta('shareText');
  late final GeneratedColumn<String> shareText = GeneratedColumn<String>('share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, sectionId, question, sequence, answer, videoName, videoDescription, videoUrl, videoThumbnailUrl, isShare, shareText];
  @override
  String get aliasedName => _alias ?? 'lookup_product_faq';
  @override
  String get actualTableName => 'lookup_product_faq';
  @override
  VerificationContext validateIntegrity(Insertable<ProductFAQ> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta, sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('question')) {
      context.handle(_questionMeta, question.isAcceptableOrUnknown(data['question']!, _questionMeta));
    } else if (isInserting) {
      context.missing(_questionMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('answer')) {
      context.handle(_answerMeta, answer.isAcceptableOrUnknown(data['answer']!, _answerMeta));
    }
    if (data.containsKey('video_name')) {
      context.handle(_videoNameMeta, videoName.isAcceptableOrUnknown(data['video_name']!, _videoNameMeta));
    }
    if (data.containsKey('video_description')) {
      context.handle(_videoDescriptionMeta, videoDescription.isAcceptableOrUnknown(data['video_description']!, _videoDescriptionMeta));
    }
    if (data.containsKey('video_url')) {
      context.handle(_videoUrlMeta, videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta));
    }
    if (data.containsKey('video_thumbnail_url')) {
      context.handle(_videoThumbnailUrlMeta, videoThumbnailUrl.isAcceptableOrUnknown(data['video_thumbnail_url']!, _videoThumbnailUrlMeta));
    }
    if (data.containsKey('is_share')) {
      context.handle(_isShareMeta, isShare.isAcceptableOrUnknown(data['is_share']!, _isShareMeta));
    }
    if (data.containsKey('share_text')) {
      context.handle(_shareTextMeta, shareText.isAcceptableOrUnknown(data['share_text']!, _shareTextMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductFAQ map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductFAQ(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      sectionId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      question: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}question'])!,
      answer: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}answer']),
      videoName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_name']),
      videoDescription: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_description']),
      videoUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_url']),
      videoThumbnailUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_thumbnail_url']),
      shareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text']),
      isShare: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}is_share']),
    );
  }

  @override
  LookupProductFaq createAlias(String alias) {
    return LookupProductFaq(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['FOREIGN KEY (section_id) REFERENCES lookup_product_section(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductBenefitCategory extends Table
    with TableInfo<LookupProductBenefitCategory, ProductBenefitCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductBenefitCategory(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _descriptionMeta =
  const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _sectionIdMeta =
  const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>(
      'section_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _benefitsHeaderMeta =
  const VerificationMeta('benefitsHeader');
  late final GeneratedColumn<String> benefitsHeader = GeneratedColumn<String>(
      'benefits_header', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _benefitsRowHeaderMeta =
  const VerificationMeta('benefitsRowHeader');
  late final GeneratedColumn<String> benefitsRowHeader =
  GeneratedColumn<String>('benefits_row_header', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _disclaimerMeta =
  const VerificationMeta('disclaimer');
  late final GeneratedColumn<String> disclaimer = GeneratedColumn<String>(
      'disclaimer', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _parametersListMeta =
  const VerificationMeta('parametersList');
  late final GeneratedColumn<String> parametersList = GeneratedColumn<String>(
      'parameter_list', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _sequenceMeta =
  const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
      'sequence', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _isShareMeta =
  const VerificationMeta('isShare');
  late final GeneratedColumn<int> isShare = GeneratedColumn<int>(
      'is_share', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _shareTextMeta =
  const VerificationMeta('shareText');
  late final GeneratedColumn<String> shareText = GeneratedColumn<String>(
      'share_text', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _parameterHeaderMeta =
  const VerificationMeta('parameterHeader');
  late final GeneratedColumn<String> parameterHeader = GeneratedColumn<String>(
      'parameter_header', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    sectionId,
    benefitsHeader,
    benefitsRowHeader,
    disclaimer,
    parametersList,
    sequence,
    isShare,
    shareText,
    parameterHeader
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lookup_product_benefit_category';
  @override
  VerificationContext validateIntegrity(
      Insertable<ProductBenefitCategory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta,
          sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('benefits_header')) {
      context.handle(
          _benefitsHeaderMeta,
          benefitsHeader.isAcceptableOrUnknown(
              data['benefits_header']!, _benefitsHeaderMeta));
    } else if (isInserting) {
      context.missing(_benefitsHeaderMeta);
    }
    if (data.containsKey('benefits_row_header')) {
      context.handle(
          _benefitsRowHeaderMeta,
          benefitsRowHeader.isAcceptableOrUnknown(
              data['benefits_row_header']!, _benefitsRowHeaderMeta));
    } else if (isInserting) {
      context.missing(_benefitsRowHeaderMeta);
    }
    if (data.containsKey('disclaimer')) {
      context.handle(
          _disclaimerMeta,
          disclaimer.isAcceptableOrUnknown(
              data['disclaimer']!, _disclaimerMeta));
    }
    if (data.containsKey('parameter_list')) {
      context.handle(
          _parametersListMeta,
          parametersList.isAcceptableOrUnknown(
              data['parameter_list']!, _parametersListMeta));
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta,
          sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('is_share')) {
      context.handle(_isShareMeta,
          isShare.isAcceptableOrUnknown(data['is_share']!, _isShareMeta));
    }
    if (data.containsKey('share_text')) {
      context.handle(_shareTextMeta,
          shareText.isAcceptableOrUnknown(data['share_text']!, _shareTextMeta));
    }
    if (data.containsKey('parameter_header')) {
      context.handle(
          _parameterHeaderMeta,
          parameterHeader.isAcceptableOrUnknown(
              data['parameter_header']!, _parameterHeaderMeta));
    } else if (isInserting) {
      context.missing(_parameterHeaderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductBenefitCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductBenefitCategory(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      sectionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      benefitsHeader: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}benefits_header'])!,
      benefitsRowHeader: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}benefits_row_header'])!,
      disclaimer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}disclaimer']),
      parametersList: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parameter_list']),
      sequence: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      parameterHeader: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}parameter_header'])!,
      shareText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}share_text']),
      isShare: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_share']),
    );
  }

  @override
  LookupProductBenefitCategory createAlias(String alias) {
    return LookupProductBenefitCategory(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['FOREIGN KEY(section_id)REFERENCES lookup_product_section(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductBenefitCategoryCompanion
    extends UpdateCompanion<ProductBenefitCategory> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> sectionId;
  final Value<String> benefitsHeader;
  final Value<String> benefitsRowHeader;
  final Value<String?> disclaimer;
  final Value<String?> parametersList;
  final Value<int> sequence;
  final Value<int?> isShare;
  final Value<String?> shareText;
  final Value<String> parameterHeader;
  const LookupProductBenefitCategoryCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.benefitsHeader = const Value.absent(),
    this.benefitsRowHeader = const Value.absent(),
    this.disclaimer = const Value.absent(),
    this.parametersList = const Value.absent(),
    this.sequence = const Value.absent(),
    this.isShare = const Value.absent(),
    this.shareText = const Value.absent(),
    this.parameterHeader = const Value.absent(),
  });
  LookupProductBenefitCategoryCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required int sectionId,
    required String benefitsHeader,
    required String benefitsRowHeader,
    this.disclaimer = const Value.absent(),
    this.parametersList = const Value.absent(),
    required int sequence,
    this.isShare = const Value.absent(),
    this.shareText = const Value.absent(),
    required String parameterHeader,
  })  : name = Value(name),
        sectionId = Value(sectionId),
        benefitsHeader = Value(benefitsHeader),
        benefitsRowHeader = Value(benefitsRowHeader),
        sequence = Value(sequence),
        parameterHeader = Value(parameterHeader);
  static Insertable<ProductBenefitCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? sectionId,
    Expression<String>? benefitsHeader,
    Expression<String>? benefitsRowHeader,
    Expression<String>? disclaimer,
    Expression<String>? parametersList,
    Expression<int>? sequence,
    Expression<int>? isShare,
    Expression<String>? shareText,
    Expression<String>? parameterHeader,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (sectionId != null) 'section_id': sectionId,
      if (benefitsHeader != null) 'benefits_header': benefitsHeader,
      if (benefitsRowHeader != null) 'benefits_row_header': benefitsRowHeader,
      if (disclaimer != null) 'disclaimer': disclaimer,
      if (parametersList != null) 'parameter_list': parametersList,
      if (sequence != null) 'sequence': sequence,
      if (isShare != null) 'is_share': isShare,
      if (shareText != null) 'share_text': shareText,
      if (parameterHeader != null) 'parameter_header': parameterHeader,
    });
  }

  LookupProductBenefitCategoryCompanion copyWith(
      {Value<int>? id,
        Value<String>? name,
        Value<String?>? description,
        Value<int>? sectionId,
        Value<String>? benefitsHeader,
        Value<String>? benefitsRowHeader,
        Value<String?>? disclaimer,
        Value<String?>? parametersList,
        Value<int>? sequence,
        Value<int?>? isShare,
        Value<String?>? shareText,
        Value<String>? parameterHeader}) {
    return LookupProductBenefitCategoryCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      sectionId: sectionId ?? this.sectionId,
      benefitsHeader: benefitsHeader ?? this.benefitsHeader,
      benefitsRowHeader: benefitsRowHeader ?? this.benefitsRowHeader,
      disclaimer: disclaimer ?? this.disclaimer,
      parametersList: parametersList ?? this.parametersList,
      sequence: sequence ?? this.sequence,
      isShare: isShare ?? this.isShare,
      shareText: shareText ?? this.shareText,
      parameterHeader: parameterHeader ?? this.parameterHeader,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (benefitsHeader.present) {
      map['benefits_header'] = Variable<String>(benefitsHeader.value);
    }
    if (benefitsRowHeader.present) {
      map['benefits_row_header'] = Variable<String>(benefitsRowHeader.value);
    }
    if (disclaimer.present) {
      map['disclaimer'] = Variable<String>(disclaimer.value);
    }
    if (parametersList.present) {
      map['parameter_list'] = Variable<String>(parametersList.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (isShare.present) {
      map['is_share'] = Variable<int>(isShare.value);
    }
    if (shareText.present) {
      map['share_text'] = Variable<String>(shareText.value);
    }
    if (parameterHeader.present) {
      map['parameter_header'] = Variable<String>(parameterHeader.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductBenefitCategoryCompanion(')
      ..write('id: $id, ')
      ..write('name: $name, ')
      ..write('description: $description, ')
      ..write('sectionId: $sectionId, ')
      ..write('benefitsHeader: $benefitsHeader, ')
      ..write('benefitsRowHeader: $benefitsRowHeader, ')
      ..write('disclaimer: $disclaimer, ')
      ..write('parametersList: $parametersList, ')
      ..write('sequence: $sequence, ')
      ..write('isShare: $isShare, ')
      ..write('shareText: $shareText, ')
      ..write('parameterHeader: $parameterHeader')
      ..write(')'))
        .toString();
  }
}

class LookupProductBenefit extends Table
    with TableInfo<LookupProductBenefit, ProductBenefit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LookupProductBenefit(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _benefitCategoryIdMeta =
  const VerificationMeta('benefitCategoryId');
  late final GeneratedColumn<int> benefitCategoryId = GeneratedColumn<int>(
      'benefit_category_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _sectionIdMeta =
  const VerificationMeta('sectionId');
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>(
      'section_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _sequenceMeta =
  const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
      'sequence', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _parameterValuesListMeta =
  const VerificationMeta('parameterValuesList');
  late final GeneratedColumn<String> parameterValuesList =
  GeneratedColumn<String>('parameter_values_list', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns =>
      [id, benefitCategoryId, sectionId, name, sequence, parameterValuesList];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lookup_product_benefit';
  @override
  VerificationContext validateIntegrity(Insertable<ProductBenefit> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('benefit_category_id')) {
      context.handle(
          _benefitCategoryIdMeta,
          benefitCategoryId.isAcceptableOrUnknown(
              data['benefit_category_id']!, _benefitCategoryIdMeta));
    } else if (isInserting) {
      context.missing(_benefitCategoryIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(_sectionIdMeta,
          sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta));
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta,
          sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('parameter_values_list')) {
      context.handle(
          _parameterValuesListMeta,
          parameterValuesList.isAcceptableOrUnknown(
              data['parameter_values_list']!, _parameterValuesListMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductBenefit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductBenefit(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      benefitCategoryId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}benefit_category_id'])!,
      sectionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}section_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sequence: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      parameterValuesList: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}parameter_values_list']),
    );
  }

  @override
  LookupProductBenefit createAlias(String alias) {
    return LookupProductBenefit(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY(section_id)REFERENCES lookup_product_section(id)',
    'FOREIGN KEY(benefit_category_id)REFERENCES lookup_product_benefit_category(id)'
  ];
  @override
  bool get dontWriteConstraints => true;
}

class LookupProductBenefitCompanion extends UpdateCompanion<ProductBenefit> {
  final Value<int> id;
  final Value<int> benefitCategoryId;
  final Value<int> sectionId;
  final Value<String> name;
  final Value<int> sequence;
  final Value<String?> parameterValuesList;
  const LookupProductBenefitCompanion({
    this.id = const Value.absent(),
    this.benefitCategoryId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.name = const Value.absent(),
    this.sequence = const Value.absent(),
    this.parameterValuesList = const Value.absent(),
  });
  LookupProductBenefitCompanion.insert({
    this.id = const Value.absent(),
    required int benefitCategoryId,
    required int sectionId,
    required String name,
    required int sequence,
    this.parameterValuesList = const Value.absent(),
  })  : benefitCategoryId = Value(benefitCategoryId),
        sectionId = Value(sectionId),
        name = Value(name),
        sequence = Value(sequence);
  static Insertable<ProductBenefit> custom({
    Expression<int>? id,
    Expression<int>? benefitCategoryId,
    Expression<int>? sectionId,
    Expression<String>? name,
    Expression<int>? sequence,
    Expression<String>? parameterValuesList,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (benefitCategoryId != null) 'benefit_category_id': benefitCategoryId,
      if (sectionId != null) 'section_id': sectionId,
      if (name != null) 'name': name,
      if (sequence != null) 'sequence': sequence,
      if (parameterValuesList != null)
        'parameter_values_list': parameterValuesList,
    });
  }

  LookupProductBenefitCompanion copyWith(
      {Value<int>? id,
        Value<int>? benefitCategoryId,
        Value<int>? sectionId,
        Value<String>? name,
        Value<int>? sequence,
        Value<String?>? parameterValuesList}) {
    return LookupProductBenefitCompanion(
      id: id ?? this.id,
      benefitCategoryId: benefitCategoryId ?? this.benefitCategoryId,
      sectionId: sectionId ?? this.sectionId,
      name: name ?? this.name,
      sequence: sequence ?? this.sequence,
      parameterValuesList: parameterValuesList ?? this.parameterValuesList,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (benefitCategoryId.present) {
      map['benefit_category_id'] = Variable<int>(benefitCategoryId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (parameterValuesList.present) {
      map['parameter_values_list'] =
          Variable<String>(parameterValuesList.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupProductBenefitCompanion(')
      ..write('id: $id, ')
      ..write('benefitCategoryId: $benefitCategoryId, ')
      ..write('sectionId: $sectionId, ')
      ..write('name: $name, ')
      ..write('sequence: $sequence, ')
      ..write('parameterValuesList: $parameterValuesList')
      ..write(')'))
        .toString();
  }
}

class MetaDirectoriesCompanion extends UpdateCompanion<Directory> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> thumbnailUrl;
  final Value<String> thumbnailMd5Hash;
  final Value<int> imageVersion;
  final Value<int> displayTypeId;
  final Value<int> confidential;
  final Value<int> screenshot;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaDirectoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.thumbnailMd5Hash = const Value.absent(),
    this.imageVersion = const Value.absent(),
    this.displayTypeId = const Value.absent(),
    this.confidential = const Value.absent(),
    this.screenshot = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaDirectoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required String thumbnailUrl,
    required String thumbnailMd5Hash,
    required int imageVersion,
    required int displayTypeId,
    required int confidential,
    required int screenshot,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        thumbnailUrl = Value(thumbnailUrl),
        thumbnailMd5Hash = Value(thumbnailMd5Hash),
        imageVersion = Value(imageVersion),
        displayTypeId = Value(displayTypeId),
        confidential = Value(confidential),
        screenshot = Value(screenshot),
        createdAt = Value(createdAt);
  static Insertable<Directory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? thumbnailUrl,
    Expression<String>? thumbnailMd5Hash,
    Expression<int>? imageVersion,
    Expression<int>? displayTypeId,
    Expression<int>? confidential,
    Expression<int>? screenshot,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (thumbnailMd5Hash != null) 'thumbnail_md5_hash': thumbnailMd5Hash,
      if (imageVersion != null) 'image_version': imageVersion,
      if (displayTypeId != null) 'display_type_id': displayTypeId,
      if (confidential != null) 'confidential': confidential,
      if (screenshot != null) 'screenshot': screenshot,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaDirectoriesCompanion copyWith({Value<int>? id, Value<String>? name, Value<String?>? description, Value<String>? thumbnailUrl, Value<String>? thumbnailMd5Hash, Value<int>? imageVersion, Value<int>? displayTypeId, Value<int>? confidential, Value<int>? screenshot, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaDirectoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      thumbnailMd5Hash: thumbnailMd5Hash ?? this.thumbnailMd5Hash,
      imageVersion: imageVersion ?? this.imageVersion,
      displayTypeId: displayTypeId ?? this.displayTypeId,
      confidential: confidential ?? this.confidential,
      screenshot: screenshot ?? this.screenshot,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (thumbnailMd5Hash.present) {
      map['thumbnail_md5_hash'] = Variable<String>(thumbnailMd5Hash.value);
    }
    if (imageVersion.present) {
      map['image_version'] = Variable<int>(imageVersion.value);
    }
    if (displayTypeId.present) {
      map['display_type_id'] = Variable<int>(displayTypeId.value);
    }
    if (confidential.present) {
      map['confidential'] = Variable<int>(confidential.value);
    }
    if (screenshot.present) {
      map['screenshot'] = Variable<int>(screenshot.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaDirectoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('thumbnailMd5Hash: $thumbnailMd5Hash, ')
          ..write('imageVersion: $imageVersion, ')
          ..write('displayTypeId: $displayTypeId, ')
          ..write('confidential: $confidential, ')
          ..write('screenshot: $screenshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaDirectories extends Table with TableInfo<MetaDirectories, Directory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaDirectories(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _descriptionMeta = const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>('description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _thumbnailUrlMeta = const VerificationMeta('thumbnailUrl');
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>('thumbnail_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _thumbnailMd5HashMeta = const VerificationMeta('thumbnailMd5Hash');
  late final GeneratedColumn<String> thumbnailMd5Hash = GeneratedColumn<String>('thumbnail_md5_hash', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageVersionMeta = const VerificationMeta('imageVersion');
  late final GeneratedColumn<int> imageVersion = GeneratedColumn<int>('image_version', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _displayTypeIdMeta = const VerificationMeta('displayTypeId');
  late final GeneratedColumn<int> displayTypeId = GeneratedColumn<int>('display_type_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _confidentialMeta = const VerificationMeta('confidential');
  late final GeneratedColumn<int> confidential = GeneratedColumn<int>('confidential', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _screenshotMeta = const VerificationMeta('screenshot');
  late final GeneratedColumn<int> screenshot = GeneratedColumn<int>('screenshot', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, description, thumbnailUrl, thumbnailMd5Hash, imageVersion, displayTypeId, confidential, screenshot, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_directories';
  @override
  String get actualTableName => 'meta_directories';
  @override
  VerificationContext validateIntegrity(Insertable<Directory> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(_descriptionMeta, description.isAcceptableOrUnknown(data['description']!, _descriptionMeta));
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(_thumbnailUrlMeta, thumbnailUrl.isAcceptableOrUnknown(data['thumbnail_url']!, _thumbnailUrlMeta));
    } else if (isInserting) {
      context.missing(_thumbnailUrlMeta);
    }
    if (data.containsKey('thumbnail_md5_hash')) {
      context.handle(_thumbnailMd5HashMeta, thumbnailMd5Hash.isAcceptableOrUnknown(data['thumbnail_md5_hash']!, _thumbnailMd5HashMeta));
    } else if (isInserting) {
      context.missing(_thumbnailMd5HashMeta);
    }
    if (data.containsKey('image_version')) {
      context.handle(_imageVersionMeta, imageVersion.isAcceptableOrUnknown(data['image_version']!, _imageVersionMeta));
    } else if (isInserting) {
      context.missing(_imageVersionMeta);
    }
    if (data.containsKey('display_type_id')) {
      context.handle(_displayTypeIdMeta, displayTypeId.isAcceptableOrUnknown(data['display_type_id']!, _displayTypeIdMeta));
    } else if (isInserting) {
      context.missing(_displayTypeIdMeta);
    }
    if (data.containsKey('confidential')) {
      context.handle(_confidentialMeta, confidential.isAcceptableOrUnknown(data['confidential']!, _confidentialMeta));
    } else if (isInserting) {
      context.missing(_confidentialMeta);
    }
    if (data.containsKey('screenshot')) {
      context.handle(_screenshotMeta, screenshot.isAcceptableOrUnknown(data['screenshot']!, _screenshotMeta));
    } else if (isInserting) {
      context.missing(_screenshotMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Directory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Directory(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}description']),
      thumbnailUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_url'])!,
      thumbnailMd5Hash: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_md5_hash'])!,
      imageVersion: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}image_version'])!,
      displayTypeId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}display_type_id'])!,
      confidential: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}confidential'])!,
      screenshot: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}screenshot'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaDirectories createAlias(String alias) {
    return MetaDirectories(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaPostersCompanion extends UpdateCompanion<Poster> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> shareText;
  final Value<String> description;
  final Value<String?> regName;
  final Value<String?> regShareText;
  final Value<String?> regDescription;
  final Value<String> thumbnailUrl;
  final Value<String> imageUrl;
  final Value<String> imageMd5Hash;
  final Value<int> imageVersion;
  final Value<int> languageId;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<String> version;
  final Value<String> posterMeta;
  const MetaPostersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.shareText = const Value.absent(),
    this.description = const Value.absent(),
    this.regName = const Value.absent(),
    this.regShareText = const Value.absent(),
    this.regDescription = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.imageMd5Hash = const Value.absent(),
    this.imageVersion = const Value.absent(),
    this.languageId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.posterMeta = const Value.absent(),
  });
  MetaPostersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.shareText = const Value.absent(),
    required String description,
    this.regName = const Value.absent(),
    this.regShareText = const Value.absent(),
    this.regDescription = const Value.absent(),
    required String thumbnailUrl,
    required String imageUrl,
    required String imageMd5Hash,
    required int imageVersion,
    required int languageId,
    required String createdAt,
    this.updatedAt = const Value.absent(),
    required String version,
    required String posterMeta,
  })  : name = Value(name),
        description = Value(description),
        thumbnailUrl = Value(thumbnailUrl),
        imageUrl = Value(imageUrl),
        imageMd5Hash = Value(imageMd5Hash),
        imageVersion = Value(imageVersion),
        languageId = Value(languageId),
        createdAt = Value(createdAt),
        version = Value(version),
        posterMeta = Value(posterMeta);
  static Insertable<Poster> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? shareText,
    Expression<String>? description,
    Expression<String>? regName,
    Expression<String>? regShareText,
    Expression<String>? regDescription,
    Expression<String>? thumbnailUrl,
    Expression<String>? imageUrl,
    Expression<String>? imageMd5Hash,
    Expression<int>? imageVersion,
    Expression<int>? languageId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? version,
    Expression<String>? posterMeta,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (shareText != null) 'share_text': shareText,
      if (description != null) 'description': description,
      if (regName != null) 'reg_name': regName,
      if (regShareText != null) 'reg_share_text': regShareText,
      if (regDescription != null) 'reg_description': regDescription,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (imageUrl != null) 'image_url': imageUrl,
      if (imageMd5Hash != null) 'image_md5_hash': imageMd5Hash,
      if (imageVersion != null) 'image_version': imageVersion,
      if (languageId != null) 'language_id': languageId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (version != null) 'version': version,
      if (posterMeta != null) 'json_v2': posterMeta,
    });
  }

  MetaPostersCompanion copyWith({Value<int>? id, Value<String>? name, Value<String?>? shareText, Value<String>? description, Value<String?>? regName, Value<String?>? regShareText, Value<String?>? regDescription, Value<String>? thumbnailUrl, Value<String>? imageUrl, Value<String>? imageMd5Hash, Value<int>? imageVersion, Value<int>? languageId, Value<String>? createdAt, Value<String?>? updatedAt, Value<String>? version, Value<String>? posterMeta}) {
    return MetaPostersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      shareText: shareText ?? this.shareText,
      description: description ?? this.description,
      regName: regName ?? this.regName,
      regShareText: regShareText ?? this.regShareText,
      regDescription: regDescription ?? this.regDescription,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      imageMd5Hash: imageMd5Hash ?? this.imageMd5Hash,
      imageVersion: imageVersion ?? this.imageVersion,
      languageId: languageId ?? this.languageId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      posterMeta: posterMeta ?? this.posterMeta,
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
    if (shareText.present) {
      map['share_text'] = Variable<String>(shareText.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (regName.present) {
      map['reg_name'] = Variable<String>(regName.value);
    }
    if (regShareText.present) {
      map['reg_share_text'] = Variable<String>(regShareText.value);
    }
    if (regDescription.present) {
      map['reg_description'] = Variable<String>(regDescription.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (imageMd5Hash.present) {
      map['image_md5_hash'] = Variable<String>(imageMd5Hash.value);
    }
    if (imageVersion.present) {
      map['image_version'] = Variable<int>(imageVersion.value);
    }
    if (languageId.present) {
      map['language_id'] = Variable<int>(languageId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (posterMeta.present) {
      map['json_v2'] = Variable<String>(posterMeta.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaPostersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shareText: $shareText, ')
          ..write('description: $description, ')
          ..write('regName: $regName, ')
          ..write('regShareText: $regShareText, ')
          ..write('regDescription: $regDescription, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('imageMd5Hash: $imageMd5Hash, ')
          ..write('imageVersion: $imageVersion, ')
          ..write('languageId: $languageId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version, ')
          ..write('posterMeta: $posterMeta')
          ..write(')'))
        .toString();
  }
}

class MetaPosters extends Table with TableInfo<MetaPosters, Poster> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaPosters(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _shareTextMeta = const VerificationMeta('shareText');
  late final GeneratedColumn<String> shareText = GeneratedColumn<String>('share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _descriptionMeta = const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>('description', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _regNameMeta = const VerificationMeta('regName');
  late final GeneratedColumn<String> regName = GeneratedColumn<String>('reg_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regShareTextMeta = const VerificationMeta('regShareText');
  late final GeneratedColumn<String> regShareText = GeneratedColumn<String>('reg_share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regDescriptionMeta = const VerificationMeta('regDescription');
  late final GeneratedColumn<String> regDescription = GeneratedColumn<String>('reg_description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _thumbnailUrlMeta = const VerificationMeta('thumbnailUrl');
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>('thumbnail_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageUrlMeta = const VerificationMeta('imageUrl');
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>('image_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageMd5HashMeta = const VerificationMeta('imageMd5Hash');
  late final GeneratedColumn<String> imageMd5Hash = GeneratedColumn<String>('image_md5_hash', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageVersionMeta = const VerificationMeta('imageVersion');
  late final GeneratedColumn<int> imageVersion = GeneratedColumn<int>('image_version', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _languageIdMeta = const VerificationMeta('languageId');
  late final GeneratedColumn<int> languageId = GeneratedColumn<int>('language_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _versionMeta = const VerificationMeta('version');
  late final GeneratedColumn<String> version = GeneratedColumn<String>('version', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: '');
  final VerificationMeta _posterMetaMeta = const VerificationMeta('posterMeta');
  late final GeneratedColumn<String> posterMeta = GeneratedColumn<String>('json_v2', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, shareText, description, regName, regShareText, regDescription, thumbnailUrl, imageUrl, imageMd5Hash, imageVersion, languageId, createdAt, updatedAt, version, posterMeta];
  @override
  String get aliasedName => _alias ?? 'meta_posters';
  @override
  String get actualTableName => 'meta_posters';
  @override
  VerificationContext validateIntegrity(Insertable<Poster> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('share_text')) {
      context.handle(_shareTextMeta, shareText.isAcceptableOrUnknown(data['share_text']!, _shareTextMeta));
    }
    if (data.containsKey('description')) {
      context.handle(_descriptionMeta, description.isAcceptableOrUnknown(data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('reg_name')) {
      context.handle(_regNameMeta, regName.isAcceptableOrUnknown(data['reg_name']!, _regNameMeta));
    }
    if (data.containsKey('reg_share_text')) {
      context.handle(_regShareTextMeta, regShareText.isAcceptableOrUnknown(data['reg_share_text']!, _regShareTextMeta));
    }
    if (data.containsKey('reg_description')) {
      context.handle(_regDescriptionMeta, regDescription.isAcceptableOrUnknown(data['reg_description']!, _regDescriptionMeta));
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(_thumbnailUrlMeta, thumbnailUrl.isAcceptableOrUnknown(data['thumbnail_url']!, _thumbnailUrlMeta));
    } else if (isInserting) {
      context.missing(_thumbnailUrlMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta, imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('image_md5_hash')) {
      context.handle(_imageMd5HashMeta, imageMd5Hash.isAcceptableOrUnknown(data['image_md5_hash']!, _imageMd5HashMeta));
    } else if (isInserting) {
      context.missing(_imageMd5HashMeta);
    }
    if (data.containsKey('image_version')) {
      context.handle(_imageVersionMeta, imageVersion.isAcceptableOrUnknown(data['image_version']!, _imageVersionMeta));
    } else if (isInserting) {
      context.missing(_imageVersionMeta);
    }
    if (data.containsKey('language_id')) {
      context.handle(_languageIdMeta, languageId.isAcceptableOrUnknown(data['language_id']!, _languageIdMeta));
    } else if (isInserting) {
      context.missing(_languageIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta, version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('json_v2')) {
      context.handle(_posterMetaMeta, posterMeta.isAcceptableOrUnknown(data['json_v2']!, _posterMetaMeta));
    } else if (isInserting) {
      context.missing(_posterMetaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Poster map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Poster(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      shareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text']),
      description: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      regName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_name']),
      regShareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_share_text']),
      regDescription: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_description']),
      thumbnailUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_url'])!,
      imageUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}image_url'])!,
      imageMd5Hash: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}image_md5_hash'])!,
      imageVersion: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}image_version'])!,
      languageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}language_id'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
      version: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}version'] ?? "")!,
      posterMeta: jsonDecode(attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}json_v2'] ?? "{}") ?? ""),
    );
  }

  @override
  MetaPosters createAlias(String alias) {
    return MetaPosters(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaPdfsCompanion extends UpdateCompanion<Pdf> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> shareText;
  final Value<String?> description;
  final Value<String?> regName;
  final Value<String?> regShareText;
  final Value<String?> regDescription;
  final Value<String> thumbnailUrl;
  final Value<String> thumbnailMd5Hash;
  final Value<int> imageVersion;
  final Value<String> pdfUrl;
  final Value<String> pdfMd5Hash;
  final Value<int> pdfVersion;
  final Value<int> languageId;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaPdfsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.shareText = const Value.absent(),
    this.description = const Value.absent(),
    this.regName = const Value.absent(),
    this.regShareText = const Value.absent(),
    this.regDescription = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.thumbnailMd5Hash = const Value.absent(),
    this.imageVersion = const Value.absent(),
    this.pdfUrl = const Value.absent(),
    this.pdfMd5Hash = const Value.absent(),
    this.pdfVersion = const Value.absent(),
    this.languageId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaPdfsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.shareText = const Value.absent(),
    this.description = const Value.absent(),
    this.regName = const Value.absent(),
    this.regShareText = const Value.absent(),
    this.regDescription = const Value.absent(),
    required String thumbnailUrl,
    required String thumbnailMd5Hash,
    required int imageVersion,
    required String pdfUrl,
    required String pdfMd5Hash,
    required int pdfVersion,
    required int languageId,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        thumbnailUrl = Value(thumbnailUrl),
        thumbnailMd5Hash = Value(thumbnailMd5Hash),
        imageVersion = Value(imageVersion),
        pdfUrl = Value(pdfUrl),
        pdfMd5Hash = Value(pdfMd5Hash),
        pdfVersion = Value(pdfVersion),
        languageId = Value(languageId),
        createdAt = Value(createdAt);
  static Insertable<Pdf> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? shareText,
    Expression<String>? description,
    Expression<String>? regName,
    Expression<String>? regShareText,
    Expression<String>? regDescription,
    Expression<String>? thumbnailUrl,
    Expression<String>? thumbnailMd5Hash,
    Expression<int>? imageVersion,
    Expression<String>? pdfUrl,
    Expression<String>? pdfMd5Hash,
    Expression<int>? pdfVersion,
    Expression<int>? languageId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (shareText != null) 'share_text': shareText,
      if (description != null) 'description': description,
      if (regName != null) 'reg_name': regName,
      if (regShareText != null) 'reg_share_text': regShareText,
      if (regDescription != null) 'reg_description': regDescription,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (thumbnailMd5Hash != null) 'thumbnail_md5_hash': thumbnailMd5Hash,
      if (imageVersion != null) 'image_version': imageVersion,
      if (pdfUrl != null) 'pdf_url': pdfUrl,
      if (pdfMd5Hash != null) 'pdf_md5_hash': pdfMd5Hash,
      if (pdfVersion != null) 'pdf_version': pdfVersion,
      if (languageId != null) 'language_id': languageId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaPdfsCompanion copyWith({Value<int>? id, Value<String>? name, Value<String?>? shareText, Value<String?>? description, Value<String?>? regName, Value<String?>? regShareText, Value<String?>? regDescription, Value<String>? thumbnailUrl, Value<String>? thumbnailMd5Hash, Value<int>? imageVersion, Value<String>? pdfUrl, Value<String>? pdfMd5Hash, Value<int>? pdfVersion, Value<int>? languageId, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaPdfsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      shareText: shareText ?? this.shareText,
      description: description ?? this.description,
      regName: regName ?? this.regName,
      regShareText: regShareText ?? this.regShareText,
      regDescription: regDescription ?? this.regDescription,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      thumbnailMd5Hash: thumbnailMd5Hash ?? this.thumbnailMd5Hash,
      imageVersion: imageVersion ?? this.imageVersion,
      pdfUrl: pdfUrl ?? this.pdfUrl,
      pdfMd5Hash: pdfMd5Hash ?? this.pdfMd5Hash,
      pdfVersion: pdfVersion ?? this.pdfVersion,
      languageId: languageId ?? this.languageId,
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
    if (shareText.present) {
      map['share_text'] = Variable<String>(shareText.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (regName.present) {
      map['reg_name'] = Variable<String>(regName.value);
    }
    if (regShareText.present) {
      map['reg_share_text'] = Variable<String>(regShareText.value);
    }
    if (regDescription.present) {
      map['reg_description'] = Variable<String>(regDescription.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (thumbnailMd5Hash.present) {
      map['thumbnail_md5_hash'] = Variable<String>(thumbnailMd5Hash.value);
    }
    if (imageVersion.present) {
      map['image_version'] = Variable<int>(imageVersion.value);
    }
    if (pdfUrl.present) {
      map['pdf_url'] = Variable<String>(pdfUrl.value);
    }
    if (pdfMd5Hash.present) {
      map['pdf_md5_hash'] = Variable<String>(pdfMd5Hash.value);
    }
    if (pdfVersion.present) {
      map['pdf_version'] = Variable<int>(pdfVersion.value);
    }
    if (languageId.present) {
      map['language_id'] = Variable<int>(languageId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaPdfsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shareText: $shareText, ')
          ..write('description: $description, ')
          ..write('regName: $regName, ')
          ..write('regShareText: $regShareText, ')
          ..write('regDescription: $regDescription, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('thumbnailMd5Hash: $thumbnailMd5Hash, ')
          ..write('imageVersion: $imageVersion, ')
          ..write('pdfUrl: $pdfUrl, ')
          ..write('pdfMd5Hash: $pdfMd5Hash, ')
          ..write('pdfVersion: $pdfVersion, ')
          ..write('languageId: $languageId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaPdfs extends Table with TableInfo<MetaPdfs, Pdf> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaPdfs(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _shareTextMeta = const VerificationMeta('shareText');
  late final GeneratedColumn<String> shareText = GeneratedColumn<String>('share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _descriptionMeta = const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>('description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regNameMeta = const VerificationMeta('regName');
  late final GeneratedColumn<String> regName = GeneratedColumn<String>('reg_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regShareTextMeta = const VerificationMeta('regShareText');
  late final GeneratedColumn<String> regShareText = GeneratedColumn<String>('reg_share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regDescriptionMeta = const VerificationMeta('regDescription');
  late final GeneratedColumn<String> regDescription = GeneratedColumn<String>('reg_description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _thumbnailUrlMeta = const VerificationMeta('thumbnailUrl');
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>('thumbnail_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _thumbnailMd5HashMeta = const VerificationMeta('thumbnailMd5Hash');
  late final GeneratedColumn<String> thumbnailMd5Hash = GeneratedColumn<String>('thumbnail_md5_hash', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageVersionMeta = const VerificationMeta('imageVersion');
  late final GeneratedColumn<int> imageVersion = GeneratedColumn<int>('image_version', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _pdfUrlMeta = const VerificationMeta('pdfUrl');
  late final GeneratedColumn<String> pdfUrl = GeneratedColumn<String>('pdf_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _pdfMd5HashMeta = const VerificationMeta('pdfMd5Hash');
  late final GeneratedColumn<String> pdfMd5Hash = GeneratedColumn<String>('pdf_md5_hash', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _pdfVersionMeta = const VerificationMeta('pdfVersion');
  late final GeneratedColumn<int> pdfVersion = GeneratedColumn<int>('pdf_version', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _languageIdMeta = const VerificationMeta('languageId');
  late final GeneratedColumn<int> languageId = GeneratedColumn<int>('language_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, shareText, description, regName, regShareText, regDescription, thumbnailUrl, thumbnailMd5Hash, imageVersion, pdfUrl, pdfMd5Hash, pdfVersion, languageId, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_pdfs';
  @override
  String get actualTableName => 'meta_pdfs';
  @override
  VerificationContext validateIntegrity(Insertable<Pdf> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('share_text')) {
      context.handle(_shareTextMeta, shareText.isAcceptableOrUnknown(data['share_text']!, _shareTextMeta));
    }
    if (data.containsKey('description')) {
      context.handle(_descriptionMeta, description.isAcceptableOrUnknown(data['description']!, _descriptionMeta));
    }
    if (data.containsKey('reg_name')) {
      context.handle(_regNameMeta, regName.isAcceptableOrUnknown(data['reg_name']!, _regNameMeta));
    }
    if (data.containsKey('reg_share_text')) {
      context.handle(_regShareTextMeta, regShareText.isAcceptableOrUnknown(data['reg_share_text']!, _regShareTextMeta));
    }
    if (data.containsKey('reg_description')) {
      context.handle(_regDescriptionMeta, regDescription.isAcceptableOrUnknown(data['reg_description']!, _regDescriptionMeta));
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(_thumbnailUrlMeta, thumbnailUrl.isAcceptableOrUnknown(data['thumbnail_url']!, _thumbnailUrlMeta));
    } else if (isInserting) {
      context.missing(_thumbnailUrlMeta);
    }
    if (data.containsKey('thumbnail_md5_hash')) {
      context.handle(_thumbnailMd5HashMeta, thumbnailMd5Hash.isAcceptableOrUnknown(data['thumbnail_md5_hash']!, _thumbnailMd5HashMeta));
    } else if (isInserting) {
      context.missing(_thumbnailMd5HashMeta);
    }
    if (data.containsKey('image_version')) {
      context.handle(_imageVersionMeta, imageVersion.isAcceptableOrUnknown(data['image_version']!, _imageVersionMeta));
    } else if (isInserting) {
      context.missing(_imageVersionMeta);
    }
    if (data.containsKey('pdf_url')) {
      context.handle(_pdfUrlMeta, pdfUrl.isAcceptableOrUnknown(data['pdf_url']!, _pdfUrlMeta));
    } else if (isInserting) {
      context.missing(_pdfUrlMeta);
    }
    if (data.containsKey('pdf_md5_hash')) {
      context.handle(_pdfMd5HashMeta, pdfMd5Hash.isAcceptableOrUnknown(data['pdf_md5_hash']!, _pdfMd5HashMeta));
    } else if (isInserting) {
      context.missing(_pdfMd5HashMeta);
    }
    if (data.containsKey('pdf_version')) {
      context.handle(_pdfVersionMeta, pdfVersion.isAcceptableOrUnknown(data['pdf_version']!, _pdfVersionMeta));
    } else if (isInserting) {
      context.missing(_pdfVersionMeta);
    }
    if (data.containsKey('language_id')) {
      context.handle(_languageIdMeta, languageId.isAcceptableOrUnknown(data['language_id']!, _languageIdMeta));
    } else if (isInserting) {
      context.missing(_languageIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pdf map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pdf(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      shareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text']),
      description: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}description']),
      regName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_name']),
      regShareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_share_text']),
      regDescription: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_description']),
      thumbnailUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_url'])!,
      thumbnailMd5Hash: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_md5_hash'])!,
      imageVersion: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}image_version'])!,
      pdfUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}pdf_url'])!,
      pdfMd5Hash: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}pdf_md5_hash'])!,
      pdfVersion: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}pdf_version'])!,
      languageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}language_id'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaPdfs createAlias(String alias) {
    return MetaPdfs(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaVideosCompanion extends UpdateCompanion<Video> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> shareText;
  final Value<String?> description;
  final Value<String?> regName;
  final Value<String?> regShareText;
  final Value<String?> regDescription;
  final Value<String?> thumbnailUrl;
  final Value<String> thumbnailMd5Hash;
  final Value<int> imageVersion;
  final Value<String> videoUrl;
  final Value<int> languageId;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaVideosCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.shareText = const Value.absent(),
    this.description = const Value.absent(),
    this.regName = const Value.absent(),
    this.regShareText = const Value.absent(),
    this.regDescription = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.thumbnailMd5Hash = const Value.absent(),
    this.imageVersion = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.languageId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaVideosCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.shareText = const Value.absent(),
    this.description = const Value.absent(),
    this.regName = const Value.absent(),
    this.regShareText = const Value.absent(),
    this.regDescription = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    required String thumbnailMd5Hash,
    required int imageVersion,
    required String videoUrl,
    required int languageId,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        thumbnailMd5Hash = Value(thumbnailMd5Hash),
        imageVersion = Value(imageVersion),
        videoUrl = Value(videoUrl),
        languageId = Value(languageId),
        createdAt = Value(createdAt);
  static Insertable<Video> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? shareText,
    Expression<String>? description,
    Expression<String>? regName,
    Expression<String>? regShareText,
    Expression<String>? regDescription,
    Expression<String>? thumbnailUrl,
    Expression<String>? thumbnailMd5Hash,
    Expression<int>? imageVersion,
    Expression<String>? videoUrl,
    Expression<int>? languageId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (shareText != null) 'share_text': shareText,
      if (description != null) 'description': description,
      if (regName != null) 'reg_name': regName,
      if (regShareText != null) 'reg_share_text': regShareText,
      if (regDescription != null) 'reg_description': regDescription,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (thumbnailMd5Hash != null) 'thumbnail_md5_hash': thumbnailMd5Hash,
      if (imageVersion != null) 'image_version': imageVersion,
      if (videoUrl != null) 'video_url': videoUrl,
      if (languageId != null) 'language_id': languageId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaVideosCompanion copyWith({Value<int>? id, Value<String>? name, Value<String?>? shareText, Value<String?>? description, Value<String?>? regName, Value<String?>? regShareText, Value<String?>? regDescription, Value<String?>? thumbnailUrl, Value<String>? thumbnailMd5Hash, Value<int>? imageVersion, Value<String>? videoUrl, Value<int>? languageId, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaVideosCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      shareText: shareText ?? this.shareText,
      description: description ?? this.description,
      regName: regName ?? this.regName,
      regShareText: regShareText ?? this.regShareText,
      regDescription: regDescription ?? this.regDescription,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      thumbnailMd5Hash: thumbnailMd5Hash ?? this.thumbnailMd5Hash,
      imageVersion: imageVersion ?? this.imageVersion,
      videoUrl: videoUrl ?? this.videoUrl,
      languageId: languageId ?? this.languageId,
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
    if (shareText.present) {
      map['share_text'] = Variable<String>(shareText.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (regName.present) {
      map['reg_name'] = Variable<String>(regName.value);
    }
    if (regShareText.present) {
      map['reg_share_text'] = Variable<String>(regShareText.value);
    }
    if (regDescription.present) {
      map['reg_description'] = Variable<String>(regDescription.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (thumbnailMd5Hash.present) {
      map['thumbnail_md5_hash'] = Variable<String>(thumbnailMd5Hash.value);
    }
    if (imageVersion.present) {
      map['image_version'] = Variable<int>(imageVersion.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (languageId.present) {
      map['language_id'] = Variable<int>(languageId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaVideosCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shareText: $shareText, ')
          ..write('description: $description, ')
          ..write('regName: $regName, ')
          ..write('regShareText: $regShareText, ')
          ..write('regDescription: $regDescription, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('thumbnailMd5Hash: $thumbnailMd5Hash, ')
          ..write('imageVersion: $imageVersion, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('languageId: $languageId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaVideos extends Table with TableInfo<MetaVideos, Video> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaVideos(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _shareTextMeta = const VerificationMeta('shareText');
  late final GeneratedColumn<String> shareText = GeneratedColumn<String>('share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _descriptionMeta = const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>('description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regNameMeta = const VerificationMeta('regName');
  late final GeneratedColumn<String> regName = GeneratedColumn<String>('reg_name', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regShareTextMeta = const VerificationMeta('regShareText');
  late final GeneratedColumn<String> regShareText = GeneratedColumn<String>('reg_share_text', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _regDescriptionMeta = const VerificationMeta('regDescription');
  late final GeneratedColumn<String> regDescription = GeneratedColumn<String>('reg_description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _thumbnailUrlMeta = const VerificationMeta('thumbnailUrl');
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>('thumbnail_url', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _thumbnailMd5HashMeta = const VerificationMeta('thumbnailMd5Hash');
  late final GeneratedColumn<String> thumbnailMd5Hash = GeneratedColumn<String>('thumbnail_md5_hash', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageVersionMeta = const VerificationMeta('imageVersion');
  late final GeneratedColumn<int> imageVersion = GeneratedColumn<int>('image_version', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _videoUrlMeta = const VerificationMeta('videoUrl');
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>('video_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _languageIdMeta = const VerificationMeta('languageId');
  late final GeneratedColumn<int> languageId = GeneratedColumn<int>('language_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, shareText, description, regName, regShareText, regDescription, thumbnailUrl, thumbnailMd5Hash, imageVersion, videoUrl, languageId, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_videos';
  @override
  String get actualTableName => 'meta_videos';
  @override
  VerificationContext validateIntegrity(Insertable<Video> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('share_text')) {
      context.handle(_shareTextMeta, shareText.isAcceptableOrUnknown(data['share_text']!, _shareTextMeta));
    }
    if (data.containsKey('description')) {
      context.handle(_descriptionMeta, description.isAcceptableOrUnknown(data['description']!, _descriptionMeta));
    }
    if (data.containsKey('reg_name')) {
      context.handle(_regNameMeta, regName.isAcceptableOrUnknown(data['reg_name']!, _regNameMeta));
    }
    if (data.containsKey('reg_share_text')) {
      context.handle(_regShareTextMeta, regShareText.isAcceptableOrUnknown(data['reg_share_text']!, _regShareTextMeta));
    }
    if (data.containsKey('reg_description')) {
      context.handle(_regDescriptionMeta, regDescription.isAcceptableOrUnknown(data['reg_description']!, _regDescriptionMeta));
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(_thumbnailUrlMeta, thumbnailUrl.isAcceptableOrUnknown(data['thumbnail_url']!, _thumbnailUrlMeta));
    }
    if (data.containsKey('thumbnail_md5_hash')) {
      context.handle(_thumbnailMd5HashMeta, thumbnailMd5Hash.isAcceptableOrUnknown(data['thumbnail_md5_hash']!, _thumbnailMd5HashMeta));
    } else if (isInserting) {
      context.missing(_thumbnailMd5HashMeta);
    }
    if (data.containsKey('image_version')) {
      context.handle(_imageVersionMeta, imageVersion.isAcceptableOrUnknown(data['image_version']!, _imageVersionMeta));
    } else if (isInserting) {
      context.missing(_imageVersionMeta);
    }
    if (data.containsKey('video_url')) {
      context.handle(_videoUrlMeta, videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta));
    } else if (isInserting) {
      context.missing(_videoUrlMeta);
    }
    if (data.containsKey('language_id')) {
      context.handle(_languageIdMeta, languageId.isAcceptableOrUnknown(data['language_id']!, _languageIdMeta));
    } else if (isInserting) {
      context.missing(_languageIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Video map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Video(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      shareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}share_text']),
      description: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}description']),
      regName: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_name']),
      regShareText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_share_text']),
      regDescription: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_description']),
      thumbnailUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_url']),
      thumbnailMd5Hash: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}thumbnail_md5_hash'])!,
      imageVersion: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}image_version'])!,
      videoUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}video_url'])!,
      languageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}language_id'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaVideos createAlias(String alias) {
    return MetaVideos(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaPostersImageElementsCompanion extends UpdateCompanion<PosterImageElement> {
  final Value<int> id;
  final Value<int> posterId;
  final Value<int> onByDefault;
  final Value<int> topMargin;
  final Value<int> leftMargin;
  final Value<int> width;
  final Value<int> height;
  final Value<String> shape;
  final Value<int> keepAspectRatio;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaPostersImageElementsCompanion({
    this.id = const Value.absent(),
    this.posterId = const Value.absent(),
    this.onByDefault = const Value.absent(),
    this.topMargin = const Value.absent(),
    this.leftMargin = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.shape = const Value.absent(),
    this.keepAspectRatio = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaPostersImageElementsCompanion.insert({
    this.id = const Value.absent(),
    required int posterId,
    required int onByDefault,
    required int topMargin,
    required int leftMargin,
    required int width,
    required int height,
    required String shape,
    required int keepAspectRatio,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : posterId = Value(posterId),
        onByDefault = Value(onByDefault),
        topMargin = Value(topMargin),
        leftMargin = Value(leftMargin),
        width = Value(width),
        height = Value(height),
        shape = Value(shape),
        keepAspectRatio = Value(keepAspectRatio),
        createdAt = Value(createdAt);
  static Insertable<PosterImageElement> custom({
    Expression<int>? id,
    Expression<int>? posterId,
    Expression<int>? onByDefault,
    Expression<int>? topMargin,
    Expression<int>? leftMargin,
    Expression<int>? width,
    Expression<int>? height,
    Expression<String>? shape,
    Expression<int>? keepAspectRatio,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (posterId != null) 'poster_id': posterId,
      if (onByDefault != null) 'on_by_default': onByDefault,
      if (topMargin != null) 'top_margin': topMargin,
      if (leftMargin != null) 'left_margin': leftMargin,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (shape != null) 'shape': shape,
      if (keepAspectRatio != null) 'keep_aspect_ratio': keepAspectRatio,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaPostersImageElementsCompanion copyWith({Value<int>? id, Value<int>? posterId, Value<int>? onByDefault, Value<int>? topMargin, Value<int>? leftMargin, Value<int>? width, Value<int>? height, Value<String>? shape, Value<int>? keepAspectRatio, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaPostersImageElementsCompanion(
      id: id ?? this.id,
      posterId: posterId ?? this.posterId,
      onByDefault: onByDefault ?? this.onByDefault,
      topMargin: topMargin ?? this.topMargin,
      leftMargin: leftMargin ?? this.leftMargin,
      width: width ?? this.width,
      height: height ?? this.height,
      shape: shape ?? this.shape,
      keepAspectRatio: keepAspectRatio ?? this.keepAspectRatio,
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
    if (posterId.present) {
      map['poster_id'] = Variable<int>(posterId.value);
    }
    if (onByDefault.present) {
      map['on_by_default'] = Variable<int>(onByDefault.value);
    }
    if (topMargin.present) {
      map['top_margin'] = Variable<int>(topMargin.value);
    }
    if (leftMargin.present) {
      map['left_margin'] = Variable<int>(leftMargin.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (shape.present) {
      map['shape'] = Variable<String>(shape.value);
    }
    if (keepAspectRatio.present) {
      map['keep_aspect_ratio'] = Variable<int>(keepAspectRatio.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaPostersImageElementsCompanion(')
          ..write('id: $id, ')
          ..write('posterId: $posterId, ')
          ..write('onByDefault: $onByDefault, ')
          ..write('topMargin: $topMargin, ')
          ..write('leftMargin: $leftMargin, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('shape: $shape, ')
          ..write('keepAspectRatio: $keepAspectRatio, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaPostersImageElements extends Table with TableInfo<MetaPostersImageElements, PosterImageElement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaPostersImageElements(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _posterIdMeta = const VerificationMeta('posterId');
  late final GeneratedColumn<int> posterId = GeneratedColumn<int>('poster_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _onByDefaultMeta = const VerificationMeta('onByDefault');
  late final GeneratedColumn<int> onByDefault = GeneratedColumn<int>('on_by_default', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _topMarginMeta = const VerificationMeta('topMargin');
  late final GeneratedColumn<int> topMargin = GeneratedColumn<int>('top_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _leftMarginMeta = const VerificationMeta('leftMargin');
  late final GeneratedColumn<int> leftMargin = GeneratedColumn<int>('left_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _widthMeta = const VerificationMeta('width');
  late final GeneratedColumn<int> width = GeneratedColumn<int>('width', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _heightMeta = const VerificationMeta('height');
  late final GeneratedColumn<int> height = GeneratedColumn<int>('height', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _shapeMeta = const VerificationMeta('shape');
  late final GeneratedColumn<String> shape = GeneratedColumn<String>('shape', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _keepAspectRatioMeta = const VerificationMeta('keepAspectRatio');
  late final GeneratedColumn<int> keepAspectRatio = GeneratedColumn<int>('keep_aspect_ratio', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, posterId, onByDefault, topMargin, leftMargin, width, height, shape, keepAspectRatio, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_posters_image_elements';
  @override
  String get actualTableName => 'meta_posters_image_elements';
  @override
  VerificationContext validateIntegrity(Insertable<PosterImageElement> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('poster_id')) {
      context.handle(_posterIdMeta, posterId.isAcceptableOrUnknown(data['poster_id']!, _posterIdMeta));
    } else if (isInserting) {
      context.missing(_posterIdMeta);
    }
    if (data.containsKey('on_by_default')) {
      context.handle(_onByDefaultMeta, onByDefault.isAcceptableOrUnknown(data['on_by_default']!, _onByDefaultMeta));
    } else if (isInserting) {
      context.missing(_onByDefaultMeta);
    }
    if (data.containsKey('top_margin')) {
      context.handle(_topMarginMeta, topMargin.isAcceptableOrUnknown(data['top_margin']!, _topMarginMeta));
    } else if (isInserting) {
      context.missing(_topMarginMeta);
    }
    if (data.containsKey('left_margin')) {
      context.handle(_leftMarginMeta, leftMargin.isAcceptableOrUnknown(data['left_margin']!, _leftMarginMeta));
    } else if (isInserting) {
      context.missing(_leftMarginMeta);
    }
    if (data.containsKey('width')) {
      context.handle(_widthMeta, width.isAcceptableOrUnknown(data['width']!, _widthMeta));
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta, height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('shape')) {
      context.handle(_shapeMeta, shape.isAcceptableOrUnknown(data['shape']!, _shapeMeta));
    } else if (isInserting) {
      context.missing(_shapeMeta);
    }
    if (data.containsKey('keep_aspect_ratio')) {
      context.handle(_keepAspectRatioMeta, keepAspectRatio.isAcceptableOrUnknown(data['keep_aspect_ratio']!, _keepAspectRatioMeta));
    } else if (isInserting) {
      context.missing(_keepAspectRatioMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PosterImageElement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PosterImageElement(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      posterId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}poster_id'])!,
      onByDefault: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}on_by_default'])!,
      topMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}top_margin'])!,
      leftMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}left_margin'])!,
      width: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}width'])!,
      height: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}height'])!,
      shape: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}shape'])!,
      keepAspectRatio: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}keep_aspect_ratio'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaPostersImageElements createAlias(String alias) {
    return MetaPostersImageElements(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)', 'FOREIGN KEY (poster_id) REFERENCES meta_posters(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaPostersTextElementsCompanion extends UpdateCompanion<PosterTextElement> {
  final Value<int> id;
  final Value<int> posterId;
  final Value<String> defaultValue;
  final Value<int> onByDefault;
  final Value<int> topMargin;
  final Value<int> leftMargin;
  final Value<int> rightMargin;
  final Value<String> textAlignment;
  final Value<String> fontFamily;
  final Value<int> fontSize;
  final Value<String> fontColor;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaPostersTextElementsCompanion({
    this.id = const Value.absent(),
    this.posterId = const Value.absent(),
    this.defaultValue = const Value.absent(),
    this.onByDefault = const Value.absent(),
    this.topMargin = const Value.absent(),
    this.leftMargin = const Value.absent(),
    this.rightMargin = const Value.absent(),
    this.textAlignment = const Value.absent(),
    this.fontFamily = const Value.absent(),
    this.fontSize = const Value.absent(),
    this.fontColor = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaPostersTextElementsCompanion.insert({
    this.id = const Value.absent(),
    required int posterId,
    required String defaultValue,
    required int onByDefault,
    required int topMargin,
    required int leftMargin,
    required int rightMargin,
    required String textAlignment,
    required String fontFamily,
    required int fontSize,
    required String fontColor,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : posterId = Value(posterId),
        defaultValue = Value(defaultValue),
        onByDefault = Value(onByDefault),
        topMargin = Value(topMargin),
        leftMargin = Value(leftMargin),
        rightMargin = Value(rightMargin),
        textAlignment = Value(textAlignment),
        fontFamily = Value(fontFamily),
        fontSize = Value(fontSize),
        fontColor = Value(fontColor),
        createdAt = Value(createdAt);
  static Insertable<PosterTextElement> custom({
    Expression<int>? id,
    Expression<int>? posterId,
    Expression<String>? defaultValue,
    Expression<int>? onByDefault,
    Expression<int>? topMargin,
    Expression<int>? leftMargin,
    Expression<int>? rightMargin,
    Expression<String>? textAlignment,
    Expression<String>? fontFamily,
    Expression<int>? fontSize,
    Expression<String>? fontColor,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (posterId != null) 'poster_id': posterId,
      if (defaultValue != null) 'default_value': defaultValue,
      if (onByDefault != null) 'on_by_default': onByDefault,
      if (topMargin != null) 'top_margin': topMargin,
      if (leftMargin != null) 'left_margin': leftMargin,
      if (rightMargin != null) 'right_margin': rightMargin,
      if (textAlignment != null) 'text_alignment': textAlignment,
      if (fontFamily != null) 'font_family': fontFamily,
      if (fontSize != null) 'font_size': fontSize,
      if (fontColor != null) 'font_color': fontColor,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaPostersTextElementsCompanion copyWith({Value<int>? id, Value<int>? posterId, Value<String>? defaultValue, Value<int>? onByDefault, Value<int>? topMargin, Value<int>? leftMargin, Value<int>? rightMargin, Value<String>? textAlignment, Value<String>? fontFamily, Value<int>? fontSize, Value<String>? fontColor, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaPostersTextElementsCompanion(
      id: id ?? this.id,
      posterId: posterId ?? this.posterId,
      defaultValue: defaultValue ?? this.defaultValue,
      onByDefault: onByDefault ?? this.onByDefault,
      topMargin: topMargin ?? this.topMargin,
      leftMargin: leftMargin ?? this.leftMargin,
      rightMargin: rightMargin ?? this.rightMargin,
      textAlignment: textAlignment ?? this.textAlignment,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSize: fontSize ?? this.fontSize,
      fontColor: fontColor ?? this.fontColor,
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
    if (posterId.present) {
      map['poster_id'] = Variable<int>(posterId.value);
    }
    if (defaultValue.present) {
      map['default_value'] = Variable<String>(defaultValue.value);
    }
    if (onByDefault.present) {
      map['on_by_default'] = Variable<int>(onByDefault.value);
    }
    if (topMargin.present) {
      map['top_margin'] = Variable<int>(topMargin.value);
    }
    if (leftMargin.present) {
      map['left_margin'] = Variable<int>(leftMargin.value);
    }
    if (rightMargin.present) {
      map['right_margin'] = Variable<int>(rightMargin.value);
    }
    if (textAlignment.present) {
      map['text_alignment'] = Variable<String>(textAlignment.value);
    }
    if (fontFamily.present) {
      map['font_family'] = Variable<String>(fontFamily.value);
    }
    if (fontSize.present) {
      map['font_size'] = Variable<int>(fontSize.value);
    }
    if (fontColor.present) {
      map['font_color'] = Variable<String>(fontColor.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaPostersTextElementsCompanion(')
          ..write('id: $id, ')
          ..write('posterId: $posterId, ')
          ..write('defaultValue: $defaultValue, ')
          ..write('onByDefault: $onByDefault, ')
          ..write('topMargin: $topMargin, ')
          ..write('leftMargin: $leftMargin, ')
          ..write('rightMargin: $rightMargin, ')
          ..write('textAlignment: $textAlignment, ')
          ..write('fontFamily: $fontFamily, ')
          ..write('fontSize: $fontSize, ')
          ..write('fontColor: $fontColor, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaPostersTextElements extends Table with TableInfo<MetaPostersTextElements, PosterTextElement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaPostersTextElements(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _posterIdMeta = const VerificationMeta('posterId');
  late final GeneratedColumn<int> posterId = GeneratedColumn<int>('poster_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _defaultValueMeta = const VerificationMeta('defaultValue');
  late final GeneratedColumn<String> defaultValue = GeneratedColumn<String>('default_value', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _onByDefaultMeta = const VerificationMeta('onByDefault');
  late final GeneratedColumn<int> onByDefault = GeneratedColumn<int>('on_by_default', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _topMarginMeta = const VerificationMeta('topMargin');
  late final GeneratedColumn<int> topMargin = GeneratedColumn<int>('top_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _leftMarginMeta = const VerificationMeta('leftMargin');
  late final GeneratedColumn<int> leftMargin = GeneratedColumn<int>('left_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _rightMarginMeta = const VerificationMeta('rightMargin');
  late final GeneratedColumn<int> rightMargin = GeneratedColumn<int>('right_margin', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _textAlignmentMeta = const VerificationMeta('textAlignment');
  late final GeneratedColumn<String> textAlignment = GeneratedColumn<String>('text_alignment', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _fontFamilyMeta = const VerificationMeta('fontFamily');
  late final GeneratedColumn<String> fontFamily = GeneratedColumn<String>('font_family', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _fontSizeMeta = const VerificationMeta('fontSize');
  late final GeneratedColumn<int> fontSize = GeneratedColumn<int>('font_size', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _fontColorMeta = const VerificationMeta('fontColor');
  late final GeneratedColumn<String> fontColor = GeneratedColumn<String>('font_color', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, posterId, defaultValue, onByDefault, topMargin, leftMargin, rightMargin, textAlignment, fontFamily, fontSize, fontColor, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_posters_text_elements';
  @override
  String get actualTableName => 'meta_posters_text_elements';
  @override
  VerificationContext validateIntegrity(Insertable<PosterTextElement> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('poster_id')) {
      context.handle(_posterIdMeta, posterId.isAcceptableOrUnknown(data['poster_id']!, _posterIdMeta));
    } else if (isInserting) {
      context.missing(_posterIdMeta);
    }
    if (data.containsKey('default_value')) {
      context.handle(_defaultValueMeta, defaultValue.isAcceptableOrUnknown(data['default_value']!, _defaultValueMeta));
    } else if (isInserting) {
      context.missing(_defaultValueMeta);
    }
    if (data.containsKey('on_by_default')) {
      context.handle(_onByDefaultMeta, onByDefault.isAcceptableOrUnknown(data['on_by_default']!, _onByDefaultMeta));
    } else if (isInserting) {
      context.missing(_onByDefaultMeta);
    }
    if (data.containsKey('top_margin')) {
      context.handle(_topMarginMeta, topMargin.isAcceptableOrUnknown(data['top_margin']!, _topMarginMeta));
    } else if (isInserting) {
      context.missing(_topMarginMeta);
    }
    if (data.containsKey('left_margin')) {
      context.handle(_leftMarginMeta, leftMargin.isAcceptableOrUnknown(data['left_margin']!, _leftMarginMeta));
    } else if (isInserting) {
      context.missing(_leftMarginMeta);
    }
    if (data.containsKey('right_margin')) {
      context.handle(_rightMarginMeta, rightMargin.isAcceptableOrUnknown(data['right_margin']!, _rightMarginMeta));
    } else if (isInserting) {
      context.missing(_rightMarginMeta);
    }
    if (data.containsKey('text_alignment')) {
      context.handle(_textAlignmentMeta, textAlignment.isAcceptableOrUnknown(data['text_alignment']!, _textAlignmentMeta));
    } else if (isInserting) {
      context.missing(_textAlignmentMeta);
    }
    if (data.containsKey('font_family')) {
      context.handle(_fontFamilyMeta, fontFamily.isAcceptableOrUnknown(data['font_family']!, _fontFamilyMeta));
    } else if (isInserting) {
      context.missing(_fontFamilyMeta);
    }
    if (data.containsKey('font_size')) {
      context.handle(_fontSizeMeta, fontSize.isAcceptableOrUnknown(data['font_size']!, _fontSizeMeta));
    } else if (isInserting) {
      context.missing(_fontSizeMeta);
    }
    if (data.containsKey('font_color')) {
      context.handle(_fontColorMeta, fontColor.isAcceptableOrUnknown(data['font_color']!, _fontColorMeta));
    } else if (isInserting) {
      context.missing(_fontColorMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PosterTextElement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PosterTextElement(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      posterId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}poster_id'])!,
      defaultValue: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}default_value'])!,
      onByDefault: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}on_by_default'])!,
      topMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}top_margin'])!,
      leftMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}left_margin'])!,
      rightMargin: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}right_margin'])!,
      textAlignment: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}text_alignment'])!,
      fontFamily: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}font_family'])!,
      fontSize: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}font_size'])!,
      fontColor: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}font_color'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaPostersTextElements createAlias(String alias) {
    return MetaPostersTextElements(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)', 'FOREIGN KEY (poster_id) REFERENCES meta_posters(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaLanguagesCompanion extends UpdateCompanion<Language> {
  final Value<int> id;
  final Value<String> language;
  final Value<String?> regLanguage;
  final Value<String> shortLanguage;
  final Value<int> sequence;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaLanguagesCompanion({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.regLanguage = const Value.absent(),
    this.shortLanguage = const Value.absent(),
    this.sequence = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaLanguagesCompanion.insert({
    this.id = const Value.absent(),
    required String language,
    this.regLanguage = const Value.absent(),
    required String shortLanguage,
    required int sequence,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : language = Value(language),
        shortLanguage = Value(shortLanguage),
        sequence = Value(sequence),
        createdAt = Value(createdAt);
  static Insertable<Language> custom({
    Expression<int>? id,
    Expression<String>? language,
    Expression<String>? regLanguage,
    Expression<String>? shortLanguage,
    Expression<int>? sequence,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (language != null) 'language': language,
      if (regLanguage != null) 'reg_language': regLanguage,
      if (shortLanguage != null) 'short_language': shortLanguage,
      if (sequence != null) 'sequence': sequence,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaLanguagesCompanion copyWith({Value<int>? id, Value<String>? language, Value<String?>? regLanguage, Value<String>? shortLanguage, Value<int>? sequence, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaLanguagesCompanion(
      id: id ?? this.id,
      language: language ?? this.language,
      regLanguage: regLanguage ?? this.regLanguage,
      shortLanguage: shortLanguage ?? this.shortLanguage,
      sequence: sequence ?? this.sequence,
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
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (regLanguage.present) {
      map['reg_language'] = Variable<String>(regLanguage.value);
    }
    if (shortLanguage.present) {
      map['short_language'] = Variable<String>(shortLanguage.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaLanguagesCompanion(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('regLanguage: $regLanguage, ')
          ..write('shortLanguage: $shortLanguage, ')
          ..write('sequence: $sequence, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaLanguages extends Table with TableInfo<MetaLanguages, Language> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaLanguages(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _languageMeta = const VerificationMeta('language');
  late final GeneratedColumn<String> language = GeneratedColumn<String>('language', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _regLanguageMeta = const VerificationMeta('regLanguage');
  late final GeneratedColumn<String> regLanguage = GeneratedColumn<String>('reg_language', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _shortLanguageMeta = const VerificationMeta('shortLanguage');
  late final GeneratedColumn<String> shortLanguage = GeneratedColumn<String>('short_language', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, language, regLanguage, shortLanguage, sequence, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_languages';
  @override
  String get actualTableName => 'meta_languages';
  @override
  VerificationContext validateIntegrity(Insertable<Language> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta, language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('reg_language')) {
      context.handle(_regLanguageMeta, regLanguage.isAcceptableOrUnknown(data['reg_language']!, _regLanguageMeta));
    }
    if (data.containsKey('short_language')) {
      context.handle(_shortLanguageMeta, shortLanguage.isAcceptableOrUnknown(data['short_language']!, _shortLanguageMeta));
    } else if (isInserting) {
      context.missing(_shortLanguageMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Language map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Language(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      language: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}language'])!,
      regLanguage: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}reg_language']),
      shortLanguage: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}short_language'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaLanguages createAlias(String alias) {
    return MetaLanguages(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MetaDirectoriesLanguageCompanion extends UpdateCompanion<DirectoryLanguage> {
  final Value<int> directoryId;
  final Value<int> languageId;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MetaDirectoriesLanguageCompanion({
    this.directoryId = const Value.absent(),
    this.languageId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MetaDirectoriesLanguageCompanion.insert({
    required int directoryId,
    required int languageId,
    required String name,
    this.description = const Value.absent(),
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : directoryId = Value(directoryId),
        languageId = Value(languageId),
        name = Value(name),
        createdAt = Value(createdAt);
  static Insertable<DirectoryLanguage> custom({
    Expression<int>? directoryId,
    Expression<int>? languageId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (directoryId != null) 'directory_id': directoryId,
      if (languageId != null) 'language_id': languageId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MetaDirectoriesLanguageCompanion copyWith({Value<int>? directoryId, Value<int>? languageId, Value<String>? name, Value<String?>? description, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MetaDirectoriesLanguageCompanion(
      directoryId: directoryId ?? this.directoryId,
      languageId: languageId ?? this.languageId,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (directoryId.present) {
      map['directory_id'] = Variable<int>(directoryId.value);
    }
    if (languageId.present) {
      map['language_id'] = Variable<int>(languageId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaDirectoriesLanguageCompanion(')
          ..write('directoryId: $directoryId, ')
          ..write('languageId: $languageId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MetaDirectoriesLanguage extends Table with TableInfo<MetaDirectoriesLanguage, DirectoryLanguage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MetaDirectoriesLanguage(this.attachedDatabase, [this._alias]);
  final VerificationMeta _directoryIdMeta = const VerificationMeta('directoryId');
  late final GeneratedColumn<int> directoryId = GeneratedColumn<int>('directory_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _languageIdMeta = const VerificationMeta('languageId');
  late final GeneratedColumn<int> languageId = GeneratedColumn<int>('language_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>('name', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _descriptionMeta = const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>('description', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [directoryId, languageId, name, description, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'meta_directories_language';
  @override
  String get actualTableName => 'meta_directories_language';
  @override
  VerificationContext validateIntegrity(Insertable<DirectoryLanguage> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('directory_id')) {
      context.handle(_directoryIdMeta, directoryId.isAcceptableOrUnknown(data['directory_id']!, _directoryIdMeta));
    } else if (isInserting) {
      context.missing(_directoryIdMeta);
    }
    if (data.containsKey('language_id')) {
      context.handle(_languageIdMeta, languageId.isAcceptableOrUnknown(data['language_id']!, _languageIdMeta));
    } else if (isInserting) {
      context.missing(_languageIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(_descriptionMeta, description.isAcceptableOrUnknown(data['description']!, _descriptionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {directoryId, languageId};
  @override
  DirectoryLanguage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DirectoryLanguage(
      directoryId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}directory_id'])!,
      languageId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}language_id'])!,
      name: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}description']),
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MetaDirectoriesLanguage createAlias(String alias) {
    return MetaDirectoriesLanguage(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (directory_id, language_id)', 'FOREIGN KEY (directory_id) REFERENCES meta_directories(id)', 'FOREIGN KEY (language_id) REFERENCES meta_languages(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MappingUserHomeDirectoryContentCompanion extends UpdateCompanion<HomeDirectoryContent> {
  final Value<int> id;
  final Value<int> contentId;
  final Value<int> contentTypeId;
  final Value<int> sequence;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MappingUserHomeDirectoryContentCompanion({
    this.id = const Value.absent(),
    this.contentId = const Value.absent(),
    this.contentTypeId = const Value.absent(),
    this.sequence = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MappingUserHomeDirectoryContentCompanion.insert({
    this.id = const Value.absent(),
    required int contentId,
    required int contentTypeId,
    required int sequence,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : contentId = Value(contentId),
        contentTypeId = Value(contentTypeId),
        sequence = Value(sequence),
        createdAt = Value(createdAt);
  static Insertable<HomeDirectoryContent> custom({
    Expression<int>? id,
    Expression<int>? contentId,
    Expression<int>? contentTypeId,
    Expression<int>? sequence,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentId != null) 'content_id': contentId,
      if (contentTypeId != null) 'content_type_id': contentTypeId,
      if (sequence != null) 'sequence': sequence,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MappingUserHomeDirectoryContentCompanion copyWith({Value<int>? id, Value<int>? contentId, Value<int>? contentTypeId, Value<int>? sequence, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MappingUserHomeDirectoryContentCompanion(
      id: id ?? this.id,
      contentId: contentId ?? this.contentId,
      contentTypeId: contentTypeId ?? this.contentTypeId,
      sequence: sequence ?? this.sequence,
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
    if (contentId.present) {
      map['content_id'] = Variable<int>(contentId.value);
    }
    if (contentTypeId.present) {
      map['content_type_id'] = Variable<int>(contentTypeId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MappingUserHomeDirectoryContentCompanion(')
          ..write('id: $id, ')
          ..write('contentId: $contentId, ')
          ..write('contentTypeId: $contentTypeId, ')
          ..write('sequence: $sequence, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MappingUserHomeDirectoryContent extends Table with TableInfo<MappingUserHomeDirectoryContent, HomeDirectoryContent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MappingUserHomeDirectoryContent(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _contentIdMeta = const VerificationMeta('contentId');
  late final GeneratedColumn<int> contentId = GeneratedColumn<int>('content_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _contentTypeIdMeta = const VerificationMeta('contentTypeId');
  late final GeneratedColumn<int> contentTypeId = GeneratedColumn<int>('content_type_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, contentId, contentTypeId, sequence, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'mapping_user_home_directory_content';
  @override
  String get actualTableName => 'mapping_user_home_directory_content';
  @override
  VerificationContext validateIntegrity(Insertable<HomeDirectoryContent> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content_id')) {
      context.handle(_contentIdMeta, contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta));
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('content_type_id')) {
      context.handle(_contentTypeIdMeta, contentTypeId.isAcceptableOrUnknown(data['content_type_id']!, _contentTypeIdMeta));
    } else if (isInserting) {
      context.missing(_contentTypeIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HomeDirectoryContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HomeDirectoryContent(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      contentId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}content_id'])!,
      contentTypeId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}content_type_id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MappingUserHomeDirectoryContent createAlias(String alias) {
    return MappingUserHomeDirectoryContent(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MappingUserHomeBannerCompanion extends UpdateCompanion<HomeBanner> {
  final Value<int> itemId;
  final Value<int> itemType;
  final Value<String> title;
  final Value<String> description;
  final Value<String> actionTarget;
  final Value<String> actionText;
  final Value<String> carouselType;
  final Value<int> extraData;
  final Value<String> imageUrl;
  const MappingUserHomeBannerCompanion({
    this.itemId = const Value.absent(),
    this.itemType = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.actionTarget = const Value.absent(),
    this.actionText = const Value.absent(),
    this.carouselType = const Value.absent(),
    this.extraData = const Value.absent(),
    this.imageUrl = const Value.absent(),
  });
  MappingUserHomeBannerCompanion.insert({
    this.itemId = const Value.absent(),
    required int itemType,
    required String title,
    required String description,
    required String actionTarget,
    required String actionText,
    required String carouselType,
    required int extraData,
    required String imageUrl,
  })  : itemType = Value(itemType),
        title = Value(title),
        description = Value(description),
        actionTarget = Value(actionTarget),
        actionText = Value(actionText),
        carouselType = Value(carouselType),
        extraData = Value(extraData),
        imageUrl = Value(imageUrl);
  static Insertable<HomeBanner> custom({
    Expression<int>? itemId,
    Expression<int>? itemType,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? actionTarget,
    Expression<String>? actionText,
    Expression<String>? carouselType,
    Expression<int>? extraData,
    Expression<String>? imageUrl,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (itemType != null) 'item_type': itemType,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (actionTarget != null) 'action_target': actionTarget,
      if (actionText != null) 'action_text': actionText,
      if (carouselType != null) 'carosel_type': carouselType,
      if (extraData != null) 'extra_data': extraData,
      if (imageUrl != null) 'image_url': imageUrl,
    });
  }

  MappingUserHomeBannerCompanion copyWith({Value<int>? itemId, Value<int>? itemType, Value<String>? title, Value<String>? description, Value<String>? actionTarget, Value<String>? actionText, Value<String>? carouselType, Value<int>? extraData, Value<String>? imageUrl}) {
    return MappingUserHomeBannerCompanion(
      itemId: itemId ?? this.itemId,
      itemType: itemType ?? this.itemType,
      title: title ?? this.title,
      description: description ?? this.description,
      actionTarget: actionTarget ?? this.actionTarget,
      actionText: actionText ?? this.actionText,
      carouselType: carouselType ?? this.carouselType,
      extraData: extraData ?? this.extraData,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (itemType.present) {
      map['item_type'] = Variable<int>(itemType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (actionTarget.present) {
      map['action_target'] = Variable<String>(actionTarget.value);
    }
    if (actionText.present) {
      map['action_text'] = Variable<String>(actionText.value);
    }
    if (carouselType.present) {
      map['carosel_type'] = Variable<String>(carouselType.value);
    }
    if (extraData.present) {
      map['extra_data'] = Variable<int>(extraData.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MappingUserHomeBannerCompanion(')
          ..write('itemId: $itemId, ')
          ..write('itemType: $itemType, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('actionTarget: $actionTarget, ')
          ..write('actionText: $actionText, ')
          ..write('carouselType: $carouselType, ')
          ..write('extraData: $extraData, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }
}

class MappingUserHomeBanner extends Table with TableInfo<MappingUserHomeBanner, HomeBanner> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MappingUserHomeBanner(this.attachedDatabase, [this._alias]);
  final VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>('item_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _itemTypeMeta = const VerificationMeta('itemType');
  late final GeneratedColumn<int> itemType = GeneratedColumn<int>('item_type', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>('title', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _descriptionMeta = const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>('description', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _actionTargetMeta = const VerificationMeta('actionTarget');
  late final GeneratedColumn<String> actionTarget = GeneratedColumn<String>('action_target', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _actionTextMeta = const VerificationMeta('actionText');
  late final GeneratedColumn<String> actionText = GeneratedColumn<String>('action_text', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _carouselTypeMeta = const VerificationMeta('carouselType');
  late final GeneratedColumn<String> carouselType = GeneratedColumn<String>('carosel_type', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _extraDataMeta = const VerificationMeta('extraData');
  late final GeneratedColumn<int> extraData = GeneratedColumn<int>('extra_data', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _imageUrlMeta = const VerificationMeta('imageUrl');
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>('image_url', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [itemId, itemType, title, description, actionTarget, actionText, carouselType, extraData, imageUrl];
  @override
  String get aliasedName => _alias ?? 'mapping_user_home_banner';
  @override
  String get actualTableName => 'mapping_user_home_banner';
  @override
  VerificationContext validateIntegrity(Insertable<HomeBanner> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta, itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    }
    if (data.containsKey('item_type')) {
      context.handle(_itemTypeMeta, itemType.isAcceptableOrUnknown(data['item_type']!, _itemTypeMeta));
    } else if (isInserting) {
      context.missing(_itemTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(_titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(_descriptionMeta, description.isAcceptableOrUnknown(data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('action_target')) {
      context.handle(_actionTargetMeta, actionTarget.isAcceptableOrUnknown(data['action_target']!, _actionTargetMeta));
    } else if (isInserting) {
      context.missing(_actionTargetMeta);
    }
    if (data.containsKey('action_text')) {
      context.handle(_actionTextMeta, actionText.isAcceptableOrUnknown(data['action_text']!, _actionTextMeta));
    } else if (isInserting) {
      context.missing(_actionTextMeta);
    }
    if (data.containsKey('carosel_type')) {
      context.handle(_carouselTypeMeta, carouselType.isAcceptableOrUnknown(data['carosel_type']!, _carouselTypeMeta));
    } else if (isInserting) {
      context.missing(_carouselTypeMeta);
    }
    if (data.containsKey('extra_data')) {
      context.handle(_extraDataMeta, extraData.isAcceptableOrUnknown(data['extra_data']!, _extraDataMeta));
    } else if (isInserting) {
      context.missing(_extraDataMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta, imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId};
  @override
  HomeBanner map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HomeBanner(
      itemId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      itemType: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}item_type'])!,
      title: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      carouselType: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}carosel_type'])!,
      actionTarget: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}action_target'])!,
      actionText: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}action_text'])!,
      extraData: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}extra_data'])!,
      imageUrl: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}image_url'])!,
    );
  }

  @override
  MappingUserHomeBanner createAlias(String alias) {
    return MappingUserHomeBanner(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (item_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MappingUserDirectoryContentCompanion extends UpdateCompanion<DirectoryContent> {
  final Value<int> id;
  final Value<int> directoryId;
  final Value<int> contentId;
  final Value<int> contentTypeId;
  final Value<int> sequence;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  const MappingUserDirectoryContentCompanion({
    this.id = const Value.absent(),
    this.directoryId = const Value.absent(),
    this.contentId = const Value.absent(),
    this.contentTypeId = const Value.absent(),
    this.sequence = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MappingUserDirectoryContentCompanion.insert({
    this.id = const Value.absent(),
    required int directoryId,
    required int contentId,
    required int contentTypeId,
    required int sequence,
    required String createdAt,
    this.updatedAt = const Value.absent(),
  })  : directoryId = Value(directoryId),
        contentId = Value(contentId),
        contentTypeId = Value(contentTypeId),
        sequence = Value(sequence),
        createdAt = Value(createdAt);
  static Insertable<DirectoryContent> custom({
    Expression<int>? id,
    Expression<int>? directoryId,
    Expression<int>? contentId,
    Expression<int>? contentTypeId,
    Expression<int>? sequence,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (directoryId != null) 'directory_id': directoryId,
      if (contentId != null) 'content_id': contentId,
      if (contentTypeId != null) 'content_type_id': contentTypeId,
      if (sequence != null) 'sequence': sequence,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MappingUserDirectoryContentCompanion copyWith({Value<int>? id, Value<int>? directoryId, Value<int>? contentId, Value<int>? contentTypeId, Value<int>? sequence, Value<String>? createdAt, Value<String?>? updatedAt}) {
    return MappingUserDirectoryContentCompanion(
      id: id ?? this.id,
      directoryId: directoryId ?? this.directoryId,
      contentId: contentId ?? this.contentId,
      contentTypeId: contentTypeId ?? this.contentTypeId,
      sequence: sequence ?? this.sequence,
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
    if (directoryId.present) {
      map['directory_id'] = Variable<int>(directoryId.value);
    }
    if (contentId.present) {
      map['content_id'] = Variable<int>(contentId.value);
    }
    if (contentTypeId.present) {
      map['content_type_id'] = Variable<int>(contentTypeId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MappingUserDirectoryContentCompanion(')
          ..write('id: $id, ')
          ..write('directoryId: $directoryId, ')
          ..write('contentId: $contentId, ')
          ..write('contentTypeId: $contentTypeId, ')
          ..write('sequence: $sequence, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class MappingUserDirectoryContent extends Table with TableInfo<MappingUserDirectoryContent, DirectoryContent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MappingUserDirectoryContent(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _directoryIdMeta = const VerificationMeta('directoryId');
  late final GeneratedColumn<int> directoryId = GeneratedColumn<int>('directory_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _contentIdMeta = const VerificationMeta('contentId');
  late final GeneratedColumn<int> contentId = GeneratedColumn<int>('content_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _contentTypeIdMeta = const VerificationMeta('contentTypeId');
  late final GeneratedColumn<int> contentTypeId = GeneratedColumn<int>('content_type_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>('created_at', aliasedName, false, type: DriftSqlType.string, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>('updated_at', aliasedName, true, type: DriftSqlType.string, requiredDuringInsert: false, $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, directoryId, contentId, contentTypeId, sequence, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? 'mapping_user_directory_content';
  @override
  String get actualTableName => 'mapping_user_directory_content';
  @override
  VerificationContext validateIntegrity(Insertable<DirectoryContent> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('directory_id')) {
      context.handle(_directoryIdMeta, directoryId.isAcceptableOrUnknown(data['directory_id']!, _directoryIdMeta));
    } else if (isInserting) {
      context.missing(_directoryIdMeta);
    }
    if (data.containsKey('content_id')) {
      context.handle(_contentIdMeta, contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta));
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('content_type_id')) {
      context.handle(_contentTypeIdMeta, contentTypeId.isAcceptableOrUnknown(data['content_type_id']!, _contentTypeIdMeta));
    } else if (isInserting) {
      context.missing(_contentTypeIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DirectoryContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DirectoryContent(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      directoryId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}directory_id'])!,
      contentId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}content_id'])!,
      contentTypeId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}content_type_id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
      createdAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.options.types.read(DriftSqlType.string, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  MappingUserDirectoryContent createAlias(String alias) {
    return MappingUserDirectoryContent(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)', 'FOREIGN KEY (directory_id) REFERENCES meta_directories(id)'];
  @override
  bool get dontWriteConstraints => true;
}

class MappingSpecificUserDirectoryContentCompanion extends UpdateCompanion<SpecificDirectoryContent> {
  final Value<int> id;
  final Value<int> directoryId;
  final Value<int> contentId;
  final Value<int> contentTypeId;
  final Value<int> sequence;
  const MappingSpecificUserDirectoryContentCompanion({
    this.id = const Value.absent(),
    this.directoryId = const Value.absent(),
    this.contentId = const Value.absent(),
    this.contentTypeId = const Value.absent(),
    this.sequence = const Value.absent(),
  });
  MappingSpecificUserDirectoryContentCompanion.insert({
    this.id = const Value.absent(),
    required int directoryId,
    required int contentId,
    required int contentTypeId,
    required int sequence,
  })  : directoryId = Value(directoryId),
        contentId = Value(contentId),
        contentTypeId = Value(contentTypeId),
        sequence = Value(sequence);
  static Insertable<SpecificDirectoryContent> custom({
    Expression<int>? id,
    Expression<int>? directoryId,
    Expression<int>? contentId,
    Expression<int>? contentTypeId,
    Expression<int>? sequence,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (directoryId != null) 'directory_id': directoryId,
      if (contentId != null) 'content_id': contentId,
      if (contentTypeId != null) 'content_type_id': contentTypeId,
      if (sequence != null) 'sequence': sequence,
    });
  }

  MappingSpecificUserDirectoryContentCompanion copyWith({Value<int>? id, Value<int>? directoryId, Value<int>? contentId, Value<int>? contentTypeId, Value<int>? sequence}) {
    return MappingSpecificUserDirectoryContentCompanion(
      id: id ?? this.id,
      directoryId: directoryId ?? this.directoryId,
      contentId: contentId ?? this.contentId,
      contentTypeId: contentTypeId ?? this.contentTypeId,
      sequence: sequence ?? this.sequence,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (directoryId.present) {
      map['directory_id'] = Variable<int>(directoryId.value);
    }
    if (contentId.present) {
      map['content_id'] = Variable<int>(contentId.value);
    }
    if (contentTypeId.present) {
      map['content_type_id'] = Variable<int>(contentTypeId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MappingSpecificUserDirectoryContentCompanion(')
          ..write('id: $id, ')
          ..write('directoryId: $directoryId, ')
          ..write('contentId: $contentId, ')
          ..write('contentTypeId: $contentTypeId, ')
          ..write('sequence: $sequence')
          ..write(')'))
        .toString();
  }
}

class MappingSpecificUserDirectoryContent extends Table with TableInfo<MappingSpecificUserDirectoryContent, SpecificDirectoryContent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MappingSpecificUserDirectoryContent(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>('id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: false, $customConstraints: 'NOT NULL');
  final VerificationMeta _directoryIdMeta = const VerificationMeta('directoryId');
  late final GeneratedColumn<int> directoryId = GeneratedColumn<int>('directory_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _contentIdMeta = const VerificationMeta('contentId');
  late final GeneratedColumn<int> contentId = GeneratedColumn<int>('content_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _contentTypeIdMeta = const VerificationMeta('contentTypeId');
  late final GeneratedColumn<int> contentTypeId = GeneratedColumn<int>('content_type_id', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  final VerificationMeta _sequenceMeta = const VerificationMeta('sequence');
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>('sequence', aliasedName, false, type: DriftSqlType.int, requiredDuringInsert: true, $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [id, directoryId, contentId, contentTypeId, sequence];
  @override
  String get aliasedName => _alias ?? 'mapping_specific_user_directory_content';
  @override
  String get actualTableName => 'mapping_specific_user_directory_content';
  @override
  VerificationContext validateIntegrity(Insertable<SpecificDirectoryContent> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('directory_id')) {
      context.handle(_directoryIdMeta, directoryId.isAcceptableOrUnknown(data['directory_id']!, _directoryIdMeta));
    } else if (isInserting) {
      context.missing(_directoryIdMeta);
    }
    if (data.containsKey('content_id')) {
      context.handle(_contentIdMeta, contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta));
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('content_type_id')) {
      context.handle(_contentTypeIdMeta, contentTypeId.isAcceptableOrUnknown(data['content_type_id']!, _contentTypeIdMeta));
    } else if (isInserting) {
      context.missing(_contentTypeIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(_sequenceMeta, sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpecificDirectoryContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpecificDirectoryContent(
      id: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      directoryId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}directory_id'])!,
      contentId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}content_id'])!,
      contentTypeId: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}content_type_id'])!,
      sequence: attachedDatabase.options.types.read(DriftSqlType.int, data['${effectivePrefix}sequence'])!,
    );
  }

  @override
  MappingSpecificUserDirectoryContent createAlias(String alias) {
    return MappingSpecificUserDirectoryContent(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)', 'FOREIGN KEY (directory_id) REFERENCES meta_directories(id)'];
  @override
  bool get dontWriteConstraints => true;
}

abstract class _$SmartsellDatabase extends GeneratedDatabase {
  _$SmartsellDatabase(QueryExecutor e) : super(e);
  late final NotificationHistory notificationHistory = NotificationHistory(this);
  late final LookupPresentationCategory lookupPresentationCategory = LookupPresentationCategory(this);
  late final LookupPresentationMaster lookupPresentationMaster = LookupPresentationMaster(this);
  late final LookupPageMaster lookupPageMaster = LookupPageMaster(this);
  late final LookupSectionMaster lookupSectionMaster = LookupSectionMaster(this);
  late final LookupMappingPageToSection lookupMappingPageToSection = LookupMappingPageToSection(this);
  late final LookupMappingSectionToPresentation lookupMappingSectionToPresentation = LookupMappingSectionToPresentation(this);
  late final LookupQuickLinks lookupQuickLinks = LookupQuickLinks(this);
  late final LookupPageMasterImageElements lookupPageMasterImageElements = LookupPageMasterImageElements(this);
  late final LookupPageMasterTextElements lookupPageMasterTextElements = LookupPageMasterTextElements(this);
  late final LookupProductCategory lookupProductCategory = LookupProductCategory(this);
  late final LookupProduct lookupProduct = LookupProduct(this);
  late final LookupProductSection lookupProductSection = LookupProductSection(this);
  late final LookupMappingProductSection lookupMappingProductSection = LookupMappingProductSection(this);
  late final LookupProductBulletlistMultiple lookupProductBulletlistMultiple = LookupProductBulletlistMultiple(this);
  late final LookupProductBulletlistCollateral lookupProductBulletlistCollateral = LookupProductBulletlistCollateral(this);
  late final LookupProductFaq lookupProductFaq = LookupProductFaq(this);
  late final LookupProductBenefitCategory lookupProductBenefitCategory = LookupProductBenefitCategory(this);
  late final LookupProductBenefit lookupProductBenefit = LookupProductBenefit(this);
  late final MetaDirectories metaDirectories = MetaDirectories(this);
  late final MetaPosters metaPosters = MetaPosters(this);
  late final MetaPdfs metaPdfs = MetaPdfs(this);
  late final MetaVideos metaVideos = MetaVideos(this);
  late final MetaPostersImageElements metaPostersImageElements = MetaPostersImageElements(this);
  late final MetaPostersTextElements metaPostersTextElements = MetaPostersTextElements(this);
  late final MetaLanguages metaLanguages = MetaLanguages(this);
  late final MetaDirectoriesLanguage metaDirectoriesLanguage = MetaDirectoriesLanguage(this);
  late final MappingUserHomeDirectoryContent mappingUserHomeDirectoryContent = MappingUserHomeDirectoryContent(this);
  late final MappingUserHomeBanner mappingUserHomeBanner = MappingUserHomeBanner(this);
  late final MappingUserDirectoryContent mappingUserDirectoryContent = MappingUserDirectoryContent(this);
  late final MappingSpecificUserDirectoryContent mappingSpecificUserDirectoryContent = MappingSpecificUserDirectoryContent(this);
  late final SyncDao syncDao = SyncDao(this as SmartsellDatabase);
  late final ProductPresentationDao productPresentationDao = ProductPresentationDao(this as SmartsellDatabase);
  late final DirectoryDao directoryDao = DirectoryDao(this as SmartsellDatabase);
  late final QuickLinksDao quickLinksDao = QuickLinksDao(this as SmartsellDatabase);
  late final ProductsDao productsDao = ProductsDao(this as SmartsellDatabase);
  late final NotificationDao notificationDao = NotificationDao(this as SmartsellDatabase);
  @override
  Iterable<TableInfo<Table, dynamic>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [notificationHistory, lookupPresentationCategory, lookupPresentationMaster, lookupPageMaster, lookupSectionMaster, lookupMappingPageToSection, lookupMappingSectionToPresentation, lookupQuickLinks, lookupPageMasterImageElements, lookupPageMasterTextElements, lookupProductCategory, lookupProduct, lookupProductSection, lookupMappingProductSection, lookupProductBulletlistMultiple, lookupProductBulletlistCollateral, lookupProductFaq, lookupProductBenefitCategory, lookupProductBenefit, metaDirectories, metaPosters, metaPdfs, metaVideos, metaPostersImageElements, metaPostersTextElements, metaLanguages, metaDirectoriesLanguage, mappingUserHomeDirectoryContent, mappingUserHomeBanner, mappingUserDirectoryContent, mappingSpecificUserDirectoryContent];
}
