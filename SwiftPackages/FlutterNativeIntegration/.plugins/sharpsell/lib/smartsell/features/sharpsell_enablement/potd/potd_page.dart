import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/company_settings/app_colors.dart';
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/potd/potd_carousal.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/potd/potd_view_model.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart' hide SharpsellIconButton;

class PotdPage extends StatefulWidget {
  const PotdPage({Key? key}) : super(key: key);

  @override
  _PotdPageState createState() => _PotdPageState();
}

class _PotdPageState extends State<PotdPage> with TickerProviderStateMixin {
  late PotdViewModel _viewModel;
  int userSelectedLanguageId = 0;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<PotdViewModel>();
    _viewModel.getPotd();
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return ValueListenableBuilder<PotdPageState>(
        valueListenable: _viewModel.state,
        builder: (_, state, __) {
          return ValueListenableBuilder<int>(
            valueListenable: _viewModel.selectedIndex,
            builder: (_, index, __) {
              final List<String> listItems = [];
              for (final element in _viewModel.posters) {
                listItems.add(_viewModel.getFormattedDate(element.posterDate));
              }
              return Scaffold(
                backgroundColor: context.theme.white,
                appBar: StandardMobileAppBar(
                  title: context.homeScreenWidgetInfo
                      .getWidgetInfo(WidgetName.poster_of_the_day)
                      .heading,
                  actions: [
                    if (state == PotdPageState.showPosters) buildLanguageButton(),
                    if (state == PotdPageState.showPosters &&
                        (context.preferences
                                .getCompanyInfo()
                                ?.global
                                .allowDownloadMarketingContent ??
                            false))
                      buildDownloadButton(),
                  ],
                  chipBarSettings:
                      state == PotdPageState.showPosters && _viewModel.posters.isNotEmpty
                          ? ChipBarSettings(
                              listItems: listItems,
                              selected: listItems.isNotEmpty ? listItems[index] : "",
                              sectionClicked: (index) {
                                _viewModel.selectedIndex.value = index;
                                _viewModel.togglePersonalize(_viewModel.posters[index]);
                              },
                            )
                          : null,
                ),
                body: Builder(
                  builder: (_) {
                    switch (state) {
                      case PotdPageState.loading:
                        return const Center(
                          child: CircularLoader(),
                        );
                      case PotdPageState.fail:
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Couldn't fetch data.\nPlease check your network and retry!!",
                                style: context.theme.textTheme.heading5Dark,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: SmartsellSpacingConstants().m),
                              SharpsellButton(
                                label: 'Retry',
                                hierarchy: ButtonHierarchy.deprecatedFilled,
                                onPressed: _viewModel.getPotd,
                              ),
                            ],
                          ),
                        );
                      case PotdPageState.showPosters:
                        return PotdCarousal(
                          viewModel: _viewModel,
                        );
                      case PotdPageState.empty:
                        return LayoutBuilder(
                          builder: (context, constraints) {
                            return SingleChildScrollView(
                              child: Container(
                                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                                alignment: Alignment.center,
                                child: const EmptyStateWidget(
                                  errorImage: 'assets/images/no_content.svg',
                                  errorHeading: 'Sorry, this is empty!',
                                  errorSubHeading:
                                      'Looks like there are no posters added here yet. We will notify you when they are added.',
                                ),
                              ),
                            );
                          },
                        );
                    }
                  },
                ),
              );
            },
          );
        },
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: ValueListenableBuilder<PotdPageState>(
            valueListenable: _viewModel.state,
            builder: (_, state, __) {
              return ValueListenableBuilder<bool>(
                valueListenable: _viewModel.canPersonalise,
                builder: (_, canPersonalise, __) {
                  Widget child;
                  switch (state) {
                    case PotdPageState.loading:
                      child = const Center(
                        child: CircularLoader(),
                      );
                      break;
                    case PotdPageState.fail:
                      child = Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Couldn't fetch data.\nPlease check your network and retry!!",
                              style: context.theme.textTheme.heading5Dark,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: SmartsellSpacingConstants().m),
                            SharpsellButton(
                              label: 'Retry',
                              hierarchy: ButtonHierarchy.deprecatedFilled,
                              onPressed: _viewModel.getPotd,
                            ),
                          ],
                        ),
                      );
                      break;
                    case PotdPageState.showPosters:
                      child = PotdCarousal(
                        viewModel: _viewModel,
                      );
                      break;
                    case PotdPageState.empty:
                      child = LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            child: Container(
                              constraints: BoxConstraints(minHeight: constraints.maxHeight),
                              alignment: Alignment.center,
                              child: const EmptyStateWidget(
                                errorImage: 'assets/images/no_content.svg',
                                errorHeading: 'Sorry, this is empty!',
                                errorSubHeading:
                                    'Looks like there are no posters added here yet. We will notify you when they are added.',
                              ),
                            ),
                          );
                        },
                      );
                      break;
                  }
                  return StandardLayout(
                    currentRoute: AppRouter.potd,
                    settings: PageHeaderSettings(
                      title: context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.poster_of_the_day)
                          .heading,
                      isBackVisible: true,
                      iconButton1: buildLanguageButton(),
                      // Download icon only while CommWiz is the accent action.
                      // Otherwise the accent button is already Download or Copy Url.
                      iconButton2: _isCommwizShareEnabled &&
                              (context.preferences
                                      .getCompanyInfo()
                                      ?.global
                                      .allowDownloadMarketingContent ??
                                  false)
                          ? buildDownloadButton()
                          : null,
                      filledButton: state == PotdPageState.showPosters
                          ? SharpsellButtonSettings(
                              text: _shareButtonText(context),
                              prefix: _shareButtonPrefix(context),
                              onTap: () {
                                _viewModel.shareImage(context);
                              },
                            )
                          : null,
                      deprecatedFilledButton: canPersonalise && PotdPageState.showPosters == state
                          ? SharpsellButtonSettings(
                              text: "Personalize",
                              prefix: Icons.auto_fix_normal_outlined,
                              onTap: () {
                                _viewModel.personaliseImage(context);
                              },
                            )
                          : null,
                    ),
                    isSectionHeaderAdded: _viewModel.posters.isNotEmpty,
                    sectionHeader: ValueListenableBuilder<int>(
                      valueListenable: _viewModel.selectedIndex,
                      builder: (_, index, __) {
                        final List<String> listItems = [];
                        for (final element in _viewModel.posters) {
                          listItems.add(_viewModel.getFormattedDate(element.posterDate));
                        }
                        return SectionHeader(
                          settings: SectionHeaderSettings(
                            listItems: listItems,
                            selected: listItems.isNotEmpty ? listItems[index] : "",
                            //chipsController: _viewModel.chipsController,
                            sectionClicked: (index) {
                              _viewModel.swipeController.move(index);
                              _viewModel.selectedIndex.value = index;
                              _viewModel.togglePersonalize(_viewModel.posters[index]);
                            },
                          ),
                        );
                      },
                    ),
                    breadcrumbs: [
                      Breadcrum(
                        title: 'Home',
                        function: () => RouterCommands.goToHome(context),
                      ),
                      Breadcrum(
                        title: context.homeScreenWidgetInfo
                            .getWidgetInfo(WidgetName.poster_of_the_day)
                            .heading,
                        function: () => null,
                      ),
                    ],
                    child: child,
                  );
                },
              );
            },
          ),
        ),
      );
    }
  }
//998855111
  String _shareButtonText(BuildContext context) {
    if (_isCommwizShareEnabled) {
      return SharpsellStringConstants.privateShareText;
    }
    if (context.isDesktopBrowser) {
      return Sharpsell().getTrackContentEnabled()
          ? SharpsellStringConstants.copyUrlButtonText
          : SharpsellStringConstants.downloadButtonText;
    }
    return SharpsellStringConstants.getShareButtonText();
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

  IconButton buildDownloadButton() => IconButton(
      onPressed: () {
        _viewModel.shareImage(context, isForDownload: true);
      },
      icon: Icon(
        Icons.download_outlined,
        color: AppColors.fontColorDark,
      ));

  IconButton buildLanguageButton() => IconButton(
        onPressed: () {
          userSelectedLanguageId = _viewModel.selectedLanguageId.value;

          final languageSelectionCard = ValueListenableBuilder<int>(
            valueListenable: _viewModel.selectedLanguageId,
            builder: (_, selectedId, __) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(context.isDesktopBrowser ? 24 : 12),
                          topLeft: Radius.circular(context.isDesktopBrowser ? 24 : 12)),
                      color: context.theme.white,
                    ),
                    padding: EdgeInsets.only(
                      left: SmartsellSpacingConstants.spacing24,
                      right: SmartsellSpacingConstants.spacing16,
                      top: SmartsellSpacingConstants.spacing12,
                      bottom: SmartsellSpacingConstants.spacing12,
                    ),
                    // height: 64,
                    child: Row(
                      children: [
                        Icon(
                          Icons.translate_outlined,
                          color: context.theme.black,
                        ),
                        SizedBox(
                          width: SmartsellSpacingConstants.spacing4,
                        ),
                        Text(
                          'Select language',
                          style: context.theme.textTheme.heading3Dark,
                        ),
                        Expanded(child: Container()),
                        SharpsellIconButton(
                          icon: Icons.close,
                          onButtonPressed: () {
                            _viewModel.selectedLanguageId.value = userSelectedLanguageId;
                            RouterCommands.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  Container(height: 1, color: context.theme.grey2),
                  Flexible(
                    child: ClipRRect(
                      child: ListView.separated(
                        clipBehavior: Clip.none,
                        shrinkWrap: true,
                        itemCount: _viewModel.selectedLanguageList.length,
                        separatorBuilder: (context, index) {
                          return Container(height: 1, color: context.theme.grey2);
                        },
                        itemBuilder: (context, index) {
                          final bool isSelected =
                              selectedId == _viewModel.selectedLanguageList[index].id;
                          return ListTile(
                            onTap: () {
                              _viewModel.selectedLanguageId.value =
                                  _viewModel.selectedLanguageList[index].id;
                            },
                            tileColor: isSelected
                                ? context.theme.brandSecondaryLight.withOpacity(0.1)
                                : index.isEven
                                    ? context.theme.white // Alternating white
                                    : context.theme.lightGrey,
                            title: Text(
                              '${_viewModel.selectedLanguageList[index].language} (${_viewModel.selectedLanguageList[index].regLanguage})',
                              style: context.theme.textTheme.paragraph2Dark,
                            ),
                            trailing: isSelected
                                ? Icon(Icons.check_circle,
                                    color: context.theme.brandSecondaryLight) // Checkmark icon
                                : null,
                          );
                        },
                      ),
                    ),
                  ),
                  Container(height: 1, color: context.theme.grey2),
                  Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(context.isDesktopBrowser ? 24 : 0),
                        bottomRight: Radius.circular(context.isDesktopBrowser ? 24 : 0),
                      ),
                      color: context.theme.white,
                    ),
                    padding: EdgeInsets.symmetric(vertical: SmartsellSpacingConstants.spacing16),
                    child: SizedBox(
                      width: 100,
                      child: SharpsellButton(
                        label: 'Continue',
                        hierarchy: ButtonHierarchy.filled,
                        onPressed: () async {
                          if (_viewModel.selectedLanguageList
                              .where((element) => element.id == selectedId)
                              .isNotEmpty) {
                            userSelectedLanguageId = selectedId;
                            context.preferences.setPotdLanguageId(value: selectedId);
                            _viewModel.updatePoster(_viewModel.selectedLanguageList
                                .where((element) => element.id == selectedId)
                                .first);
                          }
                          RouterCommands.pop(context);
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          );

          if (context.isDesktopBrowser) {
            showDialog(
              context: context,
              builder: (_) {
                return Dialog(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 480),
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.all(Radius.circular(SmartsellSpacingConstants.spacing24)),
                    ),
                    child: languageSelectionCard,
                  ),
                );
              },
            );
          } else {
            showModalBottomSheet(
                useSafeArea: true,
                showDragHandle: false,
                isDismissible: false,
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(SmartsellSpacingConstants.spacing24),
                    topRight: Radius.circular(SmartsellSpacingConstants.spacing24),
                  ),
                ),
                builder: (_) {
                  return languageSelectionCard;
                });
          }
        },
        icon: Icon(
          Icons.translate_outlined,
          color: context.theme.black,
        ),
      );
}
