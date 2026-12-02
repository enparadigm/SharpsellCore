import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/util/get_youtube_thumbnail_url_command.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/video_player/youtube_video_player.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/string_constants.dart';

class VideoPlayerDialog extends StatelessWidget {
  final bool isForDialog;
  final bool isSharable;
  final String description;
  final String url;
  final String thumbnailUrl;
  final String name;

  const VideoPlayerDialog(
      {Key? key,
      required this.description,
      required this.url,
      required this.thumbnailUrl,
      required this.name,
      required this.isForDialog,
      required this.isSharable,})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isForDialog ? Alignment.center : Alignment.topCenter,
      child: Container(
        width: isForDialog ? MediaQuery.of(context).size.width / 2.5 : null,
        decoration: BoxDecoration(
          color: context.theme.white,
          borderRadius: const BorderRadius.all(Radius.circular(4)),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: SmartsellSpacingConstants().xL, right: SmartsellSpacingConstants().s),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isForDialog) SizedBox(height: SmartsellSpacingConstants().l2),
              Row(
                children: [
                  const Expanded(child: SizedBox()),
                  SizedBox(width: SmartsellSpacingConstants().s),
                  if (isSharable)
                    SharpsellButton(
                      label: context.isDesktopBrowser
                          ? SharpsellStringConstants.copyUrlButtonText
                          : SharpsellStringConstants.getShareButtonText(),
                      hierarchy: ButtonHierarchy.filled,
                      leftIcon: Icon(
                        context.isDesktopBrowser
                            ? Icons.download_outlined
                            : Icons.share_outlined,
                      ),
                      onPressed: () {
                        _shareVideo(context);
                      },
                    ),
                  SizedBox(width: SmartsellSpacingConstants().s),
                  if (isForDialog)
                    IconButton(
                      padding: EdgeInsets.only(left: SmartsellSpacingConstants().s, right: SmartsellSpacingConstants().l2),
                      onPressed: () {
                        RouterCommands.pop(context);
                      },
                      icon: Icon(Icons.close_rounded, color: context.theme.black, size: 34,),
                    ),
                ],
              ),
              SizedBox(height: isForDialog ? SmartsellSpacingConstants().tripleXL : SmartsellSpacingConstants().l4),
              Padding(
                padding: EdgeInsets.only(right: isForDialog ? SmartsellSpacingConstants().tripleXL : SmartsellSpacingConstants().fiveXL, left: isForDialog ? SmartsellSpacingConstants().l4 : SmartsellSpacingConstants().fiveXL),
                child: GestureDetector(
                  onTap: () {
                    showVideoPlayerDialog(context: context, url: url, onVideoEnd: () => RouterCommands.pop(context));
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                        child: AspectRatio(
                          aspectRatio: 333 / 187,
                          child: CachedImage(
                            imageUrl: videoThumbnailUrl,
                            fit: BoxFit.cover,
                            cacheManager: FileStore.cache,
                            errorWidget: const ConfigurableImage(
                                  imageName:
                                  'assets/images/Video_thumbnail-min.png',
                                  boxFit: BoxFit.cover,),
                          ),
                        ),
                      ),
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          color: context.theme.brandSecondaryLight,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(SmartsellSpacingConstants().m),
                          child: SvgPicture.asset(
                            'assets/images/ic_play.svg',
                            package: 'sharpsell',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: isForDialog ? EdgeInsets.only(left: SmartsellSpacingConstants().l4, right: SmartsellSpacingConstants().doubleXL,) : EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().fiveXL),
                child: Column(
                  children: [
                    SizedBox(height: SmartsellSpacingConstants().l2),
                    HtmlText(
                      name,
                      style: context.theme.textTheme.secondaryStyle.copyWith(
                        fontSize: 28,
                        color: context.theme.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: SmartsellSpacingConstants().s),
                    HtmlText(
                      description,
                      style: context.theme.textTheme.paragraph1Dark,
                    ),
                  ],
                ),
              ),
              SizedBox(height: isForDialog ? SmartsellSpacingConstants().sixXL : SmartsellSpacingConstants().doubleXL),
            ],
          ),
        ),
      ),
    );
  }

  String get videoThumbnailUrl {
    if (url.contains('.mp4') || url.contains('.m3u8')) {
      return thumbnailUrl;
    } else {
      return GetYoutubeThumbnailUrlCommand().run(url);
    }
  }

  void _shareVideo(
      BuildContext context,
      ) {
    if (context.isDesktopBrowser) {
      Clipboard.setData(ClipboardData(text: url));
      Toast.show(context: context, text: "Video url copied to clipboard");
    } else {
      ActionIntent.shareText(context: context, text: url);
    }
  }
}
