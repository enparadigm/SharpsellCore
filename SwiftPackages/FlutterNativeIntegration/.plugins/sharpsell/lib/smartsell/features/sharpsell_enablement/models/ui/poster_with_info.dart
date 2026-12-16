import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class PosterWithInfo implements Content {
  final Poster poster;
  final List<PosterImageElement> posterImageElements;
  final List<PosterTextElement> posterTextElements;

  PosterWithInfo({
    required this.poster,
    required this.posterImageElements,
    required this.posterTextElements,
  });

  int get id => poster.id;

  @override
  int getLanguageId() {
    return poster.languageId;
  }

  @override
  String getName() {
    return poster.name;
  }

  @override
  String getNameForLanguage(int appLanguageId) {
    if (poster.languageId == appLanguageId) {
      final String? regName = poster.regName;
      if (regName != null && regName.isNotEmpty) {
        return regName;
      }
    }
    return poster.name;
  }

  @override
  String getThumbnailUrl() {
    return "${poster.thumbnailUrl}?version=${poster.imageVersion}";
  }

  @override
  ContentType getType() {
    return ContentType.poster;
  }

  @override
  String getFileDownloadUrl() {
    return getThumbnailUrl();
  }
}
