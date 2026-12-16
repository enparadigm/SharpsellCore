import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/error_popup_card.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/simple_directory.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/two_tier_directory.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/home_directory_content.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/content.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/directory_with_info.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class DirectoriesPage extends StatefulWidget {
  const DirectoriesPage({Key? key}) : super(key: key);

  @override
  _DirectoriesPageState createState() => _DirectoriesPageState();
}

class _DirectoriesPageState extends State<DirectoriesPage>
    with TickerProviderStateMixin {
  late DirectoryViewModel viewModel;
  bool isSyncDone = false;

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    viewModel = context.read<DirectoryViewModel>();
  }

  Future<void> getData(DirectoryViewModel vm) async {
    await vm.loadDirectoryData();
  }

  Widget _pluginBody() {
    if (isSyncDone) {
      return _directoryListBody();
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded: (_) {
        if (!mounted) return;
        setState(() => isSyncDone = true);
        viewModel.loadDirectoryData();
      },
      bodyBuilder: (_) => _directoryListBody(),
    );
  }

  Widget _directoryListBody() {
    return Column(
      children: [
        Expanded(
          child: ValueListenableBuilder<DirectoryState>(
            valueListenable: viewModel.state,
            builder: (_, state, __) {
              Widget body;
              switch (state) {
                case DirectoryState.loading:
                  body = const Center(child: CircularLoader());
                  break;
                case DirectoryState.noContent:
                  body = LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: Container(
                          alignment: Alignment.center,
                          constraints:
                              BoxConstraints(minHeight: constraints.maxHeight),
                          child: Column(
                            children: [
                              SizedBox(height: constraints.maxHeight / 4),
                              const EmptyStateWidget(
                                errorImage: 'assets/images/no_content.svg',
                                errorHeading: 'No content added yet!',
                                errorSubHeading:
                                    'Come back later when more content is updated!',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                  break;
                case DirectoryState.noContentOnSearch:
                  body = LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: Container(
                          alignment: Alignment.center,
                          constraints:
                              BoxConstraints(minHeight: constraints.maxHeight),
                          child: Column(
                            children: [
                              const EmptyStateWidget(
                                errorImage: 'assets/images/no_content.svg',
                                errorHeading: 'Filter result not found!',
                                errorSubHeading:
                                    'We’re sorry, we didn’t find any results for your applied filters. Try searching without filter',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                  break;
                case DirectoryState.showContent:
                  body = viewModel.isTwoTierDirectory
                      ? const TwoTierDirectory()
                      : const SimpleDirectory();
                  break;
                case DirectoryState.error:
                  body = Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(color: context.theme.darkGrey),
                      Dialog(
                        insetPadding:
                            const EdgeInsets.symmetric(horizontal: 25),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        child: ErrorPopupCard(
                          title: 'Oh Snap! We are sorry',
                          contents: [
                            Text(
                              "We are unable to find the content you are looking for.\n\nPlease try again later or get in touch with",
                              textAlign: TextAlign.center,
                              style: context.theme.textTheme.heading3Dark
                                  .copyWith(fontSize: 15),
                            ),
                            InkWell(
                              child: const Text(
                                "customer.success@sharpsell.ai",
                                textAlign: TextAlign.center,
                                style:
                                    TextStyle(fontSize: 15, color: Colors.blue),
                              ),
                              onTap: () async => launchUrl(Uri.parse(
                                  "mailto:customer.success@sharpsell.ai")),
                            ),
                          ],
                          onButtonPressed: () async {
                            int directoryId = -1;
                            final HomeDirectoryContent? homeDirectory =
                                await context.db.directoryDao
                                    .getHomeDirectoryContent();
                            if (homeDirectory != null) {
                              directoryId = homeDirectory.contentId;
                            }
                            RouterCommands.goToMcDirectory(
                              context: context,
                              directoryId: directoryId,
                              isTwoTier: true,
                              isFirstPage: true,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                  break;
              }
              return body;
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return ValueListenableBuilder<DirectoryWithInfo?>(
        valueListenable: viewModel.currDirectory,
        builder: (_, directoryWithInfo, __) => Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: context.theme.white,
            appBar: StandardMobileAppBar(
            title: viewModel.isFirstDirectoryPage
                ? context.homeScreenWidgetInfo
                        .getWidgetInfo(WidgetName.marketing_collateral)
                        .heading
                : directoryWithInfo?.directory.name ?? "",
            searchBarSettings: SearchBarSettings(
              searchController: viewModel.searchController,
              searchChanged: (query) {
                viewModel.search(query);
              },
              searchString: 'What are you looking for?',
            ),
          ),
          body: _pluginBody(),
        ),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: ValueListenableBuilder<DirectoryWithInfo?>(
            valueListenable: viewModel.currDirectory,
            builder: (_, directoryWithInfo, __) {
              final viewModel = context.read<DirectoryViewModel>();
              final List<Content> content = viewModel.tempContentForAllLanguages
                  .where((obj) =>
                      obj is DirectoryWithInfo && obj.childContent.isNotEmpty)
                  .toList();

              final List<String> listItems = content
                  .map((c) => c.getNameForLanguage(c.getLanguageId()))
                  .toList();
              if (listItems.isNotEmpty) {
                listItems.insert(0, "All");
              }
              viewModel.chipsControllerMap.putIfAbsent(
                "${directoryWithInfo?.directory.id}",
                () => TabController(length: listItems.length, vsync: this),
              );
              return ValueListenableBuilder<List<Content>>(
                valueListenable: viewModel.contentForDisplay,
                builder: (_, contentList, __) {
                  return StandardLayout(
                    currentRoute: AppRouter.mcDirectory,
                    settings: PageHeaderSettings(
                      title: viewModel.isFirstDirectoryPage
                          ? context.homeScreenWidgetInfo
                              .getWidgetInfo(WidgetName.marketing_collateral)
                              .heading
                          : directoryWithInfo?.directory.name ?? "",
                      isSearchVisible: true,
                      searchChanged: (query) {
                        viewModel.search(query);
                      },
                      isBackVisible: true,
                      searchController: searchController,
                    ),
                    isSectionHeaderAdded: listItems.isNotEmpty,
                    sectionHeader: SectionHeader(
                      settings: SectionHeaderSettings(
                        listItems: listItems,
                        selected: viewModel.currentCategory,
                        //   chipsController: viewModel.chipsControllerMap["${directoryWithInfo?.directory.id}"],
                        sectionClicked: (index) {
                          searchController.clear();
                          viewModel.search("");
                          viewModel.currentCategory = listItems[index];
                          getData(viewModel);
                        },
                      ),
                    ),
                    breadcrumbs: [
                      Breadcrum(
                        title: 'Home',
                        function: () => RouterCommands.goToHome(context),
                      ),
                      Breadcrum(
                        title: context.homeScreenWidgetInfo
                            .getWidgetInfo(WidgetName.marketing_collateral)
                            .heading,
                        function: () => (!viewModel.isFirstDirectoryPage)
                            ? RouterCommands.pop(context)
                            : null,
                      ),
                      if (!viewModel.isFirstDirectoryPage)
                        Breadcrum(
                          title: viewModel.currDirectory.value != null
                              ? viewModel.currDirectory.value!.directory.name
                              : "",
                          function: () => null,
                        ),
                    ],
                    child: _pluginBody(),
                  );
                },
              );
            },
          ),
        ),
      );
    }
  }

  Widget headingText() {
    return Padding(
      padding: EdgeInsets.only(left: SmartsellSpacingConstants().m),
      child: viewModel.isFirstDirectoryPage
          ? Text(
              context.homeScreenWidgetInfo
                  .getWidgetInfo(WidgetName.marketing_collateral)
                  .heading,
              style: context.theme.textTheme.heading1Dark,
            )
          : ValueListenableBuilder<DirectoryWithInfo?>(
              valueListenable: viewModel.currDirectory,
              builder: (_, directoryWithInfo, __) => Text(
                directoryWithInfo?.directory.name ?? "",
                style: context.theme.textTheme.heading1Dark,
              ),
            ),
    );
  }

}
