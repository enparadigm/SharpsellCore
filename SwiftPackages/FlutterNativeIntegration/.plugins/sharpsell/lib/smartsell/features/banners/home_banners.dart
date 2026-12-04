import 'dart:collection';

import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/shimer_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/models/network/banners_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/standard_components/utility.dart';

class HomeBanners extends StatefulWidget {
  final NewHomeScreenBody selectedWidgetDetails;
  bool isInitState;
  double cornerRadius;
  List<BoxShadow>? shadow;

  HomeBanners(
      {Key? key,
      required this.selectedWidgetDetails,
      this.isInitState = false,
      required this.cornerRadius,
      this.shadow})
      : super(key: key);

  @override
  State<HomeBanners> createState() => _HomeBannersState();
}

class _HomeBannersState extends State<HomeBanners> {
  CarouselSliderController controller = CarouselSliderController();
  late SyncViewModel syncViewModel;
  List<HomeBanner> bannerResponseData = [];
  int currentIndex = 0;

  bool isHover = false;

  @override
  void initState() {
    super.initState();
    if (!SharpsellPreference().getIsDummyHome) {
      syncViewModel = context.read<SyncViewModel>();
    }
  }

  Future<void> getBanners() async {
    if (!SharpsellPreference().getIsDummyHome) {
      if (widget.selectedWidgetDetails.tags.isNotEmpty) {
        final List<String> tags = widget.selectedWidgetDetails.tags.split(",");
        final set2 = tags.toSet();
        bannerResponseData = syncViewModel.bannerResponse.value?.data.banners
                .where((element) => element.tags.split(",").any(set2.contains))
                .toList() ??
            [];
      } else {
        bannerResponseData =
            syncViewModel.bannerResponse.value?.data.banners ?? [];
      }
    } else {
      bannerResponseData = [
        HomeBanner(
          id: 1,
          imageUrl: "",
          headline: "This is headline",
          description: "This is description",
          ctaText: "This is cta text",
          targetUrl: "https://www.google.com",
          layout: "left_top",
          designMode: "light",
          tags: "tag1,tag2",
          name: "banner1",
          createdAt: "2021-10-01T12:00:00.000Z",
          priority: "",
          updatedAt: "2021-10-01T12:00:00.000Z",
          state: "",
        ),
      ];
    }
  }

  Widget getDescription(
    String text,
    String layout,
    String designMode,
  ) {
    return Text(
      text,
      style: designMode == 'light'
          ? context.theme.textTheme.paragraph3Light
              .copyWith(fontWeight: FontWeight.w400)
          : context.theme.textTheme.paragraph3Dark
              .copyWith(fontWeight: FontWeight.w400),
      textAlign: getTextAlignment(layout),
    );
  }

  Widget getHeadline(
    BuildContext context,
    String text,
    String layout,
    String designMode,
  ) {
    return Text(
      text,
      style: designMode == 'light'
          ? context.theme.textTheme.heading3Light
          : context.theme.textTheme.heading3Dark,
      textAlign: getTextAlignment(layout),
    );
  }

  void onPressed(HomeBanner banner, HomeViewModel viewModel) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyBannerName] = banner.name;
    eventProperty[Analytics.propertyBannerId] = banner.id;
    eventProperty[Analytics.propertyHnBTargetUrl] = banner.targetUrl;
    eventProperty[Analytics.propertyHnBHeadline] = banner.headline;
    eventProperty[Analytics.propertyBannerDescription] = banner.description;
    eventProperty[Analytics.propertyBannerCtaText] = banner.ctaText;
    eventProperty[Analytics.propertyHnBPriority] = banner.priority;
    eventProperty[Analytics.propertyHnBTags] = banner.tags;
    if (banner.appLink != null) {
      final Map<String, dynamic> appLinkMap = banner.appLink!.toJson();
      appLinkMap[Analytics.propertyAppLinkName] = banner.appLink!.name;
      appLinkMap[Analytics.propertyAppLinkDisplayName] =
          banner.appLink!.displayName;
      eventProperty.addAll(appLinkMap);
    }
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.banners.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.banners.name);
    context.analytics.sendEvent(Analytics.eventBannerClick, eventProperty);
    if (banner.appLink != null) {
      viewModel.navigate(
        context: context,
        selectedWidget: widget.selectedWidgetDetails.copyWith(
          heading: banner.appLink?.displayName,
          appLink: banner.appLink,
          appLinkId: banner.appLink?.appLinkId,
        ),
      );
    } else {
      Toast.show(context: context, text: "No actions or links mapped");
    }
  }

  @override
  Widget build(BuildContext context) {
    getBanners();
    if (bannerResponseData.isEmpty && !widget.isInitState) return Container();
    final viewModel = context.select((HomeViewModel model) => model);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.all(Radius.circular(widget.cornerRadius)),
          ),
          child: ClipRRect(
            borderRadius:
                BorderRadius.all(Radius.circular(widget.cornerRadius)),
            child: Padding(
              padding: EdgeInsets.only(bottom: (widget.isInitState) ? 8 : 0),
              child: ShimmerWidget(
                isLoading: widget.isInitState,
                baseColor: context.theme.brandSecondaryLight,
                highlightColor: context.theme.lightGrey,
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          carousel_slider.CarouselSlider(
                            carouselController: controller,
                            items: bannerResponseData.map((b) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  left: SmartsellSpacingConstants.spacing6,
                                  right: SmartsellSpacingConstants.spacing6,
                                ),
                                child: InkWell(
                                  key: ValueKey(b.appLink?.name),
                                  onHover: (val) {},
                                  onTap: () {
                                    if (!widget.isInitState &&
                                        !SharpsellPreference().getIsDummyHome) {
                                      onPressed(b, viewModel);
                                    }
                                  },
                                  child: Container(
                                    height: 166,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(widget.cornerRadius)),
                                      image: DecorationImage(
                                        image: ((SharpsellPreference()
                                                    .getIsDummyHome)
                                                ? const AssetImage(
                                                    "assets/images/banner-thumbnail.png",
                                                    package: "sharpsell",
                                                  )
                                                : NetworkImage(b.imageUrl))
                                            as ImageProvider<Object>,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Center(
                                            child: Container(
                                              padding: const EdgeInsets.all(16),
                                              constraints: const BoxConstraints(
                                                  maxWidth: 576),
                                              alignment: getAlignment(b.layout),
                                              child: Column(
                                                mainAxisAlignment:
                                                    getVerticalAlignment(
                                                        b.layout),
                                                crossAxisAlignment:
                                                    getHorizontalAlignment(
                                                        b.layout),
                                                children: [
                                                  if (b.headline.isNotEmpty)
                                                    getHeadline(
                                                      context,
                                                      b.headline,
                                                      b.layout,
                                                      b.designMode,
                                                    ),
                                                  if (b.description
                                                      .isNotEmpty) ...[
                                                    SizedBox(
                                                        height:
                                                            SmartsellSpacingConstants
                                                                .spacing2),
                                                    getDescription(
                                                      b.description,
                                                      b.layout,
                                                      b.designMode,
                                                    ),
                                                  ],
                                                  if (b.ctaText.isNotEmpty) ...[
                                                    const SizedBox(height: 6),
                                                    SharpsellButton(
                                                      label: b.ctaText,
                                                      hierarchy: ButtonHierarchy.filled,
                                                      size: ButtonSize.small,
                                                      onPressed: () {
                                                        onPressed(b, viewModel);
                                                      },
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                            options: carousel_slider.CarouselOptions(
                              viewportFraction: 1 + (12 / constraints.maxWidth),
                              // exact viewport fraction to hide padding from
                              // left and right in banner view
                              // but to show it in while scrolling
                              height: 166,
                              autoPlay: bannerResponseData.length != 1,
                              autoPlayInterval: const Duration(seconds: 5),
                              onPageChanged: (index, reason) {
                                setState(() {
                                  currentIndex = index;
                                });
                              },
                            ),
                          ),
                          if ([BreakPoint.webLarge, BreakPoint.webSmall]
                                      .contains(context.getBreakPoint) &&
                                  bannerResponseData.isNotEmpty &&
                                  bannerResponseData.length >
                                      1 /* &&
                              isHover*/
                              ) ...[
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: InkWell(
                                  onTap: () => controller.previousPage(),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      shape: BoxShape.circle,
                                      boxShadow: widget.shadow,
                                    ),
                                    child: CircleAvatar(
                                      backgroundColor:
                                          Colors.white.withOpacity(0.7),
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
                          ],
                          if ([BreakPoint.webLarge, BreakPoint.webSmall]
                                      .contains(context.getBreakPoint) &&
                                  bannerResponseData.isNotEmpty &&
                                  bannerResponseData.length >
                                      1 /*&&
                              isHover*/
                              ) ...[
                            Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: InkWell(
                                  onTap: () => controller.nextPage(),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      shape: BoxShape.circle,
                                      boxShadow: widget.shadow,
                                    ),
                                    child: CircleAvatar(
                                      backgroundColor:
                                          Colors.white.withOpacity(0.7),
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
                      if (bannerResponseData.isNotEmpty &&
                          bannerResponseData.length > 1)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            DotsIndicator(
                              dotsCount: 1,
                              decorator: currentIndex == 0
                                  ? const DotsDecorator()
                                  : DotsDecorator(
                                      activeColor: context.theme.lightGrey,
                                      activeSize: currentIndex ==
                                              bannerResponseData.length - 1
                                          ? const Size(36.0, 9.0)
                                          : const Size(18.0, 9.0),
                                      activeShape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                      ),
                                    ),
                            ),
                            DotsIndicator(
                              dotsCount: 1,
                              decorator: currentIndex != 0
                                  ? const DotsDecorator()
                                  : DotsDecorator(
                                      activeColor: context.theme.lightGrey,
                                      activeSize: const Size(36.0, 9.0),
                                      activeShape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                      ),
                                    ),
                            ),
                            if (currentIndex != 0 &&
                                currentIndex != bannerResponseData.length - 1)
                              DotsIndicator(
                                dotsCount: 1,
                                decorator: DotsDecorator(
                                  activeColor: context.theme.lightGrey,
                                  activeSize: const Size(18.0, 9.0),
                                  activeShape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0),
                                  ),
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Alignment getAlignment(String layout) {
    switch (layout) {
      case 'left_top':
        return Alignment.topLeft;
      case 'left_middle':
        return Alignment.centerLeft;
      case 'left_bottom':
        return Alignment.bottomLeft;
      case 'right_top':
        return Alignment.topRight;
      case 'right_middle':
        return Alignment.centerRight;
      case 'right_bottom':
        return Alignment.bottomRight;

      default:
        return Alignment.topLeft;
    }
  }

  CrossAxisAlignment getHorizontalAlignment(String layout) {
    switch (layout) {
      case 'left_top':
      case 'left_middle':
      case 'left_bottom':
        return CrossAxisAlignment.start;

      case 'right_top':
      case 'right_middle':
      case 'right_bottom':
        return CrossAxisAlignment.end;
      default:
        return CrossAxisAlignment.start;
    }
  }

  MainAxisAlignment getVerticalAlignment(String layout) {
    switch (layout) {
      case 'left_top':
      case 'right_top':
        return MainAxisAlignment.start;

      case 'left_middle':
      case 'right_middle':
        return MainAxisAlignment.center;

      case 'left_bottom':
      case 'right_bottom':
        return MainAxisAlignment.end;

      default:
        return MainAxisAlignment.start;
    }
  }

  TextAlign getTextAlignment(String layout) {
    switch (layout) {
      case 'left_top':
      case 'left_middle':
      case 'left_bottom':
        return TextAlign.left;

      case 'right_top':
      case 'right_middle':
      case 'right_bottom':
        return TextAlign.right;
      default:
        return TextAlign.left;
    }
  }
}
