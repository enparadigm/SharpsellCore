import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/module/sync_end_data.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/home/home_page/go_to_correct_page_via_widget_name_command.dart';
import 'package:sharpsell/smartsell/features/home/home_page/product_search_delegate.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/home_directory_content.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';
import 'package:sharpsell/smartsell/models/network/user_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/utility.dart';

enum HomePageState {
  init, //state when sync is happening
  showUi, //state when showing the home page ui
  showProducts,
  showMfProducts,
}

class HomeViewModel {
  final SmartsellDatabase db;
  final RestClient api;
  final ProductSearchDelegate productsDelegate;
  final ProductSearchDelegate mfProductsDelegate;
  final Analytics analytics;
  final SharpsellPreference pref;
  HomeDirectoryContent? homeDirectory;

  final ValueNotifier<HomePageState> state = ValueNotifier(HomePageState.init);
  final ValueNotifier<bool> _isHomeScreenLayoutUpdated = ValueNotifier(false);
  final ValueNotifier<bool> showClearSearchIcon = ValueNotifier(false);
  /// Incremented when sync completes so plugin widgets can refetch their data.
  final ValueNotifier<int> pluginDataVersion = ValueNotifier(0);
  bool isMfSalesBundleAdded = false;

  HomeViewModel({
    required this.db,
    required this.api,
    required this.productsDelegate,
    required this.mfProductsDelegate,
    required this.analytics,
    required this.pref,
  });

  void startSync() {
    state.value = HomePageState.init;
  }

  /// After sync API: loads home directory + products, builds course map and recommendation,
  /// then shows UI. Cleanup and layout checks run after so first paint is not blocked.
  Future<void> syncEnd() async {
    HomeScreenShell.sendLogs("SYNCENDED", "SYNC ENDED");
    homeDirectory = await db.directoryDao.getHomeDirectoryContent();
    HomeScreenShell.sendLogs("getHomeDirectoryContent", "SYNC ENDED");
    productsDelegate.loadProductsData();
    HomeScreenShell.sendLogs("loadProductsData", "SYNC ENDED");

    ModuleRegistry.onSyncEndAll(SyncEndData(pluginDataVersion: pluginDataVersion));

    state.value = HomePageState.showUi;
    deleteAllUnMappedFiles();

    await checkForHomeScreenLayoutUpdates(
      onUpdateComplete: () {
        Log.i("Sharpsell - Home screen updated");
        _isHomeScreenLayoutUpdated.value = !_isHomeScreenLayoutUpdated.value;
         //This will call every module's onHomeScreenReady method to perform any module specific work
        ModuleRegistry.onHomeScreenReadyAll();
      },
    );
  }

  Future<void> deleteAllUnMappedFiles() async {
    try {
      final HashSet<String> mappedFileUrls =
          await db.directoryDao.getFileDownloadUrlsForAllContent();
      final Set<String> mappedModuleUrls =
          await ModuleRegistry.getAllDownloadUrlsFromAllModules();
      final List<String> downloadedFileUrls = await FileStore.contentCache.savedUrls;
      await Future.forEach(downloadedFileUrls, (String url) async {
        if (!mappedFileUrls.contains(url) && !mappedModuleUrls.contains(url)) {
          await FileStore.contentCache.removeFile(url);
        }
      });
    } catch (error, _) {
      Log.e("Sharpsell - Error deleting unmapped files: $error");
    }
  }

  void searchProduct(String query) {
    if (query.isEmpty) {
      showClearSearchIcon.value = false;
      state.value = HomePageState.showUi;
    } else {
      showClearSearchIcon.value = true;
      state.value = HomePageState.showProducts;
    }
    productsDelegate.search(query);
  }

  void searchMfProduct(String query) {
    if (query.isEmpty) {
      showClearSearchIcon.value = false;
      state.value = HomePageState.showUi;
    } else {
      showClearSearchIcon.value = true;
      state.value = HomePageState.showMfProducts;
    }
    mfProductsDelegate.search(query);
  }

  void clearSearch(BuildContext context) {
    showClearSearchIcon.value = false;
    final existingState = state.value;
    state.value = HomePageState.showUi;
    productSearchController.clear();
    if(existingState == HomePageState.showProducts) {
      productsDelegate.resetSearch(context, isFromHome: true);
    } else if(existingState == HomePageState.showMfProducts) {
      mfProductsDelegate.resetSearch(context, isFromHome: true);
    }
  }

  Future<void> sendHomeEvent() async {
    final props = HashMap<String, dynamic>();
    props[Analytics.propertyLastSuccessfulSync] =
        pref.getLastSuccessfulHomescreenSyncIso() ?? '';
    analytics.sendEvent(Analytics.eventHomeScreen, props);
    //todo: there is no user group id in core service - merge comment surya
    // await analytics.setUserProperty(
    //   name: 'user_group_id',
    //   value: pref.getLoginData()!.user.userGroupId.toString(),
    // );
  }

  void sendSaleBundlePageVisitEvent({
    required bool isFromHomeScreenSeeAllButton,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertySource] = isFromHomeScreenSeeAllButton
        ? Analytics.analyticSalesBundleHomeScrnSeeAllBtn
        : Analytics.analyticSalesBundleNoSearchResultBtn;
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.product_bundle.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.product_bundle.name);
    analytics.sendEvent(Analytics.eventSalesBundle, eventProperty);
  }

  void sendMfSaleBundlePageVisitEvent({
    required bool isFromHomeScreenSeeAllButton,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertySource] = isFromHomeScreenSeeAllButton
        ? Analytics.analyticSalesBundleHomeScrnSeeAllBtn
        : Analytics.analyticSalesBundleNoSearchResultBtn;
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.mf_sales_bundle.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.mf_sales_bundle.name);
    analytics.sendEvent(Analytics.eventMfSalesBundle, eventProperty);
  }

  TextEditingController get productSearchController => productsDelegate.searchController;

  TextEditingController get mfProductSearchController => mfProductsDelegate.searchController;

  ValueNotifier<bool> get isHomeScreenLayoutUpdated => _isHomeScreenLayoutUpdated;

  NewHomeScreenLayout? get homeLayout => pref.getLoginNewData()?.homeScreenLayout;

  Future<void> navigate({
    required BuildContext context,
    required NewHomeScreenBody selectedWidget,
  }) async {
    if (!SharpsellPreference().getIsDummyHome) {
      Log.d("Navigating to ${selectedWidget.name}");
      if (selectedWidget.name == 'social_media') {
        sharpSellEventBus.fire(OnScreenRedirect(selectedWidget.name));
      }
      // Restricting multiple taps to open the page multiple times
      return EasyDebounce.debounce(
          'navigate-correct-page-de-bouncer', const Duration(milliseconds: 500), () async {
        await HomeScreenNavigationHelper()
            .openViaRouteLocation(context: context, selectedWidgetDetails: selectedWidget);
      });
    }
  }

  Future<void> checkForHomeScreenLayoutUpdates({required Function() onUpdateComplete}) async {
    Log.i("Sharpsell - checking home screen layout updates....");

    await SharpsellApiService().restClient.getUser().then((getUserResponse) {
      HomeScreenShell.sendLogs("getUser", "SYNC ENDED");
      final List<ActivePlugin?> activePlugins = getUserResponse.data.activePlugins;
      final LoginResponseData? loginResponseData = SharpsellPreference().getLoginNewData();
      final NewHomeScreenLayout updatedHomeScreenLayout = getUserResponse.data.homeScreenLayout;
      final List<NewHomeScreenBody> homeScreenTileUpdated = [];

      /// Removing home screen body content if that plugin is empty
      if (activePlugins.isNotEmpty) {
        /// Algorithm
        /// 1. Loop through active plugins && check if the active plugin is enabled value
        /// 2. Loop through home screen body && remove the content if the respective plugin is not enabled or not available on the active plugin list
        /// 3. Update the new value to updatedHomeScreenLayout
        for (final tab in updatedHomeScreenLayout.tabs) {
          for (final grid in tab.grids) {
            for (final homeScreenTile in grid.widgets) {
              for (final plugin in activePlugins) {
                if (homeScreenTile.name == plugin?.name && plugin!.isEnabled) {
                  homeScreenTile.appLinkId = plugin.appLinkId;
                  homeScreenTile.appLink = plugin.appLink;
                  homeScreenTileUpdated.add(homeScreenTile);
                  break;
                }
              }
            }
          }
        }
      }
      HomeScreenShell.sendLogs("Update plugins, home screen json and user info", "SYNCEND");

      for (final tab in updatedHomeScreenLayout.tabs) {
        // Process each grid - iterate by index to avoid issues with list modification
        for (int i = tab.grids.length - 1; i >= 0; i--) {
          if (i >= tab.grids.length) continue; // Safety check
          final grid = tab.grids[i];
          final String gridIdentifier = grid.heading ?? grid.name ?? 'unnamed';
          try {
            if (grid.name == WidgetName.mf_sales_bundle.name ||
                grid.name == WidgetName.product_bundle.name ||
                grid.name == WidgetType.welcomeText.name ||
                grid.name == WidgetName.launchpad.name) {
              // Check if there's an enabled plugin matching this grid's name
              final bool isPluginEnabled = activePlugins
                  .where((element) => element?.name == grid.name && element?.isEnabled == true)
                  .isNotEmpty;
              if (!isPluginEnabled) {
                tab.grids.removeAt(i);
                Log.i("Sharpsell - Removing grid: ${grid.name} (no enabled plugin found)");
              }
            } else {
              // Use removeWhere to safely remove widgets during iteration
              grid.widgets.removeWhere((homeScreenTile) {
                if (homeScreenTile.name == 'divider') {
                  return false; // Never remove divider widgets
                }

                // Check if there's an enabled plugin matching this widget's name
                // If activePlugins is empty, remove all widgets (except dividers)
                final bool isPluginEnabled = activePlugins.isNotEmpty &&
                    activePlugins
                        .where((element) =>
                            element?.name == homeScreenTile.name && element?.isEnabled == true)
                        .isNotEmpty;

                return !isPluginEnabled; // Remove if no enabled plugin found
              });

              // Remove empty grids (only if grid has no name or empty name)
              if (isContainerGrid(grid.gridType) && grid.widgets.isEmpty) {
                tab.grids.removeAt(i);
              }
            }
          } catch (e, stackTrace) {
            Log.e("Sharpsell - Error processing grid $gridIdentifier: $e");
            Log.e("Sharpsell - Stack trace: $stackTrace");
          }
        }
      }

      // Always save the updated layout after widget removal, even if it appears the same
      // because we've modified it by removing widgets
      if (loginResponseData != null) {
        updateLoginDetails(loginResponseData, updatedHomeScreenLayout, getUserResponse);
        onUpdateComplete();
      } else {
        onUpdateComplete();
      }
    }).onError((error, stackTrace) {
      onUpdateComplete();
    });
  }

  void updateLoginDetails(
    LoginResponseData loginResponseData,
    NewHomeScreenLayout updatedHomeScreenLayout,
    GetUserResponse getUserResponse,
  ) {
    final LoginResponseData loginResponse = LoginResponseData(
      accessToken: loginResponseData.accessToken,
      homeScreenLayout: updatedHomeScreenLayout,
      refreshToken: loginResponseData.refreshToken,
      metaRules: getUserResponse.data.metaRules,
      activePlugins: getUserResponse.data.activePlugins,
      user: getUserResponse.data.user,
    );
    SharpsellPreference().setLoginNewResponse(loginResponse);
    LoginHelper.modifyLoginResponseAndDownloadIcons(loginResponse: loginResponse);
  }

  bool isContainerGrid(GridType gridType) {
    return ([GridType.staggered, GridType.horizontalList, GridType.grid].contains(gridType));
  }
}
