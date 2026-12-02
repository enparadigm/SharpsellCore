import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/mixins/consent_message_mixin.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/services/contact_service.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/analytics/mf_sales_bundle_analytics.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class ShareAndDataCollectionWidget {
  static Future show({
    required BuildContext context,
    required bool isWhatsappShare,
    required bool isProspectDataEnabled,
    required String filePathORBase64File,
    required String shareText,
    required String featureName,
    required String? fileName,
    String? featureHeading,
    String? url,
    bool isContainsFile = true,
    bool skipFirstStepOfWhatsappShare = false,
    bool onlyStep1Required = false,
    bool isBase64File = false,
    HashMap<String, dynamic>? analyticsEventData,
    String secondaryShareText = "",
    String? prospectName,
    String? eventName,
    String? prospectNumber,
    bool isClipboardContent = false,
    bool isExternalPluginProspectDataCollectionOn = false,
    bool isInsightProspectDataCollectionOn = false,
  }) async {
    String? effectiveProspectName = prospectName;
    String? effectiveProspectNumber = prospectNumber;

    try {
      final LeadContextNotifier leadContext = context.read<LeadContextNotifier>();
      if (leadContext.contextPayload != null) {
        final payload = leadContext.contextPayload!;
        String sanitizePhoneNumber(String? phone) {
          if (phone == null) return '';
          String sanitized = phone.trim();
          // Remove leading "+", spaces, and dashes for robustness
          sanitized = sanitized.replaceAll(RegExp(r'[^\d+]'), '');
          // Remove '+91' prefix if the length is greater than 10 digits
          if ((sanitized.startsWith('+91') && sanitized.length > 10)) {
            sanitized = sanitized.substring(3);
          }
          return sanitized;
        }

        effectiveProspectNumber = payload.phone.isNotEmpty
            ? sanitizePhoneNumber(payload.phone)
            : sanitizePhoneNumber(prospectNumber);
        effectiveProspectName = payload.displayName.isNotEmpty ? payload.displayName : prospectName;
      }
    } catch (_) {
      Log.e("Sharpsell - Share Dialog - Error getting effective prospect name/number");
      // LeadContextNotifier not available; use passed prospectName/prospectNumber.
    }
    final String salesBundleHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).heading;
    final String mfSalesBundleHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.mf_sales_bundle).heading;
    final String dvcHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.digital_visiting_card).heading;
    final String presentationHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.customer_presentation).heading;
    final String mcHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.marketing_collateral).heading;
    final String potdHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.poster_of_the_day).heading;
    final String insightHeadingName =
        context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.insight_viewer).heading;
    await showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      builder: (context) {
        return PointerInterceptor(
          child: PrimaryPopup(
            child: AlertDialog(
              contentPadding: EdgeInsets.zero,
              insetPadding: EdgeInsets.zero,
              content: _SharpsellShareDialog(
                isWhatsappShare: isWhatsappShare,
                isProspectDataEnabled: isProspectDataEnabled,
                filePathORBase64File: filePathORBase64File,
                isBase64File: isBase64File,
                fileName: fileName,
                shareText: shareText,
                featureName: featureName,
                featureHeading: featureHeading,
                url: url,
                isContainsFile: isContainsFile,
                skipFirstStepOfWhatsappShare: skipFirstStepOfWhatsappShare,
                onlyStep1Required: onlyStep1Required,
                analyticsEventData: analyticsEventData ?? HashMap(),
                salesBundleHeadingName: salesBundleHeadingName,
                mfSalesBundleHeadingName: mfSalesBundleHeadingName,
                dvcHeadingName: dvcHeadingName,
                presentationHeadingName: presentationHeadingName,
                mcHeadingName: mcHeadingName,
                insightHeadingName: insightHeadingName,
                potdHeadingName: potdHeadingName,
                secondaryShareText: secondaryShareText,
                eventName: eventName,
                prospectName: effectiveProspectName,
                prospectNumber: effectiveProspectNumber,
                isClipboardContent: isClipboardContent,
                isExternalPluginProspectDataCollectionOn: isExternalPluginProspectDataCollectionOn,
                isInsightProspectDataCollectionOn: isInsightProspectDataCollectionOn,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SharpsellShareDialog extends StatefulWidget {
  final bool isWhatsappShare;
  final bool isProspectDataEnabled;
  final String filePathORBase64File;
  final String shareText;
  final String featureName;
  String? featureHeading;
  String? url;
  final bool isContainsFile;
  final bool isClipboardContent;
  final bool skipFirstStepOfWhatsappShare;
  final bool onlyStep1Required;
  final bool isBase64File;
  final String? fileName;
  final String? eventName;
  final String? prospectName;
  final String? prospectNumber;
  final HashMap<String, dynamic> analyticsEventData;
  final String salesBundleHeadingName;
  final String mfSalesBundleHeadingName;
  final String dvcHeadingName;
  final String presentationHeadingName;
  final String insightHeadingName;
  final String mcHeadingName;
  final String potdHeadingName;
  final String secondaryShareText;
  final bool isExternalPluginProspectDataCollectionOn;
  final bool isInsightProspectDataCollectionOn;

  _SharpsellShareDialog({
    required this.isWhatsappShare,
    required this.isProspectDataEnabled,
    required this.filePathORBase64File,
    required this.shareText,
    required this.featureName,
    required this.isContainsFile,
    required this.skipFirstStepOfWhatsappShare,
    required this.onlyStep1Required,
    required this.analyticsEventData,
    required this.salesBundleHeadingName,
    required this.mfSalesBundleHeadingName,
    required this.dvcHeadingName,
    required this.presentationHeadingName,
    required this.mcHeadingName,
    required this.insightHeadingName,
    required this.potdHeadingName,
    required this.secondaryShareText,
    Key? key,
    this.featureHeading,
    this.url,
    this.isBase64File = false,
    this.fileName,
    this.prospectName,
    this.eventName,
    this.prospectNumber,
    this.isClipboardContent = false,
    this.isExternalPluginProspectDataCollectionOn = false,
    this.isInsightProspectDataCollectionOn = false,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _SharpsellShareDialogState();
  }
}

class _SharpsellShareDialogState extends State<_SharpsellShareDialog> with ConsentMessageMixin {
  final ValueNotifier<bool> isAllMandatoryFieldsEntered = ValueNotifier(false);
  final ValueNotifier<bool> isMobileNumberValid = ValueNotifier(true);
  final ValueNotifier<bool> isWhatsappMessageShared = ValueNotifier(false);
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController.text = widget.prospectName ?? "";
    final String rawProspectNumber = widget.prospectNumber ?? "";
    final String? normalizedPhone =
        ContactService.normalizeIndianMobileNumber(rawProspectNumber);
    final String digitPrefill = rawProspectNumber.replaceAll(RegExp(r'\D'), '');
    phoneController.text = normalizedPhone ??
        (digitPrefill.length <= 10 ? digitPrefill : '');
    final bool isPhoneValid =
        ContactService.isValidIndianMobileNumber(phoneController.text);
    isMobileNumberValid.value = isPhoneValid ||
        (phoneController.text.isEmpty && rawProspectNumber.trim().isEmpty);
    isAllMandatoryFieldsEntered.value =
        nameController.text.isNotEmpty && isPhoneValid;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.skipFirstStepOfWhatsappShare) {
      isWhatsappMessageShared.value = true;
    }
    return Padding(
      padding: EdgeInsets.only(bottom: SmartsellSpacingConstants().s),
      child: SingleChildScrollView(
        child: ValueListenableBuilder<bool>(
          valueListenable: isAllMandatoryFieldsEntered,
          builder: (_, isEnabled, __) {
            return ValueListenableBuilder<bool>(
              valueListenable: isWhatsappMessageShared,
              builder: (_, isWhatsappMessageShared, __) {
                return Container(
                  width: MediaQuery.of(context).size.width - 46,
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.isWhatsappShare
                                ? "Share on WhatsApp"
                                : SharpsellStringConstants.getShareButtonText(),
                            style: context.theme.textTheme.heading2Dark,
                          ),
                          SizedBox(height: SmartsellSpacingConstants().l2),
                          if (!widget.skipFirstStepOfWhatsappShare)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Tell us whom you are sharing this with",
                                  style: context.theme.textTheme.heading5Dark,
                                ),
                                SizedBox(height: SmartsellSpacingConstants().m),
                                _getTextField(
                                  label: "Phone Number",
                                  value: "",
                                  isReadOnly: isWhatsappMessageShared,
                                  isMobileNumber: true,
                                  textController: phoneController,
                                ),
                                ValueListenableBuilder<bool>(
                                  valueListenable: isMobileNumberValid,
                                  builder: (_, isNumberValid, __) {
                                    return Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: isNumberValid ? 0.0 : 8.0),
                                      child: Text(
                                        isNumberValid ? "" : "Please enter a valid phone number",
                                        style: context.theme.textTheme.paragraph3Dark
                                            .copyWith(color: context.theme.vermilion),
                                      ),
                                    );
                                  },
                                ),
                                _getTextField(
                                  label: "Name",
                                  value: "",
                                  isReadOnly: isWhatsappMessageShared,
                                  isMobileNumber: false,
                                  textController: nameController,
                                ),
                                SizedBox(height: SmartsellSpacingConstants().m),
                              ],
                            ),
                          _getShareOptions(
                            isShareEnabled: isEnabled,
                            isWhatsappInitialMessageShared: isWhatsappMessageShared,
                            skipFirstStepOfWhatsappShare: widget.skipFirstStepOfWhatsappShare,
                            onlyStep1Required: widget.onlyStep1Required,
                            isProspectDataCollectionEnabled: widget.isProspectDataEnabled,
                          )
                        ],
                      ),
                      SizedBox(
                        height: 30,
                        width: 40,
                        child: InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            RouterCommands.pop(context);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: SvgPicture.asset(
                              "assets/images/ic_close.svg",
                              height: 20,
                              width: 20,
                              color: Colors.black,
                              package: 'sharpsell',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  //region Widget Functions
  Widget _getShareOptions({
    required bool isShareEnabled,
    required bool isProspectDataCollectionEnabled,
    required bool isWhatsappInitialMessageShared,
    required bool skipFirstStepOfWhatsappShare,
    required bool onlyStep1Required,
  }) {
    String shareTextBody = '';
    if (widget.isWhatsappShare) {
      return Column(
        children: [
          if (!skipFirstStepOfWhatsappShare)
            Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Divider(
                    color: Colors.grey,
                    height: 1,
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants().m),
                getShareSteps(
                  skipFirstStepOfWhatsappShare: skipFirstStepOfWhatsappShare,
                  isShareEnabled: isShareEnabled && !isWhatsappInitialMessageShared,
                  isWhatsappMessageShared: isWhatsappInitialMessageShared,
                  isStepOne: true,
                  description:
                      'Choose WhatsApp if you have both WhatsApp and WhatsApp Business installed.\n\nSend an introduction message on WhatsApp first and return to app to continue to Step 2',
                  textOpacity: isWhatsappInitialMessageShared ? 0.4 : 1,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: isWhatsappInitialMessageShared
                            ? context.theme.goGreen
                            : context.theme.lightGrey),
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    color: isWhatsappInitialMessageShared
                        ? context.theme.white
                        : context.theme.lightGrey,
                  ),
                  onTapButton: () async {
                    if (onlyStep1Required) {
                      RouterCommands.pop(context);
                    }
                    final UserSignature signature = SharpsellPreference().getSignature();
                    final unSavedContactText = SharpsellPreference().getSmartsellConfigsData()?.shareViaUnsavedContactsText;
                    if (widget.shareText.trim().isEmpty) {
                      final defaultUnsavedContact = "Hi ${nameController.text}, This is ${signature.getEditedName()}";
                      if (context.appModel.userSignature.value != null){
                        shareTextBody = (context
                            .appModel.userSignature.value!
                            .replaceSignaturePlaceHolders(unSavedContactText ?? defaultUnsavedContact));
                      }else {
                        shareTextBody = defaultUnsavedContact;
                      }
                      shareTextBody = _addProspectName(shareTextBody,nameController.text);
                    } else {
                      shareTextBody = _addProspectName(widget.shareText,nameController.text);
                    }
                    if (widget.featureName.isNotEmpty) {
                      if (_isFromSalesBundle(widget.featureName)) {
                        _sendEventWithProspectData(
                          number: phoneController.text,
                          name: nameController.text,
                          eventName: Analytics.eventBundleWhatsappSendMessage,
                          featureName: widget.featureName,
                          eventData: widget.analyticsEventData,
                        );
                      } else if (_isFromMfSalesBundle(widget.featureName)) {
                        _sendEventSbShareSteps(
                          number: phoneController.text,
                          name: nameController.text,
                          step1: true,
                          analyticsEventData: widget.analyticsEventData,
                          context: context,
                        );
                      } else if (_isFromDvc(widget.featureName)) {
                        _sendEventWithProspectData(
                          number: phoneController.text,
                          name: nameController.text,
                          eventName: Analytics.eventDVCSendMessage,
                          eventData: widget.analyticsEventData,
                          featureName: widget.featureName,
                        );
                      } else if (_isFromMarketingCollateral(widget.featureName) ||
                          _isFromPotd(widget.featureName)) {
                        _sendEventWithProspectData(
                          number: phoneController.text,
                          name: nameController.text,
                          eventName: Analytics.eventContentWASendMessage,
                          eventData: widget.analyticsEventData,
                          featureName: widget.featureName,
                        );
                      } else if (_isFromExternalPlugin(widget.featureName)) {
                        if (onlyStep1Required) {
                          _sendEventWithProspectData(
                              number: phoneController.text,
                              name: nameController.text,
                              eventName: (widget.eventName ?? Analytics.eventApplinkWhatsappEvent),
                              featureName: widget.featureName,
                              eventData: widget.analyticsEventData);
                        }
                        _sendEventWithProspectData(
                            number: phoneController.text,
                            name: nameController.text,
                            eventName: (widget.eventName ?? Analytics.eventApplinkWhatsappEvent)
                                .replaceAll("_share", "_step1"),
                            featureName: widget.featureName,
                            eventData: widget.analyticsEventData);
                      } else if (_isFromCustomerPresentation(widget.featureName)) {
                        _sendEventWithProspectData(
                          number: phoneController.text,
                          name: nameController.text,
                          eventName: widget.eventName ?? '',
                          eventData: widget.analyticsEventData,
                          featureName: widget.featureName,
                        );
                      } else if (_isFromInsights(widget.featureName)) {
                        _sendEventWithProspectData(
                          number: phoneController.text,
                          name: nameController.text,
                          eventName: widget.eventName ?? '',
                          eventData: widget.analyticsEventData,
                          featureName: widget.featureName,
                        );
                      } else if (_isFromBIAutomation(widget.featureName)) {
                        _sendEventWithProspectData(
                          number: phoneController.text,
                          name: nameController.text,
                          eventName: Analytics.eventBIWhatsappSendMessageStep1,
                          featureName: widget.featureName,
                          eventData: widget.analyticsEventData,
                        );
                      }
                    }
                    isWhatsappMessageShared.value = true;
                    final String mobileNumber = "91${phoneController.text}";
                    var innerContext = context;
                    if (consentMessage().isNotEmpty) {
                      final String consentMsg = await appendConsentMessageInShareTextIfRequired(
                        isProspectDataCollectionEnabled: isProspectDataCollectionEnabled,
                        prospectNumber: phoneController.text,
                        context: context,
                      );
                      shareTextBody = "$shareTextBody $consentMsg";
                      // updating context with global context here, so if the context is disposed in await then it will use the global context
                      innerContext = globalNavigationKey.currentContext!;
                    }
                    Log.i("Sharpsell - Share Text Body - $shareTextBody");
                    if (!innerContext.mounted) return;
                    if (innerContext.isPWA) {
                      await ActionIntent.openUrl(
                        context: innerContext,
                        url: "whatsapp://send?phone=$mobileNumber&text=$shareTextBody",
                      );
                    } else {
                      await NativeChannel.shareToWhatsappContact(
                        context: innerContext,
                        shareText: shareTextBody,
                        phone: mobileNumber,
                      );
                    }
                  },
                ),
                SizedBox(height: SmartsellSpacingConstants().m),
              ],
            ),
          if (!onlyStep1Required)
            getShareSteps(
              skipFirstStepOfWhatsappShare: skipFirstStepOfWhatsappShare,
              isShareEnabled: isWhatsappInitialMessageShared,
              isWhatsappMessageShared: isWhatsappInitialMessageShared,
              isStepOne: false,
              description: 'Choose the contact from WhatsApp list and send ${widget.featureName}',
              textOpacity: isWhatsappInitialMessageShared ? 1 : 0.4,
              decoration: BoxDecoration(
                border: Border.all(color: context.theme.lightGrey),
                borderRadius: const BorderRadius.all(Radius.circular(4)),
                color:
                    isWhatsappInitialMessageShared ? context.theme.lightGrey : context.theme.white,
              ),
              onTapButton: () async {
                RouterCommands.pop(context);
                if (widget.featureName.isNotEmpty) {
                  if (_isFromDvc(widget.featureName)) {
                    _sendEventWithProspectData(
                      number: phoneController.text,
                      name: nameController.text,
                      eventName: Analytics.eventDVCShareCard,
                      featureName: widget.featureName,
                      eventData: widget.analyticsEventData,
                    );
                  } else if (_isFromSalesBundle(widget.featureName)) {
                    _sendEventWithProspectData(
                      number: phoneController.text,
                      name: nameController.text,
                      eventName: Analytics.eventBundleWhatsappShareUnsavedContact,
                      featureName: widget.featureName,
                      eventData: widget.analyticsEventData,
                    );
                  } else if (_isFromMfSalesBundle(widget.featureName)) {
                    _sendEventSbShareSteps(
                      number: phoneController.text,
                      name: nameController.text,
                      step2: true,
                      analyticsEventData: widget.analyticsEventData,
                      context: context,
                    );
                  } else if (_isFromMarketingCollateral(widget.featureName) ||
                      _isFromPotd(widget.featureName)) {
                    _sendEventWithProspectData(
                      number: phoneController.text,
                      name: nameController.text,
                      eventName: Analytics.eventShareContent,
                      featureName: widget.featureName,
                      eventData: widget.analyticsEventData,
                    );
                  } else if (_isFromExternalPlugin(widget.featureName)) {
                    _sendEventWithProspectData(
                        number: phoneController.text,
                        name: nameController.text,
                        eventName: (widget.eventName ?? Analytics.eventApplinkWhatsappEvent),
                        featureName: widget.featureName,
                        eventData: widget.analyticsEventData);

                    _sendEventWithProspectData(
                        number: phoneController.text,
                        name: nameController.text,
                        eventName: (widget.eventName ?? Analytics.eventApplinkWhatsappEvent)
                            .replaceAll("_share", "_step2"),
                        featureName: widget.featureName,
                        eventData: widget.analyticsEventData);
                  } else if (_isFromInsights(widget.featureName)) {
                    _sendEventWithProspectData(
                      number: phoneController.text,
                      name: nameController.text,
                      eventName: widget.eventName ?? '',
                      eventData: widget.analyticsEventData,
                      featureName: widget.featureName,
                    );
                  } else if (_isFromBIAutomation(widget.featureName)) {
                    _sendEventWithProspectData(
                      number: phoneController.text,
                      name: nameController.text,
                      eventName: Analytics.eventBIWhatsappSendMessageStep2,
                      featureName: widget.featureName,
                      eventData: widget.analyticsEventData,
                    );
                  }
                }
                var innerContext = context;
                var consentTextMsg = '';
                if (consentMessage().isNotEmpty) {
                  final String consentMsg = await appendConsentMessageInShareTextIfRequired(
                    isProspectDataCollectionEnabled: isProspectDataCollectionEnabled,
                    prospectNumber: phoneController.text,
                    context: context,
                  );
                  consentTextMsg = consentMsg;
                  // updating context with global context here, so if the context is disposed in await then it will use the global context
                  innerContext = globalNavigationKey.currentContext!;
                }
                if (!innerContext.mounted) return;
                final shareText =
                    "${_addProspectNameToUrlText(nameController.text)} $consentTextMsg";
                try {
                  if (UniversalPlatform.isIOS) {
                    if (!widget.isContainsFile && (widget.url?.isNotEmpty ?? false)) {
                      await NativeChannel.shareToWhatsappContact(
                        context: innerContext,
                        phone: "91${phoneController.text}",
                        shareText: shareText,
                      );
                    } else {
                      // Step 1 already sent the share text. share_plus attaches `text`
                      // to the iOS share sheet, so step 2 must not include it again.
                      // `subject` is only the Mail subject.
                      final String fileShareText =
                          "${widget.secondaryShareText} $consentTextMsg".trim();
                      await ActionIntent.shareFile(
                        filePathOrBase64File: widget.filePathORBase64File,
                        text: fileShareText,
                        subject: _addProspectName(widget.shareText, nameController.text),
                        isBase64File: widget.isBase64File,
                        fileName: widget.fileName,
                      );
                    }
                  } else {
                    if (!widget.isContainsFile && (widget.url?.isNotEmpty ?? false)) {
                      if (innerContext.isPWA) {
                        await ActionIntent.openUrl(
                          context: innerContext,
                          url: "whatsapp://send?phone=91${phoneController.text}&text=$shareText",
                        );
                      } else {
                        await NativeChannel.shareToWhatsappContact(
                          context: innerContext,
                          phone: "91${phoneController.text}",
                          shareText: shareText,
                        );
                      }
                    } else {
                      await ActionIntent.shareFileToWhatsappContact(
                        context: innerContext,
                        filePathOrBase64File: widget.filePathORBase64File,
                        phone: phoneController.text,
                        text: "${widget.secondaryShareText} $consentTextMsg",
                        isBase64File: widget.isBase64File,
                        fileName: widget.fileName ?? '',
                      );
                    }
                  }
                } on PlatformException catch (err) {
                  Toast.show(
                    context: innerContext,
                    text: 'Whatsapp is not installed on this device.',
                  );
                  Log.e("Sharpsell - Error in WhatsApp share : $err");
                }
              },
            ),
        ],
      );
    } else {
      return Align(
        alignment: Alignment.centerRight,
        child: SharpsellButton(
          label: "Share",
          hierarchy: ButtonHierarchy.filled,
          state: isShareEnabled ? ButtonState.default_ : ButtonState.disabled,
          onPressed: () async {
            FocusManager.instance.primaryFocus?.unfocus();
            RouterCommands.pop(context);
            if (widget.featureName.isNotEmpty) {
              if (_isFromDvc(widget.featureName)) {
                _sendEventWithProspectData(
                  number: phoneController.text,
                  name: nameController.text,
                  eventName: Analytics.eventDVCShareCard,
                  featureName: widget.featureName,
                  eventData: widget.analyticsEventData,
                );
              } else if (_isFromSalesBundle(widget.featureName)) {
                _sendEventWithProspectData(
                  number: phoneController.text,
                  name: nameController.text,
                  featureName: widget.featureName,
                  eventName: Analytics.eventBundleShare,
                  eventData: widget.analyticsEventData,
                );
              } else if (_isFromMfSalesBundle(widget.featureName)) {
                _sendEventSbShareSteps(
                  number: phoneController.text,
                  name: nameController.text,
                  shareViaApps: true,
                  analyticsEventData: widget.analyticsEventData,
                  context: context,
                );
              } else if (_isFromMarketingCollateral(widget.featureName) ||
                  _isFromPotd(widget.featureName)) {
                _sendEventWithProspectData(
                  number: phoneController.text,
                  name: nameController.text,
                  featureName: widget.featureName,
                  eventName: Analytics.eventShareContent,
                  eventData: widget.analyticsEventData,
                );
              } else if (_isFromExternalPlugin(widget.featureName)) {
                _sendEventWithProspectData(
                  number: phoneController.text,
                  name: nameController.text,
                  eventName: (widget.eventName ?? Analytics.eventApplinkShareViaEvent),
                  featureName: widget.featureName,
                  eventData: widget.analyticsEventData,
                );
              } else if (_isFromInsights(widget.featureName)) {
                _sendEventWithProspectData(
                  number: phoneController.text,
                  name: nameController.text,
                  eventName: widget.eventName ?? '',
                  eventData: widget.analyticsEventData,
                  featureName: widget.featureName,
                );
              } else if (_isFromBIAutomation(widget.featureName)) {
                _sendEventWithProspectData(
                  number: phoneController.text,
                  name: nameController.text,
                  eventName: Analytics.eventBiPlanShare,
                  featureName: widget.featureName,
                  eventData: widget.analyticsEventData,
                );
              }
            }
            shareTextBody = _addProspectName(widget.shareText,nameController.text);
            var innerContext = context;
            String consentTextMessage = '';
            if (consentMessage().isNotEmpty) {
              final String consentMsg = await appendConsentMessageInShareTextIfRequired(
                isProspectDataCollectionEnabled: isProspectDataCollectionEnabled,
                prospectNumber: phoneController.text,
                context: context,
              );
              shareTextBody = "$shareTextBody $consentMsg";
              consentTextMessage = consentMsg;
              // updating context with global context here, so if the context is disposed in await then it will use the global context
              innerContext = globalNavigationKey.currentContext!;
            }
            if (!innerContext.mounted) return;
            final String fileShareText = widget.secondaryShareText.trim().isEmpty
                ? shareTextBody
                : "$shareTextBody \n\n ${widget.secondaryShareText}";
            if (UniversalPlatform.isIOS) {
              if (!widget.isContainsFile && (widget.url?.isNotEmpty ?? false)) {
                await ActionIntent.shareText(
                  context: innerContext,
                  text: "${_addProspectNameToUrlText(nameController.text)} $consentTextMessage",
                );
              } else {
                await ActionIntent.shareFile(
                  filePathOrBase64File: widget.filePathORBase64File,
                  text: fileShareText,
                  subject: shareTextBody,
                  fileName: widget.fileName,
                );
              }
            } else {
              if (!widget.isContainsFile && (widget.url?.isNotEmpty ?? false)) {
                await ActionIntent.shareText(
                  context: innerContext,
                  text: "${_addProspectNameToUrlText(nameController.text)} $consentTextMessage",
                );
              } else {
                await ActionIntent.shareFile(
                  filePathOrBase64File: widget.filePathORBase64File,
                  text: fileShareText,
                  fileName: widget.fileName,
                );
              }
            }
          },
        ),
      );
    }
  }

  Widget getShareSteps({
    required bool isShareEnabled,
    required bool skipFirstStepOfWhatsappShare,
    required bool isWhatsappMessageShared,
    required bool isStepOne,
    required String description,
    required BoxDecoration decoration,
    required double textOpacity,
    required VoidCallback onTapButton,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: decoration,
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!skipFirstStepOfWhatsappShare)
                Text(
                  isStepOne ? "Step 1" : "Step 2",
                  style: context.theme.textTheme.paragraph2Dark.withOpacity(textOpacity),
                ),
              SizedBox(height: SmartsellSpacingConstants().s),
              Text(
                description,
                style: context.theme.textTheme.paragraph1Dark
                    .copyWith(color: context.theme.darkGrey)
                    .withOpacity(textOpacity),
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
              Align(
                alignment: Alignment.centerRight,
                child: SharpsellButton(
                  label: isStepOne ? "Send Message" : "Share",
                  hierarchy: ButtonHierarchy.filled,
                  size: ButtonSize.small,
                  state: isShareEnabled ? ButtonState.default_ : ButtonState.disabled,
                  onPressed: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    onTapButton();
                  },
                ),
              ),
            ],
          ),
          if (isStepOne && isWhatsappMessageShared)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Image.asset(
                "assets/images/ic_verified.png",
                package: 'sharpsell',
                height: 20,
                width: 20,
              ),
            ),
        ],
      ),
    );
  }

  Widget _getTextField({
    required String label,
    required String value,
    required bool isReadOnly,
    required bool isMobileNumber,
    required TextEditingController textController,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label *",
          style: !isReadOnly
              ? context.theme.textTheme.paragraph1Dark
              : context.theme.textTheme.paragraph1Dark.withOpacity(0.4),
        ),
        SizedBox(height: SmartsellSpacingConstants().xS),
        Stack(
          alignment: Alignment.centerRight,
          children: [
            TextFormField(
              inputFormatters: isMobileNumber
                  ? [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ]
                  : [
                      LengthLimitingTextInputFormatter(30),
                      UpperCaseTextFormatter(),
                    ],
              autocorrect: false,
              enabled: !isReadOnly,
              cursorColor: context.theme.brandSecondaryLight,
              style: !isReadOnly
                  ? context.theme.textTheme.heading4Dark
                  : context.theme.textTheme.heading4Dark.withOpacity(0.40),
              controller: textController,
              keyboardType: isMobileNumber ? TextInputType.phone : TextInputType.name,
              onChanged: (value) {
                final bool isPhoneValid =
                    ContactService.isValidIndianMobileNumber(phoneController.text);
                if (isPhoneValid) {
                  isMobileNumberValid.value = true;
                  if (nameController.text.isNotEmpty) {
                    isAllMandatoryFieldsEntered.value = true;
                  } else {
                    isAllMandatoryFieldsEntered.value = false;
                  }
                } else {
                  if (textController == phoneController) {
                    isMobileNumberValid.value = false;
                  }
                  isAllMandatoryFieldsEntered.value = false;
                }
              },
              decoration: InputDecoration(
                hintText: label,
                hintStyle:
                    context.theme.textTheme.heading4Dark.copyWith(color: context.theme.darkGrey),
                isCollapsed: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants().s,
                  vertical: SmartsellSpacingConstants().s,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: context.theme.darkGrey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: context.theme.darkGrey.withOpacity(0.4)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: context.theme.darkGrey),
                ),
              ),
            ),
            if (isMobileNumber)
              SizedBox(
                height: 30,
                width: 30,
                child: InkWell(
                  onTap: () async {
                    FocusManager.instance.primaryFocus?.unfocus();
                    if (isReadOnly) {
                      return;
                    }
                    await UserPermissionDialog.requestContactPermission(
                      context: context,
                      onPermissionAllowed: () async {
                        WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
                          try {
                            final contact = await ContactService.openDeviceContactPicker(context);
                            if (contact != null &&
                                contact.phones.isNotEmpty &&
                                contact.phones.first.number.isNotEmpty) {
                              _validateSelectedContactNumber(
                                selectedContactNumber: contact.phones.first.number,
                                contactFullName: contact.displayName ?? '',
                              );
                            } else if (contact != null) {
                              // Contact selected but has no phone number — treat as invalid.
                              _validateSelectedContactNumber(
                                selectedContactNumber: '',
                                contactFullName: contact.displayName ?? '',
                              );
                            }
                          } catch (e) {
                            Log.e("Sharpsell - Error in reading iOS contacts - $e");
                          }
                        });
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.only(right: 8),
                    height: 24,
                    width: 24,
                    child: SvgPicture.asset(
                      isReadOnly
                          ? "assets/images/ic_contact_picker_disabled.svg"
                          : "assets/images/ic_contact_picker.svg",
                      color: context.theme.brandSecondaryLight,
                      height: 24,
                      width: 24,
                      package: 'sharpsell',
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  //endregion Widget Functions

  //region Common Functions

  void _validateSelectedContactNumber(
      {required String selectedContactNumber, required String contactFullName}) {
    final String? contactNumber =
        ContactService.normalizeIndianMobileNumber(selectedContactNumber);
    if (contactNumber != null) {
      isMobileNumberValid.value = true;
      isAllMandatoryFieldsEntered.value = true;
      phoneController.text = contactNumber;
      nameController.text = contactFullName;
      if (widget.featureName.isNotEmpty) {
        if (_isFromDvc(widget.featureName)) {
          _sendEventWithProspectData(
            number: contactNumber,
            name: contactFullName,
            eventName: Analytics.eventDVCAutoFillContact,
            featureName: widget.featureName,
          );
        } else if (_isFromSalesBundle(widget.featureName)) {
          _sendEventWithProspectData(
            number: contactNumber,
            name: contactFullName,
            eventName: Analytics.eventBundleAutofillFromContact,
            featureName: widget.featureName,
            eventData: widget.analyticsEventData,
          );
        } else if (_isFromMfSalesBundle(widget.featureName)) {
          _sendEventSbShareSteps(
            number: contactNumber,
            name: contactFullName,
            shareContactSelection: true,
            analyticsEventData: widget.analyticsEventData,
            context: context,
          );
        }
      }
    } else {
      phoneController.clear();
      nameController.clear();
      isMobileNumberValid.value = false;
      isAllMandatoryFieldsEntered.value = false;
      Toast.show(context: context, text: 'Please select a valid contact number from phone book');
    }
  }

  String _addProspectName(String message,String prospectName) => message.contains("#prospectname#")
      ? message.replaceAll("#prospectname#", prospectName)
      : message;

  String _addProspectNameToUrlText(String prospectName) => widget.url!.contains("#prospectname#")
      ? widget.url!.replaceAll("#prospectname#", prospectName)
      : widget.url!;

  bool _isFromSalesBundle(String heading) => heading == widget.salesBundleHeadingName;

  bool _isFromMfSalesBundle(String heading) => heading == widget.mfSalesBundleHeadingName;

  bool _isFromDvc(String heading) => heading == widget.dvcHeadingName;

  bool _isFromBIAutomation(String heading) =>
      heading == context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.bi_automation).heading;

  bool _isFromCustomerPresentation(String heading) => heading == widget.presentationHeadingName;

  bool _isFromInsights(String heading) => heading == widget.insightHeadingName;

  bool _isFromMarketingCollateral(String heading) => heading == widget.mcHeadingName;

  bool _isFromPotd(String heading) => heading == widget.potdHeadingName;

  bool _isFromExternalPlugin(String heading) => heading == "external_plugin";

  bool _isProspectDataCollectionOn(String featureName) {
    bool isOn = false;
    if ((_isFromDvc(featureName) &&
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataDvc) ||
        (_isFromSalesBundle(featureName) &&
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataSalesBundle) ||
        (_isFromMfSalesBundle(featureName) &&
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataMfSalesBundle) ||
        (_isFromCustomerPresentation(featureName) &&
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataPresentation) ||
        (_isFromMarketingCollateral(featureName) &&
            SharpsellPreference()
                .getProspectCollectionConfig()
                .collectProspectDataMarketingCollateral) ||
        (_isFromPotd(featureName) &&
            SharpsellPreference()
                .getProspectCollectionConfig()
                .collectProspectDataMarketingCollateral) ||
        (_isFromBIAutomation(featureName) &&
            SharpsellPreference().getProspectCollectionConfig().collectProspectDataBiAutomation) ||
        (_isFromExternalPlugin(featureName) && widget.isExternalPluginProspectDataCollectionOn) ||
        (_isFromInsights(featureName) && widget.isInsightProspectDataCollectionOn)) {
      isOn = true;
    }
    return isOn;
  }

  void _sendEventWithProspectData(
      {required String number,
      required String name,
      required String eventName,
      required String featureName,
      HashMap<String, dynamic>? eventData}) {
    final HashMap<String, dynamic> data = eventData ?? HashMap();
    if (_isProspectDataCollectionOn(featureName)) {
      data['prospect_number'] = number;
      data['prospect_name'] = name;
    }
    if (!data.containsKey(Analytics.propertyPluginHeader) ||
        data[Analytics.propertyPluginHeader] == null) {
      data[Analytics.propertyPluginHeader] = Utility().getPluginHeader(widget.featureHeading);
    }
    if (!data.containsKey(Analytics.propertyPluginName) ||
        data[Analytics.propertyPluginName] == null) {
      data[Analytics.propertyPluginName] = Utility().getPluginName(widget.featureHeading);
    }
    Analytics().sendEvent(eventName, data);
  }

  void _sendEventSbShareSteps({
    required HashMap<String, dynamic>? analyticsEventData,
    required String name,
    required String number,
    required BuildContext context,
    bool shareViaApps = false,
    bool shareContactSelection = false,
    bool step1 = false,
    bool step2 = false,
  }) {
    if (step1) {
      MFSalesBundleAnalytics(context.analytics).sendEventSbWhatsappShareStep1(
        category: (analyticsEventData?["category"] as String?) ?? "",
        subCategory: (analyticsEventData?["subCategory"] as String?) ?? "",
        productName: (analyticsEventData?["productName"] as String?) ?? "",
        pageType: (analyticsEventData?["pageType"] as SbPageType?) ?? SbPageType.none,
        pageName: (analyticsEventData?["pageName"] as String?) ?? "",
        shareType: analyticsEventData?["shareType"] as SbShareType,
        shareContentName: (analyticsEventData?["shareContentName"] as String?) ?? "",
        shareContentType: (analyticsEventData?["shareContentType"] as String?) ?? "",
        generatedUrl: (analyticsEventData?[Analytics.propertyGeneratedUrl] as String?) ?? "",
        prospectDataFlag:
            (analyticsEventData?[Analytics.propertyProspectDataFlag] as String?) ?? "",
        prospectName: name,
        prospectNumber: number,
      );
    } else if (step2) {
      MFSalesBundleAnalytics(context.analytics).sendEventSbWhatsappShareStep2(
        category: (analyticsEventData?["category"] as String?) ?? "",
        subCategory: (analyticsEventData?["subCategory"] as String?) ?? "",
        productName: (analyticsEventData?["productName"] as String?) ?? "",
        pageType: (analyticsEventData?["pageType"] as SbPageType?) ?? SbPageType.none,
        pageName: (analyticsEventData?["pageName"] as String?) ?? "",
        shareType: analyticsEventData?["shareType"] as SbShareType,
        shareContentName: (analyticsEventData?["shareContentName"] as String?) ?? "",
        shareContentType: (analyticsEventData?["shareContentType"] as String?) ?? "",
        prospectName: name,
        prospectNumber: number,
      );
    } else if (shareViaApps) {
      MFSalesBundleAnalytics(context.analytics).sendSbShare(
        category: (analyticsEventData?["category"] as String?) ?? "",
        subCategory: (analyticsEventData?["subCategory"] as String?) ?? "",
        productName: (analyticsEventData?["productName"] as String?) ?? "",
        pageType: (analyticsEventData?["pageType"] as SbPageType?) ?? SbPageType.none,
        pageName: (analyticsEventData?["pageName"] as String?) ?? "",
        shareType: analyticsEventData?["shareType"] as SbShareType,
        shareContentName: (analyticsEventData?["shareContentName"] as String?) ?? "",
        shareContentType: (analyticsEventData?["shareContentType"] as String?) ?? "",
        generatedUrl: (analyticsEventData?[Analytics.propertyGeneratedUrl] as String?) ?? "",
        prospectDataFlag:
            (analyticsEventData?[Analytics.propertyProspectDataFlag] as String?) ?? "",
        prospectName: name,
        prospectNumber: number,
      );
    } else if (shareContactSelection) {
      MFSalesBundleAnalytics(context.analytics).sendSbContactSelection(
        category: (analyticsEventData?["category"] as String?) ?? "",
        subCategory: (analyticsEventData?["subCategory"] as String?) ?? "",
        productName: (analyticsEventData?["productName"] as String?) ?? "",
        pageType: (analyticsEventData?["pageType"] as SbPageType?) ?? SbPageType.none,
        pageName: (analyticsEventData?["pageName"] as String?) ?? "",
        shareType: analyticsEventData?["shareType"] as SbShareType,
        shareContentName: (analyticsEventData?["shareContentName"] as String?) ?? "",
        shareContentType: (analyticsEventData?["shareContentType"] as String?) ?? "",
        prospectName: name,
        prospectNumber: number,
      );
    }
  }

  //endregion Common Functions
}
