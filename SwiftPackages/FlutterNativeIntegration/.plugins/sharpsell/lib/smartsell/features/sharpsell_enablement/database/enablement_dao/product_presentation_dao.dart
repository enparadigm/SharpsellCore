import 'dart:collection';

import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/presentation_category_with_info.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

part 'product_presentation_dao.g.dart';

@DriftAccessor()
class ProductPresentationDao extends DatabaseAccessor<SmartsellDatabase>
    with _$ProductPresentationDaoMixin {
  final SmartsellDatabase db;

  ProductPresentationDao(this.db) : super(db);

  Future<List<Presentation>> getAllPresentations() {
    return select(db.lookupPresentationMaster).get();
  }

  Future<LinkedHashMap<int, PresentationCategoryWithInfo>>
      getAllCategoriesWithPresentation() async {
    final LinkedHashMap<int, PresentationCategoryWithInfo> result =
        LinkedHashMap();

    final List<PresentationCategory> categories =
        await (select(db.lookupPresentationCategory)
              ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
            .get();

    for (final PresentationCategory category in categories) {
      final List<Presentation> presentation =
          await (select(db.lookupPresentationMaster)
                ..where((t) => t.categoryId.equals(category.id))
                ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
              .get();
      final int key = category.id;
      if (presentation.isNotEmpty) {
        final PresentationCategoryWithInfo value = PresentationCategoryWithInfo(
          category: category,
          presentation: presentation,
        );
        result[key] = value;
      }
    }

    return result;
  }

  Future<List<SectionWithInfo>> getAllSectionsForPresentation({
    required int presentationId,
  }) async {
    final section = db.lookupSectionMaster;
    final mapping = db.lookupMappingSectionToPresentation;
    final query = select(section)
        .join([innerJoin(mapping, section.id.equalsExp(mapping.sectionId))])
          ..where(mapping.presentationId.equals(presentationId))
          ..orderBy([OrderingTerm(expression: mapping.defaultPosition)]);

    final list = await query.get();

    return list.map((row) {
      return SectionWithInfo(
        section: row.readTable(section),
        sectionInfo: row.readTable(mapping),
      );
    }).toList();
  }

  Future<List<PageWithInfo>> getAllPagesForSection({
    required int sectionId,
  }) async {
    final page = db.lookupPageMaster;
    final mapping = db.lookupMappingPageToSection;
    final texts = db.lookupPageMasterTextElements;
    final images = db.lookupPageMasterImageElements;

    final query = select(page)
        .join([innerJoin(mapping, page.id.equalsExp(mapping.pageId))])
          ..where(mapping.sectionId.equals(sectionId))
          ..orderBy([OrderingTerm(expression: mapping.positionInSection)]);

    final list = await query.get();

    final List<PageWithInfo> result = [];
    for (final row in list) {
      final Page pageObj = row.readTable(page);

      final List<PageTextElement> textElements = await (select(texts)
            ..where((t) => t.pageId.equals(pageObj.id)))
          .get();

      final List<PageImageElement> imageElements = await (select(images)
            ..where((t) => t.pageId.equals(pageObj.id)))
          .get();

      result.add(PageWithInfo(
        page: pageObj,
        textElements: textElements,
        imageElements: imageElements,
      ),);
    }

    return result;
  }
}
