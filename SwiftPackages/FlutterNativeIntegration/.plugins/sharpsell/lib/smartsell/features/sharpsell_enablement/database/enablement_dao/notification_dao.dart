import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/user/notification.dart';

part 'notification_dao.g.dart';

//todo: this file is not used, needs to be removed
@DriftAccessor()
class NotificationDao extends DatabaseAccessor<SmartsellDatabase>
    with _$NotificationDaoMixin {
  final SmartsellDatabase db;

  NotificationDao(this.db) : super(db);

  Future<int> insertNotification(NotificationData data) {
    return into(db.notificationHistory).insert(Notification(
      notificationData: data,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    ),);
  }

  Future<bool> isDirectoryPresent(int directoryId) async {
    final Directory? dir = await (select(db.metaDirectories)
          ..where((t) => t.id.equals(directoryId)))
        .getSingleOrNull();
    return dir != null;
  }

  Future<bool> isPosterPresent(int posterId) async {
    final Poster? poster = await (select(db.metaPosters)
          ..where((t) => t.id.equals(posterId)))
        .getSingleOrNull();
    return poster != null;
  }

  Future<bool> isPdfPresent(int pdfId) async {
    final Pdf? pdf = await (select(db.metaPdfs)
          ..where((t) => t.id.equals(pdfId)))
        .getSingleOrNull();
    return pdf != null;
  }

  Future<bool> isVideoPresent(int videoId) async {
    final Video? video = await (select(db.metaVideos)
          ..where((t) => t.id.equals(videoId)))
        .getSingleOrNull();
    return video != null;
  }
}
