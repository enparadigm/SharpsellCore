import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/database/analytics_events.dart';

part 'analytics_dao.g.dart';

@DriftAccessor(tables: [Events])
class AnalyticsDao extends DatabaseAccessor<AnalyticsDb>
    with _$AnalyticsDaoMixin {
  AnalyticsDb db;

  AnalyticsDao(this.db) : super(db);

  Stream<List<Event>> getEventsStream() {
    return select(events).watch();
  }

  Future<List> get allEvents => select(events).get();

  Future<List<Event>> getFirst50Events() {
    deleteUploadedEvents();
    return (select(events)
          ..orderBy([
            (e) => OrderingTerm(expression: e.id),
          ])..limit(50))
        .get();
  }

  Future<int> insertEvent(String data) {
    return into(db.events).insert(EventsCompanion(content: Value(data)));
  }

  Future<int> markAsUploaded({required String target}) async {
    return (update(events)..where((e) => e.content.equals(target)))
        .write(const EventsCompanion(isUploaded: Value(true)));
  }

  Future deleteUploadedEvents() {
    return (delete(events)..where((e) => e.isUploaded.equals(true))).go();
  }
}

@DriftAccessor(tables: [LmsTrackEvents])
class LmsTrackDao extends DatabaseAccessor<AnalyticsDb>
    with _$LmsTrackDaoMixin {
  AnalyticsDb db;

  LmsTrackDao(this.db) : super(db);

  Future<List<LmsTrackEvent>> getFirst50Events() {
    deleteUploadedEvents();
    return (select(lmsTrackEvents)
          ..orderBy([
            (e) => OrderingTerm(expression: e.id),
          ])
          ..limit(50))
        .get();
  }

  Future<int> insertEvent(String data) {
    return into(db.lmsTrackEvents)
        .insert(LmsTrackEventsCompanion(content: Value(data)));
  }

  Future<int> markAsUploaded({required String target}) async {
    return (update(lmsTrackEvents)
          ..where((e) => e.content.equals(target)))
        .write(const LmsTrackEventsCompanion(isUploaded: Value(true)));
  }

  Future deleteUploadedEvents() {
    return (delete(lmsTrackEvents)
          ..where((e) => e.isUploaded.equals(true)))
        .go();
  }
}
