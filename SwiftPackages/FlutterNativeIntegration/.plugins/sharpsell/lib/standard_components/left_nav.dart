import 'package:flutter/material.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/home/home_page/go_to_correct_page_via_widget_name_command.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class LeftNav extends StatefulWidget {
  final String currRoute;
  final bool overlay;
  final bool disableOtherScreensNavigation;

  const LeftNav(
      {required this.currRoute, Key? key,
      this.overlay = false,
      this.disableOtherScreensNavigation = true})
      : super(key: key);

  @override
  State<LeftNav> createState() => _LeftNavState();
}

class _LeftNavState extends State<LeftNav> {
  late List<NewHomeScreenBody>? menuList;

  @override
  void initState() {
    super.initState();
    menuList = _getFilteredAndSortedMenuList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.lightGrey,
        boxShadow: widget.overlay
            ? [
                BoxShadow(
                  color: context.theme.black.withOpacity(0.16),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      width: 280,
      constraints:
          BoxConstraints(maxHeight: MediaQuery.of(context).size.height),
      padding: [BreakPoint.tabletPortrait, BreakPoint.tabletLandscape]
              .contains(context.getBreakPoint)
          ? EdgeInsets.all(SmartsellSpacingConstants.spacing12)
          : EdgeInsets.zero,
      child: SingleChildScrollView(
        child: Column(
          children: [
            if (menuList != null)
              for (final homeScreenWidget in menuList!)
                Column(
                  children: [
                    _NavigationTile(
                      homeScreenWidget: homeScreenWidget,
                      isSelected: _isSelected(homeScreenWidget),
                      disableOtherScreensNavigation:
                          widget.disableOtherScreensNavigation,
                    ),
                    Container(
                      height: 8,
                    ),
                  ],
                ),
          ],
        ),
      ),
    );
  }

  NewHomeScreenLayout? get homeLayout =>
      SharpsellPreference().getLoginNewData()?.homeScreenLayout;

  List<NewHomeScreenBody> _getFilteredAndSortedMenuList() {
    final List<NewHomeScreenBody> res = [];
    if (homeLayout != null) {
      for (final tab in homeLayout!.tabs) {
        for (final grid in tab.grids) {
          for (final homeScreenBody in grid.widgets) {
            if (homeScreenBody.name != WidgetName.banners.name &&
                homeScreenBody.name != WidgetName.highlights.name &&
                homeScreenBody.name != WidgetName.divider.name) {
              res.add(homeScreenBody);
            }
          }
        }
      }
    }
    return res;
  }

  bool _isSelected(NewHomeScreenBody homeScreenBody) {
    final String currRoute = widget.currRoute;

    if (homeScreenBody.name == WidgetName.roleplay.name) {
      return currRoute == AppRouter.rcHome;
    } else if (homeScreenBody.name == WidgetName.profile.name) {
      return currRoute == AppRouter.profile ||
          currRoute == AppRouter.profileDetails ||
          currRoute == AppRouter.dvcProfileDetails;
    } else if (homeScreenBody.name == WidgetName.marketing_collateral.name) {
      return currRoute == AppRouter.mcDirectory ||
          currRoute == AppRouter.mcPoster ||
          currRoute == AppRouter.mcVideo;
    } else if (homeScreenBody.name == WidgetName.customer_presentation.name) {
      return currRoute == AppRouter.productPresentationInput ||
          currRoute == AppRouter.productPresentationOutput;
    } else if (homeScreenBody.name == WidgetName.poster_of_the_day.name) {
      return currRoute == AppRouter.potd;
    } else if (homeScreenBody.name == WidgetName.digital_visiting_card.name) {
      return currRoute == AppRouter.dvc;
    } else if (homeScreenBody.name == WidgetName.quick_links.name) {
      return currRoute == AppRouter.quickLinks;
    } else if (homeScreenBody.name == WidgetName.your_progress.name) {
      return currRoute == AppRouter.yourProgress;
    } else if (homeScreenBody.name == WidgetName.launchpad.name) {
      return currRoute == AppRouter.courses ||
          currRoute == AppRouter.subtopic ||
          currRoute == AppRouter.topics ||
          currRoute == AppRouter.independentSubtopic ||
          currRoute == AppRouter.myCertificates ||
          currRoute == AppRouter.certificateDetails;
    } else if (homeScreenBody.name == WidgetName.product_bundle.name) {
      return currRoute == AppRouter.productBundle ||
          currRoute == AppRouter.profileDetails;
    } else if (homeScreenBody.name == WidgetName.home.name) {
      return currRoute == AppRouter.home;
    } else if (homeScreenBody.name == WidgetName.manager_dashboards.name) {
      return currRoute == AppRouter.managerDashboard;
    } else if (homeScreenBody.name == WidgetName.timer_challenge.name) {
      return currRoute == AppRouter.tcHome;
    } else if (homeScreenBody.name == WidgetName.mf_sales_bundle.name) {
      return currRoute == AppRouter.mfSalesBundle;
    } else if (homeScreenBody.name == WidgetName.pitchwiz.name) {
      return currRoute == AppRouter.pitchwizList;
    } else if (homeScreenBody.name ==
        WidgetName.pitchwiz_reviewer_dashboard.name) {
      return currRoute == AppRouter.rdListScreen;
    } else if (homeScreenBody.name == WidgetName.lms.name) {
      return currRoute == AppRouter.lms;
    } else {
      final bool isCurrentRoute = homeScreenBody.heading == currRoute;
      if (!isCurrentRoute) {
        Log.e(
            "Sharpsell - Current route is not matching with the selected widget in side navigation");
      }
      return isCurrentRoute; //to check the custom widget
    }
  }
}

class _NavigationTile extends StatelessWidget {
  final NewHomeScreenBody homeScreenWidget;
  final bool isSelected;
  final bool disableOtherScreensNavigation;

  const _NavigationTile({
    required this.homeScreenWidget,
    required this.isSelected,
    required this.disableOtherScreensNavigation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: isSelected ? context.theme.brandSecondaryLight : context.theme.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      child: Material(
        borderRadius: BorderRadius.circular(4),
        color: isSelected ? context.theme.brandSecondaryLight : context.theme.white,
        child: InkWell(
          hoverColor: context.theme.brandSecondaryLight.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          onTap: disableOtherScreensNavigation
              ? () {}
              : () {
                  HomeScreenNavigationHelper().openViaRouteLocation(
                      context: context,
                      selectedWidgetDetails: homeScreenWidget);
                },
          child: Container(
            width: double.infinity,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: Text(
              homeScreenWidget.heading,
              style: isSelected
                  ? context.theme.textTheme.paragraph1Dark.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.theme.fontColorLight)
                  : context.theme.textTheme.paragraph1Dark.copyWith(
                      fontWeight: FontWeight.w400,
                      color: context.theme.fontColorDark),
              softWrap: true,
            ),
          ),
        ),
      ),
    );
  }
}
