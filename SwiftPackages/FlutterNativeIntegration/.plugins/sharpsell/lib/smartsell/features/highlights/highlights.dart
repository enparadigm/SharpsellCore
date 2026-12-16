import 'dart:collection';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/shimer_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/models/network/highlights_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell_design_library/app/tokens/app_spacing.dart';

class Highlights extends StatefulWidget {
  final NewHomeScreenBody selectedWidgetDetails;
  final bool isInitState;
  double cornerRadius;
  double childCornerRadius;
  List<BoxShadow>? shadow;

  Highlights(
      {super.key,
      required this.selectedWidgetDetails,
      this.isInitState = false,
      required this.cornerRadius,
      required this.childCornerRadius,
      this.shadow});

  @override
  State<Highlights> createState() => _HighlightsState();
}

class _HighlightsState extends State<Highlights> {
  ScrollController scrollController = ScrollController();

  bool isStart = true;
  bool isEnd = false;

  List<Highlight> highlightResponseData = [];
  late SyncViewModel syncViewModel;

  @override
  void initState() {
    scrollController.addListener(_scrollListener);
    if (!SharpsellPreference().getIsDummyHome) {
      syncViewModel = context.read<SyncViewModel>();
    }
    super.initState();
  }

  @override
  void dispose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    try {
      if (!scrollController.hasClients) return;

      if (scrollController.offset >=
              scrollController.position.maxScrollExtent &&
          !scrollController.position.outOfRange) {
        setState(() {
          isEnd = true;
        });
      } else {
        setState(() {
          isEnd = false;
        });
      }
      if (scrollController.offset <=
              scrollController.position.minScrollExtent &&
          !scrollController.position.outOfRange) {
        setState(() {
          isStart = true;
        });
      } else {
        setState(() {
          isStart = false;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> getHighlights() async {
    if (!SharpsellPreference().getIsDummyHome) {
      if (widget.selectedWidgetDetails.tags.isNotEmpty) {
        final List<String> tags = widget.selectedWidgetDetails.tags.split(",");
        final set2 = tags.toSet();
        highlightResponseData = syncViewModel
                .highlightResponse.value?.data.highlights
                .where((element) => element.tags.split(",").any(set2.contains))
                .toList() ??
            [];
      } else {
        highlightResponseData =
            syncViewModel.highlightResponse.value?.data.highlights ?? [];
      }
    } else {
      highlightResponseData = [
        Highlight(
          id: 1,
          headline: "Highlight 1",
          imageUrl: "",
          targetUrl: "",
          tags: "",
          state: "",
          priority: "",
          createdAt: "",
          updatedAt: "",
          name: "",
        ),
        Highlight(
          id: 2,
          headline: "Highlight 2",
          imageUrl: "",
          targetUrl: "",
          tags: "",
          state: "",
          priority: "",
          createdAt: "",
          updatedAt: "",
          name: "",
        ),
        Highlight(
          id: 3,
          headline: "Highlight 3",
          imageUrl: "",
          targetUrl: "",
          tags: "",
          state: "",
          priority: "",
          createdAt: "",
          updatedAt: "",
          name: "",
        ),
        Highlight(
          id: 4,
          headline: "Highlight 4",
          imageUrl: "",
          targetUrl: "",
          tags: "",
          state: "",
          priority: "",
          createdAt: "",
          updatedAt: "",
          name: "",
        ),
      ];
    }

    Future.delayed(Duration.zero, () => _scrollListener());
  }

  @override
  Widget build(BuildContext context) {
    getHighlights();
    if (highlightResponseData.isEmpty && !widget.isInitState)
      return Container();
    final viewModel = context.select((HomeViewModel model) => model);
    return ShimmerWidget(
      isLoading: widget.isInitState,
      baseColor: context.theme.brandSecondaryLight,
      highlightColor: context.theme.lightGrey,
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
        decoration: BackgroundHelper.getDecoration(
                widget.selectedWidgetDetails.background, context)
            ?.copyWith(
          borderRadius: BorderRadius.all(Radius.circular(widget.cornerRadius)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.selectedWidgetDetails.heading.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 0, 12),
                child: Text(
                  widget.selectedWidgetDetails.heading,
                  style: context.theme.textTheme.heading3Dark.withColor(
                    BackgroundHelper.getColor(
                      widget.selectedWidgetDetails.fontColor!,
                      context,
                    ),
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            Stack(
              children: [
                SingleChildScrollView(
                  controller: scrollController,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:
                        List.generate(highlightResponseData.length, (index) {
                      final highlight = highlightResponseData[index];
                      //Keys must be unique amongst the Elements with the same parent.
                      // //https://api.flutter.dev/flutter/foundation/Key-class.html
                      return Container(
                        padding: EdgeInsets.zero,
                        child: GestureDetector(
                          key: ValueKey(highlight.appLink?.name),
                          onTap: () {
                            if (!widget.isInitState &&
                                !SharpsellPreference().getIsDummyHome) {
                              final HashMap<String, dynamic> eventProperty =
                                  HashMap();
                              eventProperty[Analytics.propertyHighlightName] =
                                  highlight.name;
                              eventProperty[Analytics.propertyHighlightId] =
                                  highlight.id;
                              eventProperty[Analytics.propertyHnBTargetUrl] =
                                  highlight.targetUrl;
                              eventProperty[Analytics.propertyHnBHeadline] =
                                  highlight.headline;
                              eventProperty[Analytics.propertyHnBPriority] =
                                  highlight.priority;
                              eventProperty[Analytics.propertyHnBTags] =
                                  highlight.tags;
                              eventProperty[Analytics.propertyPluginHeader] =
                                  Utility().getPluginHeader(
                                      WidgetName.highlights.name);
                              eventProperty[Analytics.propertyPluginName] =
                                  Utility().getPluginName(
                                      WidgetName.highlights.name);
                              if (highlight.appLink != null) {
                                final Map<String, dynamic> appLinkMap =
                                    highlight.appLink!.toJson();
                                appLinkMap[Analytics.propertyAppLinkName] =
                                    highlight.appLink!.name;
                                appLinkMap[
                                        Analytics.propertyAppLinkDisplayName] =
                                    highlight.appLink!.displayName;
                                eventProperty.addAll(appLinkMap);
                              }
                              context.analytics.sendEvent(
                                  Analytics.eventHighlightClick, eventProperty);
                              if (highlight.appLink != null) {
                                viewModel.navigate(
                                  context: context,
                                  selectedWidget:
                                      widget.selectedWidgetDetails.copyWith(
                                    heading: highlight.appLink?.displayName,
                                    appLink: highlight.appLink,
                                    appLinkId: highlight.appLink?.appLinkId,
                                  ),
                                );
                              } else {
                                Toast.show(
                                    context: context,
                                    text: "No actions or links mapped");
                              }
                            }
                          },
                          child: Container(
                            width: 144,
                            margin: EdgeInsets.only(
                              left: AppSpacing.spacing16,
                              right:
                                  (index == highlightResponseData.length - 1)
                                      ? AppSpacing.spacing16
                                      : 0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (SharpsellPreference().getIsDummyHome)
                                  Container(
                                    width: 144,
                                    height: 160,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            widget.childCornerRadius),
                                      ),
                                    ),
                                    child: Image.asset(
                                        "assets/images/highlight-thumbnail.png",
                                        package: "sharpsell",
                                        width: 144,
                                        height: 160,
                                        fit: BoxFit.cover),
                                  )
                                else
                                  CachedNetworkImage(
                                    imageUrl: highlight.imageUrl,
                                    alignment: Alignment.topLeft,
                                    imageBuilder: (context, imageProvider) =>
                                        Container(
                                      width: 144,
                                      height: 160,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(
                                                widget.childCornerRadius)),
                                        image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                                  ),
                                if (highlight.headline.trim().isNotEmpty) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    highlight.headline,
                                    style: context
                                        .theme.textTheme.paragraph3Dark
                                        .withColor(
                                      BackgroundHelper.getColor(
                                        widget.selectedWidgetDetails.fontColor!,
                                        context,
                                      ),
                                    ),
                                    softWrap: true,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                if (highlightResponseData.isNotEmpty) ...[
                  if (!isStart)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 160,
                        padding: const EdgeInsets.only(left: 12),
                        child: InkWell(
                          onTap: () {
                            if (scrollController.hasClients) {
                              scrollController.animateTo(
                                scrollController.offset - 200,
                                duration: const Duration(
                                  milliseconds: 500,
                                ),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              shape: BoxShape.circle,
                              boxShadow: widget.shadow,
                            ),
                            child: CircleAvatar(
                              backgroundColor: Colors.white.withOpacity(0.7),
                              maxRadius: 16,
                              child: Icon(
                                Icons.chevron_left_rounded,
                                color: context.theme.darkGrey,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (!isEnd)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        height: 160,
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                          onTap: () {
                            if (scrollController.hasClients) {
                              scrollController.animateTo(
                                scrollController.offset + 200,
                                duration: const Duration(
                                  milliseconds: 500,
                                ),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              shape: BoxShape.circle,
                              boxShadow: widget.shadow,
                            ),
                            child: CircleAvatar(
                              backgroundColor: Colors.white.withOpacity(0.7),
                              maxRadius: 16,
                              child: Icon(
                                Icons.chevron_right_rounded,
                                color: context.theme.darkGrey,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
