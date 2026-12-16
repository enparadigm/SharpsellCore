import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/home/home_page/go_to_correct_page_via_widget_name_command.dart';
import 'package:sharpsell/smartsell/features/home/home_page/home_view_model.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/home_floating_widget_overlay.dart';
import 'package:sharpsell/smartsell/features/home/home_page/widgets/new_home_screen_widget.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class ConfigurableHomeScreenV2 extends StatefulWidget {
  final Widget searchBar;
  final bool isInitState;

  const ConfigurableHomeScreenV2({
    Key? key,
    required this.searchBar,
    this.isInitState = false,
  }) : super(key: key);

  @override
  State<ConfigurableHomeScreenV2> createState() =>
      _ConfigurableHomeScreenV2State();
}

class _ConfigurableHomeScreenV2State extends State<ConfigurableHomeScreenV2> {
  NewHomeScreenLayout? _layout;

  late HomeViewModel homeViewModel;
  @override
  void initState() {
    super.initState();
    homeViewModel = context.read<HomeViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    _layout = homeViewModel.homeLayout;

    if (_layout == null) {
      return const Center(
        child: Text('No layout data available'),
      );
    }

    return Scaffold(
      body: HomeFloatingWidgetOverlay(
        layout: _layout!,
        onFloatingTap: _handleFloatingWidgetTap,
        child: NewHomeScreenWidget(
          layout: _layout!,
          isInitState: widget.isInitState,
          searchBar: widget.searchBar,
        ),
      ),
    );
  }

  Future<void> _handleFloatingWidgetTap(
    HomeScreenFloatingWidget floatingWidget,
  ) async {
    if (floatingWidget.pluginName == null || floatingWidget.pluginName!.isEmpty) {
      return;
    }
    ActivePlugin? currentPlugin;
    try {
      currentPlugin = context.preferences
          .getLoginNewData()
          ?.activePlugins
          .where((element) => element?.name == floatingWidget.pluginName)
          .first;
    } catch (e) {
      Log.i("Plugin is invalid or List is empty.");
    }
    if (currentPlugin != null &&
        currentPlugin.appLink != null &&
        currentPlugin.appLinkId != null &&
        currentPlugin.isEnabled &&
        (currentPlugin.appLink?.webUrl ?? '').toLowerCase().contains('youtube.com') &&
        (currentPlugin.appLink?.nativeUrl ?? '').toLowerCase().contains('youtube.com')) {
      DeepLinking().externalPluginRedirection(
        context,
        floatingWidget.pluginName ?? '',
        false,
        isYoutubeRedirection: true,
      );
      return;
    }
    await HomeScreenNavigationHelper().openViaRouteLocation(
      context: context,
      selectedWidgetDetails: NewHomeScreenBody(
        background: '',
        description: '',
        fontColor: '',
        heading: currentPlugin?.heading ?? '',
        hint: '',
        iconUrl: '',
        name: currentPlugin?.name ?? '',
        appLink: currentPlugin?.appLink,
        appLinkId: currentPlugin?.appLinkId,
      ),
    );
  }
}
