import 'dart:io';

import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class PageWithInfo {
  final Page page;
  final List<PageTextElement> textElements;
  final List<PageImageElement> imageElements;
  File? bgFile;
  String? bgFileUrl;

  PageWithInfo({
    required this.page,
    required this.textElements,
    required this.imageElements,
  });

  // for logging
  Map<String, dynamic> toJson() {
    return {
      'pageMaster': page.toJson(),
      'bgFile': bgFile?.path,
      'bgFileUrl': bgFileUrl,
    };
  }
}
