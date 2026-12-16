import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class DirectoryWithInfo implements Content {
  final Directory directory;
  final Map<int, DirectoryLanguage> regionalNames;
  List<Content> childContent = [];

  DirectoryWithInfo({
    required this.directory,
    required this.regionalNames,
  });

  DirectoryWithInfo copyWithFilteredList({
    required List<Content> childContent,
  }) {
    return DirectoryWithInfo(
      directory: directory,
      regionalNames: regionalNames,
    )..childContent = List.from(childContent);
  }

  @override
  String getNameForLanguage(int appLanguageId) {
    if (regionalNames[appLanguageId] != null) {
      final String? regName = regionalNames[appLanguageId]?.name;
      if (regName != null && regName.isNotEmpty) {
        return regName;
      }
    }
    return directory.name;
  }

  @override
  int getLanguageId() {
    // directories don't belong to a single language like other content types
    // hence returning 4 which stand for others
    return 4;
  }

  @override
  String getName() {
    return directory.name;
  }

  @override
  String getThumbnailUrl() {
    return "${directory.thumbnailUrl}?version=${directory.imageVersion}";
  }

  @override
  ContentType getType() {
    return ContentType.directory;
  }

  @override
  String getFileDownloadUrl() {
    return getThumbnailUrl();
  }
}
