import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class ProductSectionWithInfo {
  late final ProductSection section;
  late final dynamic info;

  ProductSectionWithInfo.salesPitch({
    required ProductSection sectionArg,
    required ProductBulletCollateral infoArg,
  }) {
    section = sectionArg;
    info = infoArg;
  }

  ProductSectionWithInfo.others({
    required ProductSection sectionArg,
    required List<ProductBulletMultiple> infoArg,
  }) {
    section = sectionArg;
    info = infoArg;
  }

  ProductSectionWithInfo.faqs({
    required ProductSection sectionArg,
    required List<ProductFAQ> infoArg,
  }) {
    section = sectionArg;
    info = infoArg;
  }

  ProductSectionWithInfo.performance({
    required ProductSection sectionArg,
    required List<ProductBenefitInputData> infoArg,
  }) {
    section = sectionArg;
    info = infoArg;
  }

  SectionType get type => section.type;
}
