import 'dart:async' show unawaited;
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/choose_presentation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/choose_section.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/reorder_chosen_section.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';

class InputPage extends StatefulWidget {
  const InputPage({Key? key}) : super(key: key);

  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  late InputViewModel viewModel;
  bool isSyncDone = false;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    viewModel = context.read<InputViewModel>();
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.customer_presentation.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.customer_presentation.name);
    context.analytics.sendEvent(Analytics.eventCustomerPresentation, null);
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
        unawaited(_onPresentationPluginSyncEnded());
      },
      bodyBuilder: (_) => getBody(context),
    );
  }

  /// After sync, load DB data then align selected category with tabs (route `-1` → first tab).
  Future<void> _onPresentationPluginSyncEnded() async {
    await viewModel.loadPresentationData();
    if (!mounted) return;
    final selected = viewModel.selectedCategoryId.value;
    if (selected.name == "" && selected.id == -1) {
      final categories = viewModel.getCategories();
      if (categories.isNotEmpty) {
        viewModel.updateSelectedCategoryId(categories[0]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return ValueListenableBuilder<PresentationCategory>(
        valueListenable: viewModel.selectedCategoryId,
        builder: (_, selectedCategory, __) {
          final List<PresentationCategory> categories =
              viewModel.getCategories();
          final List<String> categoryNames =
              categories.map((cat) => cat.name).toList();
          final String selectedCategoryName = selectedCategory.name;

          return Scaffold(
            backgroundColor: context.theme.lightGrey,
            appBar: StandardMobileAppBar(
              title: context.homeScreenWidgetInfo
                  .getWidgetInfo(WidgetName.customer_presentation)
                  .heading,
              description: context
                  .watch<SmartsellAppTexts>()
                  .presentationModuleDescription,
              chipBarSettings: categories.length > 2
                  ? ChipBarSettings(
                      listItems: categoryNames,
                      selected: selectedCategoryName,
                      sectionClicked: (index) {
                        viewModel.isLoadingFirstTime = false;
                        viewModel.updateSelectedCategoryId(categories[index]);
                      },
                    )
                  : null,
            ),
            body: _pluginBody(context),
          );
        },
      );
    } else {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: ValueListenableBuilder<PresentationCategory>(
            valueListenable: viewModel.selectedCategoryId,
            builder: (_, selectedCategory, __) {
              return ValueListenableBuilder<bool>(
                valueListenable: viewModel.isAllMandatoryFieldsEntered,
                builder: (_, isEnabled, __) {
                  return StandardLayout(
                    breadcrumbs: [
                      Breadcrum(
                        title: 'Home',
                        function: () => RouterCommands.goToHome(context),
                      ),
                      Breadcrum(
                        title: context.homeScreenWidgetInfo
                            .getWidgetInfo(WidgetName.customer_presentation)
                            .heading,
                        function: () => null,
                      ),
                    ],
                    currentRoute: AppRouter.productPresentationInput,
                    isSectionHeaderAdded: viewModel
                        .getCategories()
                        .map((e) => e.name)
                        .toList()
                        .isNotEmpty,
                    settings: PageHeaderSettings(
                      title: context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.customer_presentation)
                          .heading,
                      desc: context
                          .watch<SmartsellAppTexts>()
                          .presentationModuleDescription,
                      isBackVisible: true,
                      filledButton: SharpsellButtonSettings(
                        text: 'Create Presentation',
                        prefix: Icons.add_box_outlined,
                        onTap: isEnabled
                            ? () {
                                viewModel.onContinueClick(context);
                              }
                            : null,
                      ),
                    ),
                    sectionHeader: SectionHeader(
                      settings: SectionHeaderSettings(
                        listItems: viewModel
                            .getCategories()
                            .map((e) => e.name)
                            .toList(),
                        selected: selectedCategory.name,
                        sectionClicked: (int index) {
                          viewModel.updateSelectedCategoryId(
                              viewModel.getCategories()[index]);
                        },
                      ),
                    ),
                    child: _pluginBody(context),
                  );
                },
              );
            },
          ),
        ),
      );
    }
  }

  ValueListenableBuilder<PresentationPageState> getBody(BuildContext context) {
    return ValueListenableBuilder<PresentationPageState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        switch (state) {
          case PresentationPageState.init:
            return const SizedBox();
          case PresentationPageState.empty:
            return LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  color: context.theme.white,
                  alignment: Alignment.center,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const EmptyStateWidget(
                          errorImage: 'assets/images/no_content.svg',
                          errorHeading: 'No presentation added yet!',
                          errorSubHeading:
                              'We will notify you when they are available!',
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          case PresentationPageState.showList:
            return _getPresentationCategoriesAndData(context);
        }
      },
    );
  }

  Column _getPresentationCategoriesAndData(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants().s),
            child: LayoutBuilder(
              builder: (context, constraint) {
                return SingleChildScrollView(
                  child: ValueListenableBuilder<WhatsappMessageShareState>(
                    valueListenable: viewModel.whatsappMessageShareState,
                    builder: (_, whatsappMessageShareState, __) {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: constraint.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                              ? constraint.maxWidth -
                                  SmartsellSpacingConstants.maxWidthConstant
                              : 0,
                        ),
                        child: Form(
                          key: formKey,
                          child: Column(
                            children: [
                              ValueListenableBuilder<List<Presentation>>(
                                valueListenable: viewModel.presentationList,
                                builder: (_, presentationList, __) {
                                  return ChoosePresentation(
                                    presentationList: presentationList,
                                    whatsappMessageShareState:
                                        whatsappMessageShareState,
                                  );
                                },
                              ),
                              SizedBox(height: SmartsellSpacingConstants().s),
                              if (whatsappMessageShareState ==
                                  WhatsappMessageShareState.hideWhatsappFlow)
                                Column(
                                  children: [
                                    ValueListenableBuilder<
                                        List<SectionWithInfo>>(
                                      valueListenable: viewModel.sectionList,
                                      builder: (_, sectionList, __) {
                                        return ChooseSection(sectionList);
                                      },
                                    ),
                                    SizedBox(
                                        height: SmartsellSpacingConstants().s),
                                    ValueListenableBuilder<
                                        List<SectionWithInfo>>(
                                      valueListenable:
                                          viewModel.selectedSections,
                                      builder: (_, sectionList, __) {
                                        return ReorderChosenSection(sectionList);
                                      },
                                    ),
                                    SizedBox(
                                        height: SmartsellSpacingConstants().l3),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
        if (BreakPoint.mobile == context.getBreakPoint)
          ValueListenableBuilder<WhatsappMessageShareState>(
            valueListenable: viewModel.whatsappMessageShareState,
            builder: (_, whatsappMessageShareState, __) {
              if (whatsappMessageShareState ==
                  WhatsappMessageShareState.hideWhatsappFlow) {
                return ValueListenableBuilder<bool>(
                  valueListenable: viewModel
                      .isAllMandatoryFieldsEntered,
                  builder: (_, isEnabled, __) {
                    return Padding(
                      padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                      child: SizedBox(
                        width: double.infinity,
                        child: SharpsellButton(
                          label: 'Create Presentation',
                          hierarchy: ButtonHierarchy.filled,
                          state: isEnabled ? ButtonState.default_ : ButtonState.disabled,
                          onPressed: isEnabled ? () => viewModel.onContinueClick(context) : null,
                        ),
                      ),
                    );
                  },
                );
              }
              return Container();
            },
          ),

      ],
    );
  }
}
