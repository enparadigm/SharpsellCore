import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class PresentationCategoryWithInfo {
  final PresentationCategory category;
  final List<Presentation> presentation;

  PresentationCategoryWithInfo({
    required this.category,
    required this.presentation,
  });

  PresentationCategoryWithInfo copyWithFilteredList({
    required List<Presentation> filteredProducts,
  }) {
    return PresentationCategoryWithInfo(
      category: category,
      presentation: filteredProducts,
    );
  }
}
