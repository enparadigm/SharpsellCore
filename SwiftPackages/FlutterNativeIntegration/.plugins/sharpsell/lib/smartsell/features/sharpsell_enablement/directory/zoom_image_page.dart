import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/poster_with_info.dart';
import 'package:sharpsell/standard_components/utility.dart';

class ZoomImagePage extends StatefulWidget {
  final PosterWithInfo poster;
  final bool isScreenshotEnabled;
  final String contentLanguageForPOTD;

  const ZoomImagePage({
    Key? key,
    required this.poster,
    required this.isScreenshotEnabled,
    required this.contentLanguageForPOTD,
  }) : super(key: key);

  @override
  State<ZoomImagePage> createState() => _ZoomImagePageState();
}

class _ZoomImagePageState extends State<ZoomImagePage> {
  @override
  void initState() {
    super.initState();
    sendAnalyticsEvent();
  }

  Future<void> sendAnalyticsEvent() async {
    final eventProperty = HashMap<String, dynamic>();
    eventProperty.addAll({
      Analytics.propertyContentId: widget.poster.id,
      Analytics.propertyContentName: widget.poster.poster.name,
      Analytics.propertyContentType: Analytics.contentTypePoster,
      Analytics.propertyContentLanguage: widget.contentLanguageForPOTD,
      Analytics.propertyViewContentSource: Analytics.contentFromPosterOfTheDay,
    });
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.poster_of_the_day.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.poster_of_the_day.name);
    Analytics().sendEvent(Analytics.eventViewContent, eventProperty);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isScreenshotEnabled) {
      NativeChannel.enableScreenShotBasedOnGlobalValue();
    } else {
      NativeChannel.disableScreenShot();
    }
    return Material(
      child: Stack(
        children: <Widget>[
          PhotoView.customChild(
            child: CachedImage(
              imageUrl: widget.poster.getThumbnailUrl(),
              cacheManager: FileStore.contentCache,
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(bottom: SmartsellSpacingConstants().l1),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "You can Zoom and Pan for details\nPress back once you're done",
                    style: context.theme.textTheme.primaryStyle.copyWith(
                      color: context.theme.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: context.theme.white,
              ),
              onPressed: () {
                RouterCommands.pop(context);
              },
              padding: EdgeInsets.only(left: SmartsellSpacingConstants().l1),
            ),
          ),
        ],
      ),
    );
  }
}
