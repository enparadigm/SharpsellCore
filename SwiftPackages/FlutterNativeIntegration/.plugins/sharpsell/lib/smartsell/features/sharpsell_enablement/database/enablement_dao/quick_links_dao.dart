import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

part 'quick_links_dao.g.dart';

@DriftAccessor()
class QuickLinksDao extends DatabaseAccessor<SmartsellDatabase>
    with _$QuickLinksDaoMixin {
  final SmartsellDatabase db;

  QuickLinksDao(this.db) : super(db);

  Future<List<QuickLink>> getQuickLinks() {
    return  (select(db.lookupQuickLinks)
      ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
        .get();
  }
}
