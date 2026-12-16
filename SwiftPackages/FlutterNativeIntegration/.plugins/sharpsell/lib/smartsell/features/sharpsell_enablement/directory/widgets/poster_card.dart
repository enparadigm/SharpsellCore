import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

class PosterCard extends StatefulWidget {
  final PosterWithInfo posterWithInfo;
  final DirectoryWithInfo directoryWithInfo;

  const PosterCard(this.posterWithInfo, this.directoryWithInfo, {Key? key}) : super(key: key);

  @override
  _PosterCardState createState() => _PosterCardState();
}

class _PosterCardState extends State<PosterCard> {
  bool isLoading = false;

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
          key: ValueKey<String>("posterItem${widget.posterWithInfo.poster.id}"),
          clipBehavior: Clip.none,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.0),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(4.0)),
            child: isLoading
                ? Stack(
                    children: <Widget>[
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                context.theme.darkGrey,
                                context.theme.lightGrey,
                              ],
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                            ),
                          ),
                        ),
                      ),
                      const Center(child: CircularLoader()),
                    ],
                  )
                : Stack(
                    children: [
                      Positioned.fill(
                        child: InkWell(
                          onTap: () {
                            _goToPosterView(viewModel);
                          },
                          child: CachedImage(
                            imageUrl: widget.posterWithInfo.getThumbnailUrl(),
                            fit: BoxFit.cover,
                            memCacheHeight: 304,
                            cacheManager: FileStore.contentCache,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: InkWell(
                          onTap: () {
                            _goToPosterView(viewModel);
                          },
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
                                      viewModel.getName(widget.posterWithInfo),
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
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: context.theme.black.withOpacity(0.7),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(4.0),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: SmartsellSpacingConstants.spacing4,
                                vertical: SmartsellSpacingConstants.spacing2,
                              ),
                              margin: EdgeInsets.only(
                                top: SmartsellSpacingConstants.spacing4,
                                right: SmartsellSpacingConstants.spacing2,
                              ),
                              child: Text(
                                "Poster",
                                style: context.theme.textTheme.paragraph1Light,
                              ),
                            ),
                            // SizedBox(width: SmartsellSpacingConstants().xS),
                            InkWell(
                              onTap: _refreshPoster,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: context.theme.black.withOpacity(0.7),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(4.0),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: SmartsellSpacingConstants.spacing4,
                                  vertical: SmartsellSpacingConstants.spacing4,
                                ),
                                margin: EdgeInsets.only(
                                    top: SmartsellSpacingConstants.spacing4, right: SmartsellSpacingConstants.spacing4,),
                                child: Icon(
                                  Icons.sync,
                                  color: context.theme.white,
                                  size: 19,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _goToPosterView(DirectoryViewModel viewModel) async {
    RouterCommands.pushMcPoster(
      context: context,
      onlyForSharing: "false",
      onlyForPersonalisation: "false",
      contentSource: widget.directoryWithInfo.directory.name,
      posterId: widget.posterWithInfo.poster.id.toString(),
      directoryId: widget.directoryWithInfo.directory.id.toString(),
      extra: const SkipPluginSync(),
    );
  }

  Future<void> _refreshPoster() async {
    if (!await SharpsellApiService().isInternetConnected()) {
      Toast.show(context: context, text: "Please check your internet connection or connect to wifi");
      return;
    }
    setState(() {
      isLoading = true;
    });
    await FileStore.contentCache.download(
      widget.posterWithInfo.getThumbnailUrl(),
    );
    setState(() {
      isLoading = false;
    });
  }
}
