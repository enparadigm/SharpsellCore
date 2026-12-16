import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/quick_links/quick_links_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';

class QuickLinksPage extends StatefulWidget {
  const QuickLinksPage({Key? key}) : super(key: key);

  @override
  State<QuickLinksPage> createState() => _QuickLinksPageState();
}

class _QuickLinksPageState extends State<QuickLinksPage> {
  late QuickLinksViewModel viewModel;
  bool isSyncDone = false;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<QuickLinksViewModel>();
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.quick_links.name);
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.quick_links.name);
    context.analytics.sendEvent(Analytics.eventQuickLinks, eventProperty);
  }

  Widget _pluginBody(BuildContext context) {
    if (isSyncDone) {
      return getBody(context);
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded: (_) {
        if (!mounted) return;
        setState(() => isSyncDone = true);
        viewModel.loadQuickLinks();
      },
      bodyBuilder: (_) => getBody(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return Scaffold(
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.quick_links).heading,
        ),
        body: _pluginBody(context),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: StandardLayout(
            breadcrumbs: [
              Breadcrum(
                title: 'Home',
                function: () => RouterCommands.goToHome(context),
              ),
              Breadcrum(
                title: context.homeScreenWidgetInfo
                    .getWidgetInfo(WidgetName.quick_links)
                    .heading,
                function: () => null,
              ),
            ],
            currentRoute: AppRouter.quickLinks,
            settings: PageHeaderSettings(
              title: context.homeScreenWidgetInfo
                  .getWidgetInfo(WidgetName.quick_links)
                  .heading,
              isBackVisible: true,
            ),
            sectionSettings: SectionHeaderSettings(),
            child: _pluginBody(context),
          ),
        ),
      );
    }
  }

  ValueListenableBuilder<QuickLinksPageState> getBody(BuildContext context) {
    return ValueListenableBuilder<QuickLinksPageState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        Widget body;
        switch (state) {
          case QuickLinksPageState.init:
            body = const SizedBox();
            break;
          case QuickLinksPageState.empty:
            body = LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Container(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    alignment: Alignment.center,
                    child: EmptyStateWidget(
                      errorImage: 'assets/images/no_content.svg',
                      errorHeading: 'There are no links available!',
                      errorSubHeading:
                          'There hasn’t been any links added yet. Come back later.',
                      showGoBackButton: true,
                      onGoBackPressed: () {
                        RouterCommands.pop(context);
                      },
                    ),
                  ),
                );
              },
            );
            break;
          case QuickLinksPageState.showList:
            body = LayoutBuilder(
              builder: (context, constraint) {
                return ListView.separated(
                  itemCount: viewModel.quickLinks.length,
                  padding: context.getBreakPoint == BreakPoint.mobile
                      ? EdgeInsets.symmetric(
                          vertical: SmartsellSpacingConstants().l1,
                          horizontal: SmartsellSpacingConstants().m,
                        )
                      : EdgeInsets.only(
                          left: SmartsellSpacingConstants.spacing16,
                          right: constraint.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                              ? constraint.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                              : SmartsellSpacingConstants.spacing16,
                        ),
                  itemBuilder: (context, index) {
                    return quickLinkCard(
                      currentPosition: index + 1,
                      quickLink: viewModel.quickLinks[index],
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: SmartsellSpacingConstants().s);
                  },
                );
              },
            );
            break;
        }
        return body;
      },
    );
  }

  Widget quickLinkCard({
    required QuickLink quickLink,
    required int currentPosition,
  }) {
    final List<String> bgImages = [
      "assets/images/ic_quick_link_1.png",
      "assets/images/ic_quick_link_2.png",
      "assets/images/ic_quick_link_3.png",
    ];

    return InkWell(
      onTap: () {
        final HashMap<String, dynamic> eventProperty = HashMap();
        eventProperty.putIfAbsent(Analytics.propertyQuickLinkName, () {
          return quickLink.title;
        });
        eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(WidgetName.quick_links.name);
        eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(WidgetName.quick_links.name);
        context.analytics
            .sendEvent(Analytics.eventQuickLinkOpen, eventProperty);
        _launchURL(quickLink.url);
      },
      child: Card(
        color: context.theme.brandSecondaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                bgImages[currentPosition % bgImages.length],
                package: 'sharpsell',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants().l1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quickLink.title,
                  style: context.theme.textTheme.heading2Light,
                ),
                SizedBox(height: SmartsellSpacingConstants().s),
                Text(
                  quickLink.message,
                  style: context.theme.textTheme.paragraph1Light,
                  maxLines: 3,
                ),
                SizedBox(height: SmartsellSpacingConstants().l1),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(4.0)),
                      border: Border.all(color: context.theme.lightGrey),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(SmartsellSpacingConstants().s),
                      child: Text(
                        quickLink.actionText,
                        style: context.theme.textTheme.paragraph1Light,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants().xS),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    if (await _checkUrl(url)) {
      final LoginResponseData? loginResponse =
          SharpsellPreference().getLoginNewData();
      if (url.contains("{user_id}") && loginResponse != null) {
        final quickLinksUrl =
            url.replaceAll("{user_id}", "user_id=${loginResponse.user.id}");
        ActionIntent.openUrl(context: context, url: quickLinksUrl);
        return;
      }
      ActionIntent.openUrl(context: context, url: url);
    } else {
      Toast.show(
          context: context, text: "Quick Link URL is not valid. Contact admin");
    }
  }

  Future<bool> _checkUrl(String url) async {
    bool isUrlValid = false;
    try {
      if (Uri.tryParse(url) != null &&
          (url.startsWith('http://') || url.startsWith('https://'))) {
        return true;
      }
    } on Exception catch (e) {
      Log.e("Sharpsell - Quick Link URL is not valid - $e");
      isUrlValid = false;
    }
    return isUrlValid;
  }
}
