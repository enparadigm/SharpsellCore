import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class SectionWithInfo {
  final Section section;
  final SectionToPresentation sectionInfo;

  SectionWithInfo({
    required this.section,
    required this.sectionInfo,
  });

  //for logging
  Map<String, dynamic> toJson() {
    return {
      'sectionMaster': section.toJson(),
      'sectionInfo': sectionInfo.toJson(),
    };
  }
}
