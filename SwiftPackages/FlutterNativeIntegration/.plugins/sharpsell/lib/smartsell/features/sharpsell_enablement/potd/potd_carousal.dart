import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sharpsell/components/sharpsell_swiper_view_widget/src/swiper.dart';
import 'package:sharpsell/components/sharpsell_swiper_view_widget/src/swiper_controller.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/sharpsell_checkbox_text.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/potd/potd_view_model.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class PotdCarousal extends StatefulWidget {
  final PotdViewModel viewModel;

  const PotdCarousal({Key? key, required this.viewModel}) : super(key: key);

  @override
  _PotdCarousalState createState() => _PotdCarousalState();
}

class _PotdCarousalState extends State<PotdCarousal> with TickerProviderStateMixin {
  SharpsellSwiperController? swipeController;
  late int selectedIndex;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    widget.viewModel.swipeController = SharpsellSwiperController();
    widget.viewModel.selectedIndex.value = widget.viewModel.posters.length - 1;
    super.initState();
  }

  @override
  void dispose() {
    swipeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.getBreakPoint == BreakPoint.mobile
          ? EdgeInsets.zero
          : EdgeInsets.only(left: SmartsellSpacingConstants.spacing16),
      child: Column(
        crossAxisAlignment: context.getBreakPoint == BreakPoint.mobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: <Widget>[
          _getPosterCarousal(),
          if (context.preferences.getCompanyInfo()?.global.enableDailyPotdLandingOption ?? false)
            SharpsellCheckBoxText(
              key: UniqueKey(),
              onChanged: (value) {
                final HashMap<String, dynamic> property = HashMap();
                property.addAll({Analytics.propertyPOTDPropertyFlagStatus: value.toString()});
                property[Analytics.propertyPluginHeader] =
                    Utility().getPluginHeader(WidgetName.poster_of_the_day.name);
                property[Analytics.propertyPluginName] =
                    Utility().getPluginName(WidgetName.poster_of_the_day.name);
                context.analytics.sendEvent(Analytics.eventLandOnPOTDFlagChanged, property);
                context.preferences.setPotdFlag(value: value);
              },
              initValue: context.preferences.getPotdFlag(),
              isBorderVisible: false,
              text: "Show me this the first time I open the app, everyday",
              textStyle: context.theme.textTheme.paragraph1Dark,
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants.spacing12,
                top: SmartsellSpacingConstants.spacing12,
              ),
            ),
          if (context.getBreakPoint == BreakPoint.mobile)
            SizedBox(height: SmartsellSpacingConstants.spacing12),
          if (context.getBreakPoint == BreakPoint.mobile)
            ValueListenableBuilder<bool>(
              valueListenable: widget.viewModel.canPersonalise,
              builder: (_, canPersonalise, __) {
                return _getButtons(canPersonalise);
              },
            ),
          if (context.getBreakPoint == BreakPoint.mobile)
            SizedBox(height: SmartsellSpacingConstants.spacing12),
        ],
      ),
    );
  }

  Widget _getPosterCarousal() {
    return ValueListenableBuilder<int>(
      valueListenable: widget.viewModel.selectedIndex,
      builder: (context, selectedIndex, _) {
        return Expanded(
          child: Container(
            constraints: BoxConstraints(maxWidth: SmartsellSpacingConstants.maxWidthConstant),
            child: SharpsellSwiper(
              key: UniqueKey(),
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: <Widget>[
                    _getImageContainer(index),
                  ],
                );
              },
              onTap: (index) {
                _openZoomImageView(index);
              },
              controller: widget.viewModel.swipeController,
              itemCount: widget.viewModel.posters.length,
              index: selectedIndex,
              scale: 1,
              loop: false,
              onIndexChanged: (index) {
                widget.viewModel.selectedIndex.value = index;
                widget.viewModel.togglePersonalize(widget.viewModel.posters[index]);
              },
            ),
          ),
        );
      },
    );
  }

  Widget _getImageContainer(int position) {
    widget.viewModel.screenshotMap
        .putIfAbsent("${widget.viewModel.posters[position].id}", () => ScreenshotController());
    return Expanded(
      child: Container(
        alignment:
            context.getBreakPoint == BreakPoint.mobile ? Alignment.center : Alignment.topLeft,
        margin: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
        child: Screenshot(
          controller: widget.viewModel.screenshotMap["${widget.viewModel.posters[position].id}"]!,
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            child: CachedImage(
              imageUrl: widget.viewModel.posters[position].getThumbnailUrl(),
              cacheManager: FileStore.contentCache,
            ),
          ),
        ),
      ),
    );
  }

  Widget _getButtons(bool canPersonalise) {
    return Row(
      children: <Widget>[
        SizedBox(width: SmartsellSpacingConstants.spacing12),
        if (canPersonalise)
          Expanded(
            child: SharpsellButton(
              label: 'Personalise',
              hierarchy: ButtonHierarchy.deprecatedFilled,
              leftIcon: const Icon(Icons.auto_fix_normal_outlined),
              onPressed: () {
                widget.viewModel.personaliseImage(context);
              },
            ),
          )
        else
          SizedBox(height: SmartsellSpacingConstants().xL),
        if (canPersonalise) SizedBox(width: SmartsellSpacingConstants.spacing12),
        Expanded(
          child: SharpsellButton(
            label: _shareButtonText(context),
            hierarchy: ButtonHierarchy.filled,
            leftIcon: Icon(_shareButtonPrefix(context)),
            onPressed: () {
              widget.viewModel.shareImage(context);
            },
          ),
        ),
        SizedBox(width: SmartsellSpacingConstants.spacing12),
      ],
    );
  }

  String _shareButtonText(BuildContext context) {
    if (_isCommwizShareEnabled) {
      return SharpsellStringConstants.privateShareText;
    }
    if (context.isDesktopBrowser) {
      return Sharpsell().getTrackContentEnabled()
          ? SharpsellStringConstants.copyUrlButtonText
          : SharpsellStringConstants.downloadButtonText;
    }
    return context.isMobileOrTabletBrowser
        ? SharpsellStringConstants.getShareButtonText()
        : 'Share';
  }

  IconData _shareButtonPrefix(BuildContext context) {
    if (_isCommwizShareEnabled) {
      return Icons.share_outlined;
    }
    if (context.isDesktopBrowser) {
      return Sharpsell().getTrackContentEnabled()
          ? Icons.content_copy_outlined
          : Icons.download_outlined;
    }
    return Icons.share_outlined;
  }

  void _openZoomImageView(int index) {
    final poster = widget.viewModel.posters[index];
    final selectedLanguage =
        widget.viewModel.languageData.where((language) => language.id == poster.languageId).first;

    SharpsellPreference().setPotdCurrentLanguage(languageName: selectedLanguage.language);
    if (!UniversalPlatform.isWeb) {
      RouterCommands.pushMcZoom(
        context: context,
        posterWithInfo: poster.toPosterWithInfo(),
        isScreenShotEnabled: true,
      );
    }
  }
}
