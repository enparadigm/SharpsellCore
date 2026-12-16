import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

abstract class Content {
  String getNameForLanguage(int appLanguageId);

  int getLanguageId();

  String getName();

  String getThumbnailUrl();

  ContentType getType();

  String getFileDownloadUrl();
}
