import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/database/analytics_db_shared.dart';
import 'package:sharpsell/smartsell/database/dao/analytics_dao.dart';

part 'analytics_events.g.dart';

class Events extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get content => text()();

  BoolColumn get isUploaded => boolean().withDefault(const Constant(false))();
}

/// LMS Track table: same schema as [Events] for direct-event fallback to batch.
class LmsTrackEvents extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get content => text()();

  BoolColumn get isUploaded => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [Events, LmsTrackEvents], daos: [AnalyticsDao, LmsTrackDao])
class AnalyticsDb extends _$AnalyticsDb {
  AnalyticsDb._() : super(openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 3) {
            await m.createTable(lmsTrackEvents);
          }
        },
      );
}

class OpenAnalyticsDb {
  static final OpenAnalyticsDb _singleton = OpenAnalyticsDb._internal();
  late AnalyticsDb _db;

  factory OpenAnalyticsDb() {
    return _singleton;
  }

  OpenAnalyticsDb._internal() {
    _db = AnalyticsDb._();
  }

  static AnalyticsDb get db => OpenAnalyticsDb()._db;
}
