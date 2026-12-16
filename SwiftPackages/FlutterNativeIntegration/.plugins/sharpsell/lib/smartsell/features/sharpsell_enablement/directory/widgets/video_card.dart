import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/directory_with_info.dart';

class VideoCard extends StatelessWidget {
  final Video video;
  final DirectoryWithInfo directoryWithInfo;

  const VideoCard(this.video, this.directoryWithInfo, {Key? key}) : super(key: key);

  Size _textSize(String text, TextStyle style) {
    final TextPainter textPainter =
        TextPainter(text: TextSpan(text: text, style: style), maxLines: 1, textDirection: TextDirection.ltr)
          ..layout(maxWidth: 112);
    return textPainter.size;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((DirectoryViewModel model) => model);
    return SizedBox(
      height: 160,
      width: 120,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: context.theme.black.withOpacity(0.1),
              blurRadius: 10,
            ),
          ],
        ),
        child: Card(
          key: ValueKey<String>("videoItem${video.id}"),
          clipBehavior: Clip.none,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.0),
          ),
          child: InkWell(
            onTap: () {
              RouterCommands.pushMcVideo(
                context: context,
                id: video.id.toString(),
                directoryId: directoryWithInfo.directory.id.toString(),
                contentSource: viewModel.getName(directoryWithInfo),
                extra: const SkipPluginSync(),
              );
            },
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(4.0)),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CachedImage(
                      imageUrl: video.getThumbnailUrl(),
                      fit: BoxFit.cover,
                      memCacheHeight: 304,
                      cacheManager: FileStore.contentCache,
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Column(
                      children: [
                        const Spacer(),
                        Container(
                          constraints: const BoxConstraints(minHeight: 40),
                          width: double.infinity,
                          // height: 54,
                          color: context.theme.fullBlack.withOpacity(0.7),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SmartsellSpacingConstants.spacing4,
                              vertical: SmartsellSpacingConstants.spacing2,
                            ),
                            child: Container(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                // 'keep growing the container from the bottom till it reaches the tag then we will truncate with ellipsis like this...',
                                viewModel.getName(video),
                                style: context.theme.textTheme.paragraph2Light,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 130 ~/ _textSize('ABC', context.theme.textTheme.paragraph2Light).height,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.theme.black.withOpacity(0.7),
                        borderRadius: const BorderRadius.all(Radius.circular(4.0)),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: SmartsellSpacingConstants.spacing4,
                        // vertical: SmartsellSpacingConstants.spacing2,
                      ),
                      margin: EdgeInsets.only(
                        top: SmartsellSpacingConstants.spacing4,
                        right: SmartsellSpacingConstants.spacing4,
                      ),
                      child: Text(
                        "Video",
                        style: context.theme.textTheme.paragraph1Light,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
