import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/login_disclaimer_dialog.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/theme_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/email_login.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/mobile_login.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_widgets/username_password_login.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class DefaultLoginScreen extends StatefulWidget {
  final Color bgColor;
  final String? ssoButtonTitle;

  const DefaultLoginScreen({
    required this.bgColor,
    Key? key,
    this.ssoButtonTitle,
  }) : super(key: key);

  @override
  _DefaultLoginScreenState createState() => _DefaultLoginScreenState();
}

class _DefaultLoginScreenState extends State<DefaultLoginScreen> with WidgetsBindingObserver {
  late LoginViewModel viewModel;
  ValueNotifier<bool> isLoginScreenUpdated = ValueNotifier(false);

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    DeepLinking.loginUriLinkSub?.cancel();
    DeepLinking.loginUriLinkSub = null;
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      DeepLinking.handleLoginAuthDeeplinkOnResume();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    DeepLinking.loginUriLinkSub?.cancel();
    DeepLinking.loginUriLinkSub = DeepLinking.appLinks.uriLinkStream.listen((url) async {
      if (DeepLinking.uriLinkSub != null) {
        return;
      }
      if (SharpsellPreference().getLoginNewData() == null) {
        if (!UniversalPlatform.isWeb) {
          if (url.toString().contains(AuthDeepLink.verifyToken.fragment) ||
              url.toString().contains(AuthDeepLink.authenticateMagicLink.fragment)) {
            DeepLinking.clearAuthDeepLinkPathIfNeeded();
            RouterCommands.goToURL(
              context: context,
              url: DeepLinking.cleanseDeepLinkUrl(url.toString()),
              widgetName: "Login",
            );
          } else if (url.toString().contains(AuthDeepLink.appToAppLogin.fragment) ||
              url.toString().contains(AuthDeepLink.verifyAuthPayload.fragment)) {
            final Uri uri = url;
            Sharpsell().deepLinkPath = DeepLinking.cleanseDeepLinkUrl(url.toString());
            RouterCommands.goToAppLogin(
              context: context,
              encryptedClientData: uri.queryParameters["authPayload"] ?? "",
            );
          } else if (url.toString().contains("/processSso")) {
            String path = url.toString();
            Sharpsell().deepLinkPath = null;
            List<String> pathList = url.toString().split("app/#");
            if (pathList.isNotEmpty && pathList.length > 1) {
              path = pathList[1];
            }
            RouterCommands.goToLocation(
                context: globalNavigationKey.currentContext!, location: path);
          } else {
            final userClickedDeeplinkURL = url.toString();
            if (userClickedDeeplinkURL.isNotEmpty) {
              Sharpsell().deepLinkPath = DeepLinking.cleanseDeepLinkUrl(userClickedDeeplinkURL);
              Log.i('Sharpsell - User click deeplink path - $userClickedDeeplinkURL');
            }
          }
        }
      } else if (url.toString().contains(AuthDeepLink.appToAppLogin.fragment) ||
          url.toString().contains(AuthDeepLink.verifyAuthPayload.fragment)) {
        Sharpsell().deepLinkPath = DeepLinking.cleanseDeepLinkUrl(url.toString());
        final Uri uri = Uri.parse(Sharpsell().deepLinkPath!);
        RouterCommands.goToAppLogin(
          context: context,
          encryptedClientData: uri.queryParameters["authPayload"] ?? "",
        );
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (SharpsellPreference().getLoginNewData() == null) {
        if (mounted) {
          final deepLinkPath = Sharpsell().deepLinkPath;
          if (deepLinkPath != null && !UniversalPlatform.isWeb) {
            if (deepLinkPath.contains(AuthDeepLink.verifyToken.fragment) ||
                deepLinkPath.contains(AuthDeepLink.authenticateMagicLink.fragment)) {
              DeepLinking.clearAuthDeepLinkPathIfNeeded();
              RouterCommands.pushToURL(
                context: context,
                url: DeepLinking.cleanseDeepLinkUrl(deepLinkPath),
                widgetName: "Login",
              );
            } else if (deepLinkPath.contains(AuthDeepLink.appToAppLogin.fragment) ||
                deepLinkPath.contains(AuthDeepLink.verifyAuthPayload.fragment)) {
              // For Max life EDM and Axis or any client which is having deeplink app login, the code will land here
              final Uri uri = Uri.parse(DeepLinking.cleanseDeepLinkUrl(deepLinkPath));
              RouterCommands.pushToAppLogin(
                context: context,
                encryptedClientData: uri.queryParameters["authPayload"] ?? "",
              );
            }
          }

          final CompanyInfo? companyInfo = SharpsellPreference().getCompanyInfo();
          if (companyInfo == null) {
            await GetCompanyDetails.run(
              context: context,
              isFromSplash: true,
              onSuccess: (CompanyResponse response) async {
                SharpsellPreference().setCompanyInfo(response.data);
                ThemeHelper.setCompanyBranding(context);
                if (response.data.branding != null) {
                  GetCompanyDetails.verifyAndDownloadFonts(response.data.branding!);
                }
                SharpsellPreference()
                    .setIsScreenshotEnabled(response.data.global.isScreenshotEnabled);

                /// Add analytics properties
                await context.analytics
                    .setUserProperty(name: "company_code", value: response.data.code);
                await context.analytics
                    .setUserProperty(name: "company_name", value: response.data.name);

                ///Update Post URL on the config which is available in preference
                LoginHelper.updatePosterURLOnAppConfig(posterUrl: response.data.global.posterUrl);
                // Update ViewModel with the fetched company info
                if (response.data.appLogin.isNotEmpty) {
                  viewModel.setAppLogins(response.data.appLogin,
                      welcomeMessage: response.data.welcomeMessage);
                }
                isLoginScreenUpdated.value = !isLoginScreenUpdated.value;
              },
              onFailure: (String error) {
                ToastNew.show(context: context, message: error, type: ToastType.error);
              },
            );
          }
        }
      }
    });
    viewModel = context.read<LoginViewModel>();
    _showLoginDisclaimer();
  }

  void _showLoginDisclaimer() {
    if (SharpsellPreference().getIsFirstInstall() &&
        SharpsellPreference().getCompanyInfo()?.templates?.loginDisclaimerText != null &&
        ((SharpsellPreference().getCompanyInfo()?.templates?.loginDisclaimerText ?? "")
            .trim()
            .isNotEmpty)) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => showDialog(
          context: context,
          builder: (_) => LoginDisclaimerDialog(
            text: SharpsellPreference().getCompanyInfo()!.templates!.loginDisclaimerText!,
            onAgree: () {
              SharpsellPreference().setIsFirstInstall(value: false);
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildScreen(context);
  }

  Widget _buildScreen(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isLoginScreenUpdated,
      builder: (context, isLoginScreenUpdated, _) {
        return Scaffold(
          backgroundColor: widget.bgColor,
          body: SafeArea(child: getLoginView(context)),
        );
      },
    );
  }

  Widget getLoginView(BuildContext context) {
    return Stack(
      children: [
        Container(
          constraints: const BoxConstraints.expand(),
          child: Image.asset(
            (context.getBreakPoint == BreakPoint.mobile ||
                    context.getBreakPoint == BreakPoint.tabletPortrait)
                ? "assets/company_specific_images/login_bg.png"
                : "assets/company_specific_images/login_bg_web.png",
            package: 'sharpsell',
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
          child: Align(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 40,
                  ),
                  Container(
                    alignment: Alignment.center,
                    child: Image.asset(
                      "assets/company_specific_images/ic_login.png",
                      package: 'sharpsell',
                      fit: BoxFit.cover,
                      height: 80,
                      errorBuilder: (_, __, ___) {
                        return Container();
                      },
                    ),
                  ),
                  Container(
                    height: 16,
                  ),
                  Container(
                    alignment: Alignment.center,
                    constraints: const BoxConstraints(maxWidth: 480, minWidth: 328),
                    child: MediaQuery.removeViewInsets(
                      removeRight: true,
                      removeLeft: true,
                      removeTop: true,
                      removeBottom: true,
                      context: context,
                      child: _buildCard(context),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(BuildContext context) {
    // Filter out SDK login type and deduplicate by loginType
    // Since setAppLogins already deduplicates, this is a safety check
    final loginTypeMap = <String, AppLogin>{};
    for (final login in viewModel.appLogins) {
      if (login.loginType != SharpsellStringConstants.sdkLoginType) {
        // Map ensures uniqueness - only first occurrence of each loginType is kept
        loginTypeMap.putIfAbsent(login.loginType, () => login);
      }
    }
    final deduplicatedLogins = loginTypeMap.values.toList();

    final preference = SharpsellPreference();

    if (viewModel.selectedLogin != null) {
      return Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              getLoginWidget(context, viewModel.selectedLogin!),
              // Filter out the selected login type and build widgets
              ...deduplicatedLogins
                  .where((login) => login.loginType != viewModel.selectedLogin!.loginType)
                  .map((login) => Padding(
                        padding: EdgeInsets.only(top: SmartsellSpacingConstants.spacing4),
                        child: SharpsellButton(
                          label: (login.loginType == SharpsellStringConstants.ssoLoginType
                              ? (widget.ssoButtonTitle?.isNotEmpty ?? false)
                                  ? widget.ssoButtonTitle
                                  : login.title ?? ''
                              : login.title ?? '') ?? '',
                          hierarchy: ButtonHierarchy.text,
                          onPressed: () async {
                            if (preference.getIsDummyHome) {
                              return;
                            }

                            if (login.loginType == SharpsellStringConstants.ssoLoginType) {
                              if (!await SharpsellApiService().isInternetConnected()) {
                                SharpsellApiService().showNoInternetPopUp(context: context);
                                return;
                              }

                              final Config? config = SharpsellPreference().getConfig();
                              if (config != null && config.baseUrl != "") {
                                if (UniversalPlatform.isWeb || (login.openExternal ?? false)) {
                                  if (!mounted) return;
                                  viewModel.initiateSsoLogin(context);
                                } else {
                                  RouterCommands.goToSSOLogin(context);
                                }
                              } else {
                                Log.e("Sharpsell - Config or base URL is empty");
                                Toast.show(
                                  context: context,
                                  text: 'Something went wrong!!',
                                );
                              }
                            } else {
                              RouterCommands.goToLogin(context,
                                  loginType: login.loginType, replace: true);
                            }
                          },
                        ),
                      ))
                  .toList(),
            ],
          ),
        ),
      );
    } else {
      return Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.only(top: SmartsellSpacingConstants.spacing8),
                width: 480,
                child: Text(
                  viewModel.welcomeMessage ?? '',
                  textAlign: TextAlign.center,
                  style: context.theme.textTheme.heading3Dark.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants.spacing24),
              Text(
                'Choose your preferred login type',
                textAlign: TextAlign.center,
                style: context.theme.textTheme.paragraph3Dark
                    .copyWith(fontWeight: FontWeight.w400, color: context.theme.grey),
              ),
              SizedBox(height: SmartsellSpacingConstants.spacing8),
              // Build widgets from deduplicated list
              ...deduplicatedLogins.map((login) => getLoginOptionWidget(login)).toList(),
            ],
          ),
        ),
      );
    }
  }

  Widget getLoginWidget(BuildContext context, AppLogin appLogin) {
    final preference = SharpsellPreference();
    if (appLogin.loginIdentifier == SharpsellStringConstants.emailLoginIdentifier ||
        appLogin.loginIdentifier == SharpsellStringConstants.externalUniqueIdLoginIdentifier) {
      return const EmailLogin();
    } else if (appLogin.loginIdentifier == SharpsellStringConstants.phoneLoginIdentifier) {
      return const MobileLogin();
    } else if (appLogin.loginType == SharpsellStringConstants.ssoLoginType) {
      return SSOLoginWidget(context, preference, appLogin);
    } else if (appLogin.loginType == SharpsellStringConstants.usernameLoginType) {
      return const UserPassLogin();
    } else {
      return Container();
    }
  }

  Widget SSOLoginWidget(BuildContext context, SharpsellPreference preference, AppLogin appLogin) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 480, minWidth: 328),
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            'Login',
            style: context.theme.textTheme.heading2Dark,
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          Text(
            'Connect securely',
            style: context.theme.textTheme.paragraph1Light.copyWith(color: context.theme.darkGrey),
          ),
          Container(
            height: SmartsellSpacingConstants.spacing24,
          ),
          Container(
            height: SmartsellSpacingConstants.spacing24,
          ),
          SharpsellButton(
            label: widget.ssoButtonTitle ?? 'Login with SSO',
            hierarchy: ButtonHierarchy.filled,
            onPressed: () async {
              //Navigate to next screen if route is not form dummy login preview
              if (preference.getIsDummyHome) {
                return;
              }
              if (!await SharpsellApiService().isInternetConnected()) {
                SharpsellApiService().showNoInternetPopUp(context: context);
                return;
              }

              if (UniversalPlatform.isWeb || (appLogin.openExternal ?? false)) {
                if (!mounted) return;
                viewModel.initiateSsoLogin(context);
              } else {
                if (!mounted) return;
                final Config? config = SharpsellPreference().getConfig();
                if (config != null && config.baseUrl != "") {
                  RouterCommands.goToSSOLogin(context);
                } else {
                  Log.e("Sharpsell - Config or base URL is empty");
                  Toast.show(
                    context: context,
                    text: 'Something went wrong!!',
                  );
                }
              }
            },
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing16),
        ],
      ),
    );
  }

  Widget getLoginOptionWidget(AppLogin appLogin) {
    return Padding(
      key: ValueKey('login_option_${appLogin.loginType}'),
      padding: EdgeInsets.only(bottom: SmartsellSpacingConstants.spacing12),
      child: InkWell(
        hoverColor: Colors.transparent,
        onTap: () {
          RouterCommands.goToLogin(context, loginType: appLogin.loginType, replace: true);
          // viewModel.setSelectedLogin(appLogin);
          // isLoginScreenUpdated.value = !isLoginScreenUpdated.value;
        },
        child: Container(
          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
          decoration: BoxDecoration(
            color: context.theme.lightGrey,
            borderRadius: BorderRadius.circular(
              SmartsellSpacingConstants.spacing8,
            ), // Rounded corners
          ),
          child: Row(
            children: [
              ConfigurableImage(
                imageName: appLogin.iconUrl ?? '',
                width: 24,
                height: 24,
                placeHolder: Icon(Icons.ac_unit_outlined, size: 24),
              ),
              SizedBox(width: SmartsellSpacingConstants.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLogin.title ?? '',
                      style: context.theme.textTheme.heading3Dark
                          .copyWith(fontWeight: FontWeight.w700, color: context.theme.brandPrimaryLight),
                    ),
                    SizedBox(height: SmartsellSpacingConstants.spacing4),
                    Text(
                      appLogin.subtitle ?? '',
                      style: context.theme.textTheme.paragraph3Dark
                          .copyWith(fontWeight: FontWeight.w400, color: context.theme.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
