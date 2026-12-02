import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/profile/editable_profile_info.dart';
import 'package:sharpsell/smartsell/features/profile/profile_dialogs.dart';
import 'package:sharpsell/smartsell/features/profile/profile_model.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/confimration_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:universal_platform/universal_platform.dart';

class ProfileScreen extends StatefulWidget {
  final bool showAsDialog;

  const ProfileScreen({Key? key, this.showAsDialog = false}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late ProfileModel profileModel;

  @override
  void initState() {
    super.initState();
    profileModel = context.read<ProfileModel>();
    profileModel.load(SharpsellPreference().getSignature());
  }

  @override
  Widget build(BuildContext context) {
    final Widget body = ValueListenableBuilder<ProfileState>(
      valueListenable: profileModel.state,
      builder: (_, state, __) {
        switch (state) {
          case ProfileState.loading:
            return const SizedBox();
          case ProfileState.noData:
            return Column(
              children: [
                SizedBox(height: SmartsellSpacingConstants().l5),
                Text('Profile Not Found!!', style: context.theme.textTheme.heading2Dark),
                SizedBox(height: SmartsellSpacingConstants().l5),
                if (!Config.isSdk)
                  _ProfileOption(
                    // asset: 'assets/images/ic_logout.svg',
                    text: 'Logout',
                    iconData: Icons.logout_outlined,
                    assetColor: context.theme.brandSecondaryLight,
                    textStyle: widget.showAsDialog
                        ? context.theme.textTheme.paragraph1Dark.copyWith(
                            color: context.theme.brandSecondaryLight,
                          )
                        : context.theme.textTheme.heading3Dark.copyWith(
                            color: context.theme.brandSecondaryLight,
                          ),
                    onClick: () async {
                      profileModel.logout(context);
                    },
                    showAsDialog: widget.showAsDialog,
                  ),
              ],
            );
          case ProfileState.showProfile:
            final scrollView = LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : 0,
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: SmartsellSpacingConstants().l5),
                        EditableProfileInfo(
                          showEditView: false,
                          profileModel: profileModel,
                          showAsDialog: widget.showAsDialog,
                        ),
                        SizedBox(
                          height: widget.showAsDialog
                              ? SmartsellSpacingConstants().l1
                              : SmartsellSpacingConstants().doubleXL,
                        ),
                        ...profileOptions,
                        SizedBox(height: SmartsellSpacingConstants().s),
                        if (!Config.isSdk) logout,
                        SizedBox(height: SmartsellSpacingConstants().s),
                      ],
                    ),
                  ),
                );
              },
            );
            if (widget.showAsDialog) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: MediaQuery.of(context).size.width * 0.22, child: scrollView),
                  SizedBox(height: SmartsellSpacingConstants().xL),
                ],
              );
            }
            return Column(
              children: [
                Expanded(child: scrollView),
                SizedBox(height: SmartsellSpacingConstants().l1),
                LayoutBuilder(
                  builder: (context, constraints) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                            ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                            : 0,
                      ),
                      child: Column(
                        children: [
                          if (profileModel.previousLoginAt != null &&
                              profileModel.previousLoginAt!.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(
                                bottom: SmartsellSpacingConstants.spacing8,
                              ),
                              child: Text(
                                "Previous log in: ${profileModel.previousLoginAt!}",
                                style: context.theme.textTheme.paragraph2Dark.copyWith(
                                    color: context.theme.darkGrey, fontWeight: FontWeight.w700),
                              ),
                            ),
                          Text(
                            profileModel.appVersionString,
                            style: context.theme.textTheme.paragraph1Dark
                                .withColor(context.theme.darkGrey),
                          ),
                          if (SharpsellPreference()
                                  .getCompanyInfo()
                                  ?.global
                                  .isGuestUserDeletionAllowed ??
                              false)
                          Padding(
                            padding: EdgeInsets.only(top: SmartsellSpacingConstants.spacing8),
                            child: InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => ConfirmationPopup(
                                    titleText: 'Delete Account',
                                    messageText:
                                        'Are you sure you want to delete your account?',
                                    cancelButtonText: 'Cancel',
                                    actionButtonText: 'Delete',
                                    onClickCancel: () {
                                      RouterCommands.pop(dialogContext);
                                    },
                                    onClickAction: () async {
                                      RouterCommands.pop(dialogContext);
                                      await profileModel.deleteUser(context);

                                    },
                                  ),
                                );
                              },
                              child: Text(
                                'Delete Account',
                                style: context.theme.textTheme.paragraph5Dark
                                    .withColor(context.theme.darkGrey),
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: SmartsellSpacingConstants().l1),
              ],
            );
        }
      },
    );
    if (widget.showAsDialog) return body;
    if (context.getBreakPoint == BreakPoint.mobile) {
      return Scaffold(
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: 'Profile',
        ),
        body: body,
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: StandardLayout(
            currentRoute: AppRouter.profile,
            settings: PageHeaderSettings(
              title: 'Profile',
              isBackVisible: true,
              filledButton: SharpsellButtonSettings(
                prefix: Icons.edit_outlined,
                text: 'Edit',
                onTap: () => context.pushNamed(AppRouter.profileDetails),
              ),
            ),
            breadcrumbs: [
              Breadcrum(
                title: 'Home',
                function: () => RouterCommands.goToHome(context),
              ),
              Breadcrum(
                title: 'Profile',
                function: () => null,
              ),
            ],
            child: body,
          ),
        ),
      );
    }
  }

  List<Widget> get profileOptions => [
        yourSignatureAndDetail,
        if (profileModel.shouldShowCertificateTile) SizedBox(height: SmartsellSpacingConstants().s),
        if (profileModel.shouldShowCertificateTile) earnedCertificate,
        // const SizedBox(height: 8),
        // refreshAllData, if in case want to add the sync back check the functionality on home_screen_shell.dart for the background sync
        SizedBox(height: SmartsellSpacingConstants().s),
        privacyPolicy,
      ];

  Widget get yourSignatureAndDetail => _ProfileOption(
        // asset: 'assets/images/ic_signature_details.svg',
        iconData: Icons.fact_check_outlined,
        assetColor: context.theme.black,
        text: 'My Signature',
        onClick: () {
          if (widget.showAsDialog) {
            RouterCommands.pop(context);
            showEditProfileDialog(context);
          } else {
            context.pushNamed(AppRouter.profileDetails);
          }
        },
        textStyle: widget.showAsDialog
            ? context.theme.textTheme.paragraph1Dark
            : context.theme.textTheme.heading3Dark,
        showAsDialog: widget.showAsDialog,
      );

  Widget get earnedCertificate => _ProfileOption(
        // asset: 'assets/images/ic_earned_certificate.svg',
        text: 'My Certificates',
        iconData: Icons.military_tech_outlined,
        assetColor: context.theme.black,
        onClick: () {
          if (widget.showAsDialog) RouterCommands.pop(context);
          if (ModuleRegistry.isAvailable(SharpsellModuleName.launchpad)) {
            context.pushNamed(
              AppRouter.yourProgress,
              queryParameters: {
                AppRouter.argProgressScreenInitialTabIndex: '2',
                AppRouter.argIsFromRoleplayScreen: 'false',
              },
            );
          }
        },
        textStyle: widget.showAsDialog
            ? context.theme.textTheme.paragraph1Dark
            : context.theme.textTheme.heading3Dark,
        showAsDialog: widget.showAsDialog,
      );

  // Widget get refreshAllData => _ProfileOption(
  //       // asset: 'assets/images/ic_sync.svg',
  //       text: 'Refresh all data',
  //       assetColor: context.theme.fullBlack,
  //       onClick: () {
  //         if (widget.showAsDialog) RouterCommands.pop(context);
  //         showDialogForSync(
  //           context: context,
  //           showDownloadList: true,
  //           isAutoSync: false,
  //           onSyncEnd: (state, message) {
  //             if (!mounted) return;
  //             if (message.isNotEmpty) {
  //               Toast.show(context: context, text: message);
  //             }
  //             RefreshHomePageCommand().run();
  //           },
  //         );
  //       },
  //       textStyle: widget.showAsDialog
  //           ? context.theme.textTheme.paragraph1Dark
  //           : context.theme.textTheme.heading3Dark,
  //       showAsDialog: widget.showAsDialog,
  //     );

  Widget get privacyPolicy => _ProfileOption(
        // asset: 'assets/images/ic_privacy_policy.svg',
        text: 'Privacy policy',
        iconData: Icons.policy_outlined,
        assetColor: context.theme.black,
        onClick: () async {
          if (widget.showAsDialog) RouterCommands.pop(context);
          final PackageInfo info = await PackageInfo.fromPlatform();
          final uriParts =
              Uri.parse(SharpsellPreference().getConfig()?.baseUrl ?? "").host.split('.');
          String domain;
          if ((SharpsellPreference().getConfig()?.baseUrl ?? "").contains("sharpselltech.com")) {
            domain = "sharpselltech.com";
          } else {
            domain = "enparadigmtech.com";
          }
          ActionIntent.openUrlInApp(
            context: context,
            url:
                'https://$domain/privacy-policy?id=${UniversalPlatform.isWeb ? SharpsellPreference().getCompanyInfo()?.code : info.packageName}',
          );
        },
        textStyle: widget.showAsDialog
            ? context.theme.textTheme.paragraph1Dark
            : context.theme.textTheme.heading3Dark,
        showAsDialog: widget.showAsDialog,
      );

  Widget get logout => _ProfileOption(
        // asset: 'assets/images/ic_logout.svg',
        text: 'Logout',
        iconData: Icons.logout_outlined,
        assetColor: context.theme.brandSecondaryLight,
        onClick: () async {
          if (widget.showAsDialog) RouterCommands.pop(context);
          profileModel.logout(context);
        },
        textStyle: widget.showAsDialog
            ? context.theme.textTheme.paragraph1Dark.copyWith(
                color: context.theme.brandSecondaryLight,
              )
            : context.theme.textTheme.heading3Dark.copyWith(
                color: context.theme.brandSecondaryLight,
              ),
        showAsDialog: widget.showAsDialog,
      );

  Widget get divider => Padding(
        padding: EdgeInsets.symmetric(
          horizontal:
              widget.showAsDialog ? SmartsellSpacingConstants().l4 : SmartsellSpacingConstants().m,
          vertical: SmartsellSpacingConstants().l1,
        ),
        child: Divider(
          height: 1,
          color: widget.showAsDialog ? context.theme.darkGrey2Deprecated : context.theme.lightGrey,
          thickness: 1,
        ),
      );
}

class _ProfileOption extends StatelessWidget {
  final IconData iconData;
  final String text;
  final Color assetColor;
  final TextStyle textStyle;
  final VoidCallback onClick;
  final bool showAsDialog;

  const _ProfileOption({
    required this.iconData,
    required this.text,
    required this.assetColor,
    required this.textStyle,
    required this.onClick,
    required this.showAsDialog,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: SizedBox(
        height: 48,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal:
                showAsDialog ? SmartsellSpacingConstants().l4 : SmartsellSpacingConstants().m,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: context.theme.white,
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              boxShadow: [
                BoxShadow(
                  color: context.theme.black.withOpacity(0.1),
                  spreadRadius: 2.0,
                  blurRadius: 2,
                ),
              ],
            ),
            child: Row(
              children: [
                SizedBox(width: SmartsellSpacingConstants().l1),
                Icon(
                  iconData,
                  color: assetColor,
                  size: 24,
                ),
                // SvgPicture.asset(asset,
                //     height: 24,
                //     width: 24,
                //     color: assetColor,
                //     package: 'sharpsell'),
                SizedBox(width: SmartsellSpacingConstants().m),
                Expanded(child: Text(text, style: textStyle, maxLines: 1)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
