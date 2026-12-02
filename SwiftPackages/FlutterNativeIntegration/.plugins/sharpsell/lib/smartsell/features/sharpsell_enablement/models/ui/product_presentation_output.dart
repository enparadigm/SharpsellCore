import 'dart:typed_data';

import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class ProductPresentationOutput {
  final Presentation presentation;
  final int categoryId;
  final String categoryName;
  final List<PageWithInfo> pagesWithInfo;
  final String inputOne;
  final String inputTwo;
  final Uint8List? inputLogo;
  final bool shouldShowWhatsappShare;

  ProductPresentationOutput({
    required this.presentation,
    required this.pagesWithInfo,
    required this.inputOne,
    required this.inputTwo,
    required this.inputLogo,
    required this.categoryId,
    required this.categoryName,
    this.shouldShowWhatsappShare = false,
  });
}
