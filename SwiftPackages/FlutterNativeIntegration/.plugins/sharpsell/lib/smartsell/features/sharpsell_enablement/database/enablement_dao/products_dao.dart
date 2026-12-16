import 'dart:collection';

import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

part 'products_dao.g.dart';

@DriftAccessor()
class ProductsDao extends DatabaseAccessor<SmartsellDatabase>
    with _$ProductsDaoMixin {
  final SmartsellDatabase db;

  ProductsDao(this.db) : super(db);

  Future<LinkedHashMap<int, ProductCategoryWithInfo>>
      getAllCategoriesWithProducts() async {
    final LinkedHashMap<int, ProductCategoryWithInfo> result = LinkedHashMap();

    final List<ProductCategory> categories =
        await (select(db.lookupProductCategory)
              ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
            .get();

    for (final ProductCategory category in categories) {
      final List<Product> products = await (select(db.lookupProduct)
            ..where((t) => t.categoryId.equals(category.id))
            ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
          .get();
      final int key = category.id;
      if (products.isNotEmpty) {
        final ProductCategoryWithInfo value = ProductCategoryWithInfo(
          category: category,
          products: products,
        );
        result[key] = value;
      }
    }

    return result;
  }

  Future<ProductCategory?> getCategoryFromId(int id) async {

    final ProductCategory? category = await (select(db.lookupProductCategory)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    return category;
  }

  Future<Product?> getProductFromId(int id) async {

    final Product? product = await (select(db.lookupProduct)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    return product;
  }

  Future<List<ProductSectionWithInfo>> getProductDetails({
    required int productId,
  }) async {
    final mappingT = db.lookupMappingProductSection;
    final sectionT = db.lookupProductSection;

    final query = select(sectionT)
        .join([innerJoin(mappingT, sectionT.id.equalsExp(mappingT.sectionId))])
          ..where(mappingT.productId.equals(productId))
          ..orderBy([OrderingTerm(expression: mappingT.sequence)]);

    final list = await query.get();

    final List<ProductSectionWithInfo> result = [];

    for (final row in list) {
      final ProductSection section = row.readTable(sectionT);
      switch (section.type) {
        case SectionType.salesPitch:
          final ProductBulletCollateral? sp =
              await _getSalesPitch(sectionId: section.id);
          if (sp != null) {
            result.add(ProductSectionWithInfo.salesPitch(
              sectionArg: section,
              infoArg: sp,
            ),);
          }
          break;
        case SectionType.performance:
          final List<ProductBenefitInputData> benefitCategories =
              await _getProductBenefitCategories(sectionId: section.id);
          if (benefitCategories.isNotEmpty) {
            result.add(ProductSectionWithInfo.performance(
              sectionArg: section,
              infoArg: benefitCategories,
            ),);
          }
          break;
        case SectionType.others:
          final List<ProductBulletMultiple> others =
              await _getOthers(sectionId: section.id);
          if (others.isNotEmpty) {
            result.add(ProductSectionWithInfo.others(
              sectionArg: section,
              infoArg: others,
            ),);
          }
          break;
        case SectionType.faqs:
          final List<ProductFAQ> faqs = await _getFAQs(sectionId: section.id);
          if (faqs.isNotEmpty) {
            result.add(ProductSectionWithInfo.faqs(
              sectionArg: section,
              infoArg: faqs,
            ),);
          }
          break;
      }
    }
    return result;
  }

  Future<ProductBulletCollateral?> _getSalesPitch({required int sectionId}) {
    return (select(db.lookupProductBulletlistCollateral)
          ..where((t) => t.sectionId.equals(sectionId)))
        .getSingleOrNull();
  }

  Future<List<ProductBulletMultiple>> _getOthers({required int sectionId}) {
    return (select(db.lookupProductBulletlistMultiple)
          ..where((t) => t.sectionId.equals(sectionId))
          ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
        .get();
  }

  Future<List<ProductFAQ>> _getFAQs({required int sectionId}) async {
    return (select(db.lookupProductFaq)
          ..where((t) => t.sectionId.equals(sectionId))
          ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
        .get();
  }

  Future<List<ProductBenefitInputData>> _getProductBenefitCategories({
    required int sectionId,
  }) async {
    final List<ProductBenefitInputData> res = [];

    final List<ProductBenefitCategory> categories =
        await (select(db.lookupProductBenefitCategory)
              ..where((t) => t.sectionId.equals(sectionId))
              ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
            .get();

    for (final category in categories) {
      final List<ProductBenefit> benefits =
          await (select(db.lookupProductBenefit)
                ..where((t) => t.sectionId.equals(sectionId))
                ..where((t) => t.benefitCategoryId.equals(category.id))
                ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
              .get();
      if (benefits.isNotEmpty) {
        res.add(ProductBenefitInputData(
          categoryWithParams: ProductBenefitCategoryWithParams(category),
          benefitsWithParams:
              benefits.map((e) => ProductBenefitWithParams(e)).toList(),
        ),);
      }
    }

    return res;
  }

  Future<ProductBulletMultiple?> getAboutCompanyPage({
    required int sectionId,
  }) async {
    final List<ProductBulletMultiple> list = await _getOthers(
      sectionId: sectionId,
    );
    if (list.isEmpty) return null;
    return list.first;
  }
}
