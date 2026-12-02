import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/poster_with_info.dart';

class PosterPersonalisationInfo {
  final bool onlyForSharing;
  final bool onlyForPersonalisation;
  final String posterLanguage;
  final String contentSource;
  final bool isScreenshotEnabled;
  final bool isConfidential;
  final PosterWithInfo poster;

  PosterPersonalisationInfo({
    required this.poster,
    required this.onlyForSharing,
    required this.onlyForPersonalisation,
    required this.posterLanguage,
    required this.contentSource,
    required this.isScreenshotEnabled,
    required this.isConfidential,
  });
}
