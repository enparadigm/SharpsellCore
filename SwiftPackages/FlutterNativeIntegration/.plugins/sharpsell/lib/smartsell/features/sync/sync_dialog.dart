import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/smartsell/features/sync/widgets/api_call_widgets.dart';
import 'package:sharpsell/smartsell/features/sync/widgets/file_download_widgets.dart';
import 'package:sharpsell/smartsell/features/sync/widgets/info_widgets.dart';

typedef OnSyncEnd = void Function(SyncState state, String message);

class SyncDialog extends StatefulWidget {
  final bool showDownloadList;
  final bool isAutoSync;
  final OnSyncEnd onSyncEnd;
  final bool forceSync;

  const SyncDialog({
    required this.showDownloadList,
    required this.isAutoSync,
    required this.onSyncEnd,
    Key? key,
    this.forceSync = false,
  }) : super(key: key);

  @override
  _SyncDialogState createState() => _SyncDialogState();
}

class _SyncDialogState extends State<SyncDialog> {
  late SyncViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<SyncViewModel>();
    viewModel.start(
      showDownloadList: widget.showDownloadList,
      isAutoSync: widget.isAutoSync,
      forceSync: widget.forceSync,
      context: context,
      onSyncEnd: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SyncState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        switch (state) {
          case SyncState.init:
          case SyncState.infoKill:
          case SyncState.infoKillForceLogout:
          case SyncState.infoWarn:
          case SyncState.forceLogout:
            return const SizedBox();
          case SyncState.apiCallStart:
            return const ApiCallStart();
          case SyncState.apiCallFail:
            return ApiCallFail(onPop: _popDialog);
          case SyncState.apiCallSuccess:
            return _DummyWidget(onPop: _popDialog, message: viewModel.syncMsg);
          case SyncState.fileDownloadNoNewFile:
            return FileDownloadNoNewFile(
              pop: () {
                _popDialog("");
              },
            );
          case SyncState.fileDownloadPermission:
            return FileDownloadPermission(
              viewModel: viewModel,
              pop: (bool data) {
                if (data) {
                  viewModel.startFileDownloads();
                } else {
                  _popDialog("");
                }
              },
            );
          case SyncState.fileDownloadStart:
            return FileDownloadStart(
              viewModel: viewModel,
              pop: () {
                _popDialog("");
              },
            );
          case SyncState.fileDownloadSuccess:
            return FileDownloadSuccess(
              pop: () {
                _popDialog("");
              },
            );
          case SyncState.fileDownloadFail:
            return FileDownloadFail(
              pop: () {
                _popDialog("");
              },
            );
          case SyncState.infoLogOut:
            return InfoLogout();
          // case SyncState.infoKill:
          //   return const InfoKill();
          // case SyncState.infoWarn:
          //   return InfoWarn(
          //     pop: () {
          //       _popDialog("");
          //     },
          //   );
        }
      },
    );
  }

  void _popDialog(String message) {
    // RouterCommands.pop(context);
    widget.onSyncEnd(viewModel.state.value, message);
  }
}

void showDialogForSync({
  required bool showDownloadList,
  required bool isAutoSync,
  required OnSyncEnd onSyncEnd,
  required BuildContext context,
  String? route,
  String? arg,
  bool forceSync = false,
  SyncViewModel? syncViewModel,
}) {
  if (syncViewModel != null) {
    syncViewModel.start(
      showDownloadList: showDownloadList,
      isAutoSync: isAutoSync,
      forceSync: forceSync,
      context: context,
      onSyncEnd: () {
        onSyncEnd(syncViewModel.state.value, syncViewModel.syncMsg);
        handleBackgroundStates(context, syncViewModel);
      },
    );
    return;
  }
  RouterCommands.goToSdkSync(
    context,
    route: route,
    arg: arg,
  );
  // showDialog(
  //   useRootNavigator: false,
  //   context: context,
  //   barrierDismissible: false,
  //   builder: (context) {
  //     return WillPopScope(
  //       onWillPop: () async {
  //         return false;
  //       },
  //       child: Provider<SyncViewModel>(
  //         create: (_) => SyncViewModel(
  //           db: context.db,
  //           pref: context.preferences,
  //           api: context.api,
  //           analytics: context.analytics,
  //         ),
  //         child: SyncDialog(
  //           isAutoSync: isAutoSync,
  //           onSyncEnd: onSyncEnd,
  //           showDownloadList: showDownloadList,
  //         ),
  //       ),
  //     );
  //   },
  // );
}

void showDialogForPermission({
  required Function onSettingsPop,
  required BuildContext context,
}) {
  ValueNotifier<bool> rememberMe =
      ValueNotifier(context.preferences.isDontShowNotificationPermission);
  showDialog(
    useRootNavigator: false,
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: AlertDialog(
          contentPadding: EdgeInsets.only(
            bottom: SmartsellSpacingConstants().s,
            top: SmartsellSpacingConstants().l3,
            left: SmartsellSpacingConstants().l3,
            right: SmartsellSpacingConstants().l3,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/video_challenge/images/ic_caution.svg',
                height: 40,
                width: 40,
                package: 'sharpsell',
              ),
              SizedBox(height: SmartsellSpacingConstants().m),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().m),
                child: Text(
                  "You have disabled notifications for this app.\nTo receive notifications, enable notifications for this app from the ‘Settings’ section of your device.",
                  style: context.theme.textTheme.heading3Dark,
                ),
              ),
              Row(
                children: [
                  ValueListenableBuilder<bool>(
                    valueListenable: rememberMe,
                    builder: (_, rememberme, __) {
                      return Checkbox(
                        value: rememberme,
                        onChanged: (value) {
                          rememberMe.value = value ?? false;
                        },
                        splashRadius: 4,
                      );
                    },
                  ),
                  SizedBox(
                    height: SmartsellSpacingConstants().xS,
                  ),
                  Text(
                    "Don’t show again",
                    style: context.theme.textTheme.paragraph1Dark,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ],
          ),
          actions: <Widget>[
            SharpsellButton(
              label: 'Cancel',
              hierarchy: ButtonHierarchy.text,
              onPressed: () {
                context.preferences.setDontShowNotificationPermission(rememberMe.value);
                Navigator.pop(context);
              },
            ),
            SharpsellButton(
              label: 'Go to Settings',
              hierarchy: ButtonHierarchy.text,
              onPressed: () {
                context.preferences.setDontShowNotificationPermission(rememberMe.value);
                onSettingsPop();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    },
  );
}


Future<void> handleBackgroundStates(BuildContext context, SyncViewModel syncViewModel) async {
  HomeScreenShell.sendLogs("handleBackgroundStates", "UTIL");
  if (syncViewModel.state.value == SyncState.fileDownloadPermission) {
    await showDummyPopup(
      context,
      FileDownloadPermission(
        viewModel: syncViewModel,
        pop: (bool data) async {
          Navigator.pop(context);
          if (data) {
            syncViewModel.startFileDownloads().then((value) {
              Toast.show(
                  context: context,
                  text: syncViewModel.syncMsg,
                  duration: const Duration(seconds: 4));
            });
          }
        },
      ),
    );
  } else if (syncViewModel.state.value == SyncState.infoLogOut) {
    showDummyPopup(context, InfoLogout());
  } else if (syncViewModel.state.value == SyncState.forceLogout) {
    final companyInfo = SharpsellPreference().getCompanyInfo();
    if (companyInfo?.forcedLogoutSettings?.forcedLogoutMessage != null &&
        companyInfo!.forcedLogoutSettings!.forcedLogoutMessage!.isNotEmpty) {
      await GetCompanyDetails.showAppUpdateDialog(
        context,
        heading: 'You have been logged out!',
        message: companyInfo.forcedLogoutSettings!.forcedLogoutMessage!,
        dismissDialogOnBack: false,
        onButtonClick: () async {
          await Logout.logout(context);
        },
      );
    } else {
      await Logout.logout(context);
    }
  } else if (syncViewModel.state.value == SyncState.infoWarn ||
      syncViewModel.state.value == SyncState.infoKill ||
      syncViewModel.state.value == SyncState.infoKillForceLogout) {
    // showDummyPopup(
    //   context,
    //   InfoWarn(
    //     pop: () {
    //       RouterCommands.pop(context);
    //     },
    //   ),
    // );
    final companyInfo = SharpsellPreference().getCompanyInfo();
    if (companyInfo != null) {
      if (syncViewModel.state.value == SyncState.infoKill ||
          syncViewModel.state.value == SyncState.infoKillForceLogout) {
        await GetCompanyDetails.showForceUpdateDialog(context, companyInfo,
            isForceLogout: syncViewModel.state.value == SyncState.infoKillForceLogout,
            moveToSplash: syncViewModel.state.value == SyncState.infoKillForceLogout);
      } else {
        GetCompanyDetails.showSoftUpdateDialog(context, companyInfo);
      }
    } else {
      Log.e("Sharpsell - Cannot show InfoWarn: Company info is null");
      // Fallback: show error message
      Toast.show(
        context: context,
        text: "Sync completed but update information is unavailable. Please try again later.",
        duration: const Duration(seconds: 4),
      );
    }
  }
}

Future<void> showDummyPopup(BuildContext context, Widget child) async {
  await showDialog(
    useRootNavigator: false,
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: child,
      );
    },
  );
}

class _DummyWidget extends StatefulWidget {
  final Function(String) onPop;
  final String message;

  const _DummyWidget({required this.onPop, required this.message});

  @override
  State<_DummyWidget> createState() => _DummyWidgetState();
}

class _DummyWidgetState extends State<_DummyWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      widget.onPop(widget.message);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }
}
