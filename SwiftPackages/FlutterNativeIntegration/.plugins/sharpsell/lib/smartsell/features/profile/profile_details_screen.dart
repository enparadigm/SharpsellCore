import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/profile/editable_profile_info.dart';
import 'package:sharpsell/smartsell/features/profile/profile_model.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';

class ProfileDetailsScreen extends StatefulWidget {
  final bool showAsDialog;

  const ProfileDetailsScreen({Key? key, this.showAsDialog = false}) : super(key: key);

  @override
  State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
}

class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  late ProfileModel profileModel;

  @override
  void initState() {
    super.initState();
    profileModel = context.read<ProfileModel>();
    Future.delayed(Duration.zero).then((_) {
      final signature = context.appModel.userSignature.value ??
          context.preferences.getSignature();
      profileModel.load(signature);
      if (profileModel.isSignupState) {
        ToastNew.show(
          context: context,
          showIcon: false,
          type: ToastType.warning,
          duration: const Duration(seconds: 7),
          message: "This email is not registered. Please update the profile to complete your Sign-Up",
        );
      }
    });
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
                SizedBox(height: SmartsellSpacingConstants().l4),
                Text(
                  'Profile Not Found!!',
                  style: context.theme.textTheme.heading2Dark,
                ),
                SizedBox(height: SmartsellSpacingConstants().l4),
              ],
            );
          case ProfileState.showProfile:
            final Widget profile = Column(
              children: [
                if (widget.showAsDialog) SizedBox(height: SmartsellSpacingConstants().xL),
                if (widget.showAsDialog)
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: SmartsellSpacingConstants().fourXL,
                      ),
                      child: Text(
                        'Your Details',
                        style: context.theme.textTheme.heading1Dark,
                      ),
                    ),
                  ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant : 0,
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: SmartsellSpacingConstants().l5),
                              EditableProfileInfo(
                                showEditView: true,
                                profileModel: profileModel,
                                showAsDialog: widget.showAsDialog,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (context.getBreakPoint == BreakPoint.mobile)
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                          child: ValueListenableBuilder<bool>(
                            valueListenable: profileModel.isProfileDetailsUpdated,
                            builder: (_, bool val, __) {
                              return SharpsellButton(
                                label: "Save Changes",
                                hierarchy: ButtonHierarchy.filled,
                                state: val ? ButtonState.default_ : ButtonState.disabled,
                                onPressed: val ? _onProfileSavedClick : null,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  )
              ],
            );
            if (widget.showAsDialog) {
              return SizedBox(
                width: MediaQuery.of(context).size.width * 0.38,
                child: Stack(
                  children: [
                    profile,
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: EdgeInsets.all(SmartsellSpacingConstants().s),
                        child: IconButton(
                          onPressed: () {
                            RouterCommands.pop(context);
                          },
                          icon: Icon(
                            Icons.close_rounded,
                            color: context.theme.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return profile;
            }
        }
      },
    );

    if (widget.showAsDialog) return PopScope(child: body, canPop: !profileModel.isSignupState);
    if (context.getBreakPoint == BreakPoint.mobile) {
      return PopScope(
        canPop: !profileModel.isSignupState,
        child: Scaffold(
          backgroundColor: context.theme.white,
          appBar: const StandardMobileAppBar(
            title: 'Your Details',
          ),
          body: body,
        ),
      );
    } else {
      return PopScope(
        canPop: !profileModel.isSignupState,
        child: Scaffold(
          body: SafeArea(
            child: StandardLayout(
              currentRoute: AppRouter.productDetails,
              disableOtherScreensNavigation: profileModel.isSignupState,
              settings: PageHeaderSettings(
                title: 'Your Details',
                isBackVisible: !profileModel.isSignupState,
                filledButton: context.appModel.userSignature.value != null
                    ? SharpsellButtonSettings(
                        text: 'Save Changes',
                        onTap: _onProfileSavedClick,
                      )
                    : null,
              ),
              breadcrumbs: [
                Breadcrum(
                  title: 'Home',
                  function: profileModel.isSignupState ? () {} : () => RouterCommands.goToHome(context),
                ),
                Breadcrum(
                  title: 'Profile',
                  function: profileModel.isSignupState ? () {} : () => RouterCommands.pop(context),
                ),
                Breadcrum(
                  title: 'Your Details',
                  function: () => null,
                ),
              ],
              child: body,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _onProfileSavedClick() async {
    await profileModel.updateUserDetails(
      updatedValues: profileModel.userEditedValues,
      context: context,
      onSavingEmptyValue: (key) {
        Toast.show(
          context: context,
          duration: const Duration(seconds: 4),
          text: "$key can't be be empty. Add proper value to save your changes.",
        );
      },
      onSuccess: () {
        Log.i("Sharpsell - Profile details updated successfully");
        profileModel.updateSignature(currentSignature: context.appModel.userSignature.value!);
        if (profileModel.isSignupState) {
          final loginData = context.preferences.getLoginNewData();
          if (loginData != null) {
            loginData.user.isSignupRequired = false;
            context.preferences.setLoginNewResponse(loginData);
            Toast.show(context: context, text: SharpsellStringConstants.profileChangesSaved);
            RouterCommands.goToHome(context);
          } else {
            Log.e("Sharpsell - No login data present in shared preferences");
            Toast.show(context: context, text: "Oops! An error occurred");
          }
        } else {
          Toast.show(context: context, text: SharpsellStringConstants.profileChangesSaved);
          RouterCommands.pop(context);
        }
      },
    );
  }
}
