import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/components/toolbar_icon.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/home/home_page/go_to_correct_page_via_widget_name_command.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:universal_platform/universal_platform.dart';

class StandardAppBar extends StatefulWidget {
  bool Function()? function;
  Widget? syncWidget;
  bool? navOpen = false;
  final String currentRoute;
  List<Breadcrum>? breadCrumbsList;
  final bool syncVisible;
  final bool disableOtherScreensNavigation;
  final bool isProfileVisible;

  StandardAppBar({
    required this.currentRoute,
    Key? key,
    this.function,
    this.breadCrumbsList,
    this.navOpen,
    this.syncVisible = false,
    this.disableOtherScreensNavigation = false,
    this.syncWidget,
    this.isProfileVisible = true,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return StandardAppBarState();
  }
}

class StandardAppBarState extends State<StandardAppBar> {
  List<Breadcrum> breadCrumsList = [];

  @override
  Widget build(BuildContext context) {
    bool isProfileVisible = false;
    String profileIconUrl = "";
    final NewHomeScreenLayout? homeScreenLayout = getHomeScreenLayout(context);
    if (homeScreenLayout != null) {
      final HomeScreenAppBar appBarDetails = homeScreenLayout.appBar;
      for (final element in appBarDetails.actions) {
        if (element.plugin == WidgetName.profile && widget.isProfileVisible) {
          isProfileVisible = true;
          profileIconUrl = element.iconUrl;
        }
      }
      return Container(
        height: 56,
        decoration: widget.currentRoute == AppRouter.home
            ? BackgroundHelper.getDecoration(
                homeScreenLayout.appBar.background ?? 'white', context)
            : const BoxDecoration(color: Colors.white),
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.fromLTRB(
          SmartsellSpacingConstants.spacing8,
          SmartsellSpacingConstants.spacing4,
          SmartsellSpacingConstants.spacing8,
          SmartsellSpacingConstants.spacing4,
        ),
        child: Row(
          children: [
            if (homeScreenLayout.appBar.isBackButtonVisible &&
                (UniversalPlatform.isAndroid ||
                    UniversalPlatform.isIOS ||
                    SharpsellPreference().getIsDummyHome) &&
                (widget.currentRoute == AppRouter.home ||
                    widget.currentRoute == AppRouter.dummyHome))
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(100)),
                child: Material(
                  color: context.theme.transparent,
                  child: ToolbarIcon(
                    height: 24,
                    width: 24,
                    imageName: getCompanyIconConfig(context)?.backIconUrl ?? "",
                    onClick: () {
                      NativeChannel.popSdk();
                    },
                  ),
                ),
              ),
            if ([BreakPoint.tabletPortrait, BreakPoint.tabletLandscape]
                    .contains(context.getBreakPoint) &&
                widget.currentRoute != AppRouter.tcQuizIntro &&
                widget.currentRoute != AppRouter.home)
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(100)),
                child: Material(
                  color: context.theme.white,
                  child: InkWell(
                    onTap: () {
                      widget.function!();
                    },
                    hoverColor: context.theme.grey3.withOpacity(0.2),
                    child: Padding(
                      padding:
                          EdgeInsets.all(SmartsellSpacingConstants.spacing8),
                      child: Icon(
                        (widget.navOpen ?? false)
                            ? Icons.menu_open_outlined
                            : Icons.menu_outlined,
                        color: context.theme.darkGrey,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
            InkWell(
              onTap: widget.disableOtherScreensNavigation
                  ? () {}
                  : () {
                      RouterCommands.goToHome(context);
                    },
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8))),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ConfigurableImage(
                      imageName: appBarDetails.companyLogoUrl,
                      boxFit: BoxFit.fitHeight,
                      placeHolder: SvgPicture.asset(
                        'assets/images/ss_content_placeholder.svg',
                        height: 40,
                        width: 40,
                        package: 'sharpsell',
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: SmartsellSpacingConstants.spacing4,
            ),
            if ([BreakPoint.webSmall, BreakPoint.webLarge]
                .contains(context.getBreakPoint))
              (widget.breadCrumbsList?.isNotEmpty ?? false)
                  ? companyNameText(context, appBarDetails, homeScreenLayout,
                      widget.disableOtherScreensNavigation)
                  : Expanded(
                      child: companyNameText(
                          context,
                          appBarDetails,
                          homeScreenLayout,
                          widget.disableOtherScreensNavigation),
                    )
            else
              Expanded(
                child: companyNameText(context, appBarDetails, homeScreenLayout,
                    widget.disableOtherScreensNavigation),
              ),
            Container(
              width: SmartsellSpacingConstants.spacing16,
            ),
            if (![BreakPoint.tabletPortrait, BreakPoint.tabletLandscape]
                .contains(context.getBreakPoint))
              Breadcrums(pageList: widget.breadCrumbsList ?? []),
            if ([BreakPoint.webSmall, BreakPoint.webLarge]
                .contains(context.getBreakPoint))
              const Spacer(),
            if (widget.syncVisible) widget.syncWidget ?? Container(),
            if (isProfileVisible)
              ToolbarIcon(
                imageName: profileIconUrl,
                height: 24,
                width: 24,
                onClick: widget.disableOtherScreensNavigation
                    ? () {}
                    : () {
                        HomeScreenNavigationHelper().openViaRouteName(
                            context: context,
                            widgetName: WidgetName.profile.name);
                      },
              ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  InkWell companyNameText(
      BuildContext context,
      HomeScreenAppBar appBarDetails,
      NewHomeScreenLayout homeScreenLayout,
      bool disableOtherScreensNavigation) {
    return InkWell(
      onTap: disableOtherScreensNavigation
          ? () {}
          : () {
              RouterCommands.goToHome(context);
            },
      child: Text(
        appBarDetails.companyName,
        style: context.theme.textTheme.heading2Light.copyWith(
            color: BackgroundHelper.getColor(
                homeScreenLayout.appBar.fontColor ?? "dark", context)),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        softWrap: false,
      ),
    );
  }

  NewHomeScreenLayout? getHomeScreenLayout(BuildContext context) {
    return context.preferences.getLoginNewData()?.homeScreenLayout;
  }

  IconConfig? getCompanyIconConfig(BuildContext context) {
    return context.preferences.getCompanyInfo()?.branding?.iconConfig;
  }
}
