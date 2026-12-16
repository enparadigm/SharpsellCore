import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/sharpsell_drop_down.dart';
import 'package:sharpsell/services/contact_service.dart';
import 'package:sharpsell/smartsell/app/common_helpers/text_field_validators.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/choice_header.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/input_widgets/upload_logo.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/standard_components/utility.dart';

class ChoosePresentation extends StatefulWidget {
  final List<Presentation> presentationList;
  final WhatsappMessageShareState whatsappMessageShareState;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;
  const ChoosePresentation({
    Key? key,
    required this.presentationList,
    required this.whatsappMessageShareState,
  }) : super(key: key);

  @override
  State<ChoosePresentation> createState() => _ChoosePresentationState();
}

class _ChoosePresentationState extends State<ChoosePresentation> {
  final TextEditingController _inputOneController = TextEditingController();
  final TextEditingController _inputTwoController = TextEditingController();
  int? _boundPresentationId;
  InputViewModel? _viewModel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final InputViewModel viewModel = context.read<InputViewModel>();
    if (_viewModel == viewModel) {
      return;
    }

    _viewModel?.selectedPresentation.removeListener(_onSelectedPresentationChanged);
    _viewModel = viewModel;
    _viewModel!.selectedPresentation.addListener(_onSelectedPresentationChanged);
    // Sync after the first frame so we don't mutate controllers while mounting.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _syncInputControllers(viewModel, viewModel.selectedPresentation.value);
    });
  }

  @override
  void dispose() {
    _viewModel?.selectedPresentation.removeListener(_onSelectedPresentationChanged);
    _inputOneController.dispose();
    _inputTwoController.dispose();
    super.dispose();
  }

  void _onSelectedPresentationChanged() {
    final InputViewModel? viewModel = _viewModel;
    if (viewModel == null || !mounted) {
      return;
    }

    // Defer controller updates until after the current build/frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _syncInputControllers(viewModel, viewModel.selectedPresentation.value);
    });
  }

  void _syncInputControllers(
    InputViewModel viewModel,
    Presentation? presentation,
  ) {
    final int presentationId = presentation?.id ?? -1;
    if (_boundPresentationId != presentationId) {
      _boundPresentationId = presentationId;
      _inputOneController.text = viewModel.inputOne;
      _inputTwoController.text = viewModel.inputTwo;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((InputViewModel model) => model);

    return ValueListenableBuilder<Presentation?>(
      valueListenable: viewModel.selectedPresentation,
      builder: (_, selectedPresentation, __) {
        return Card(
          key: ValueKey<int>(
            selectedPresentation != null ? selectedPresentation.id : 0,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants().l1),
            child: Column(
              children: [
                ChoiceHeader(
                    number: 1, heading: context.watch<SmartsellAppTexts>().presentationStep1Name),
                SizedBox(height: SmartsellSpacingConstants().m),
                SharpsellDropdown(
                  dropDownList: List.generate(widget.presentationList.length, (index) =>
                    DropDownValueModel(name: widget.presentationList[index].name, value: widget.presentationList[index].id.toString()),
                  ),
                  initialValue: selectedPresentation?.id.toString(),
                  isSearchEnabled: true,
                  onChanged: (value) {
                    if (value is DropDownValueModel) {
                      final idValue = value.value;
                      if (idValue != null && int.tryParse(idValue.toString()) != null) {
                        // when new presentation is selected, isLoadingFirstTime becomes false
                        viewModel.isLoadingFirstTime = false;
                        viewModel.analyticsEventProperty.clear();
                        final newPresentation = widget.presentationList.where((presentation) => presentation.id == int.parse(idValue.toString())).first;
                        viewModel.updateSelectedPresentation(newPresentation);
                      }
                    }
                  },
                ),
                ..._getInputElement(viewModel, selectedPresentation),
                SizedBox(height: SmartsellSpacingConstants().l2),
                _whatsappMessageShareWidget(
                  state: widget.whatsappMessageShareState,
                  viewModel: viewModel,
                  context: context,
                  selectedPresentation: selectedPresentation,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _getInputElement(
    InputViewModel viewModel,
    Presentation? presentation,
  ) {
    final List<Widget> res = [];
    if (presentation != null) {
      final InputElementInfo textEle1 = presentation.textElement1;
      final InputElementInfo textEle2 = presentation.textElement2;
      final InputElementInfo imageEle = presentation.imageElement;

      if (textEle1.shouldShow) {
        res.addAll([
          SizedBox(height: SmartsellSpacingConstants.spacing16),
          _presentationInputField(
            fieldKey: 'presentation-input-one',
            element: textEle1,
            controller: _inputOneController,
            onContactPicked: (phone, name) {
              _applyPickedContact(
                viewModel: viewModel,
                mobileElement: textEle1,
                otherElement: textEle2,
                phone: phone,
                contactName: name,
                isMobileElementOne: true,
              );
            },
            onChanged: (text) {
              viewModel.inputOne = text;
              viewModel.validateAllMandatoryFields();
              if (viewModel.isWhatsappShareEnabled) {
                viewModel.toggleWhatsappApplyButtonState();
              } else {
                viewModel.showApplyBtnIfTextFieldIsMobileNumber(textEle1, text);
              }

              if (viewModel.prospectCollectionConfigForPresentation) {
                if (textEle1.isMobileNumber) {
                  viewModel.analyticsEventProperty[Analytics.propertyProspectNumber] = text;
                } else if (textEle2.isMobileNumber) {
                  viewModel.analyticsEventProperty[Analytics.propertyProspectName] = text.trim();
                }
              }
            },
          ),
        ]);
      }

      if (textEle2.shouldShow) {
        res.addAll([
          SizedBox(height: SmartsellSpacingConstants.spacing16),
          _presentationInputField(
            fieldKey: 'presentation-input-two',
            element: textEle2,
            controller: _inputTwoController,
            onContactPicked: (phone, name) {
              _applyPickedContact(
                viewModel: viewModel,
                mobileElement: textEle2,
                otherElement: textEle1,
                phone: phone,
                contactName: name,
                isMobileElementOne: false,
              );
            },
            onChanged: (text) {
              viewModel.inputTwo = text;
              viewModel.validateAllMandatoryFields();
              if (viewModel.isWhatsappShareEnabled) {
                viewModel.toggleWhatsappApplyButtonState();
              } else {
                viewModel.showApplyBtnIfTextFieldIsMobileNumber(textEle2, text);
              }

              if (viewModel.prospectCollectionConfigForPresentation) {
                if (textEle2.isMobileNumber) {
                  viewModel.analyticsEventProperty[Analytics.propertyProspectNumber] = text;
                } else if (textEle1.isMobileNumber) {
                  viewModel.analyticsEventProperty[Analytics.propertyProspectName] = text.trim();
                }
              }
            },
          ),
        ]);
      }

      if (imageEle.shouldShow) {
        res.addAll([
          SizedBox(height: SmartsellSpacingConstants.spacing16),
          UploadLogo(
            element: imageEle,
            onFileSelected: (file) {
              viewModel.inputLogo = file;
              viewModel.validateAllMandatoryFields();
            },
            onFileRemoved: () {
              viewModel.inputLogo = null;
              viewModel.validateAllMandatoryFields();
            },
          ),
        ]);
      }
    }
    return res;
  }

  SharpsellTextField _presentationInputField({
    required String fieldKey,
    required InputElementInfo element,
    required TextEditingController controller,
    required void Function(String phone, String name) onContactPicked,
    required void Function(String text) onChanged,
  }) {
    final bool isMobile = element.isMobileNumber;
    final TextFieldValidators validator = TextFieldValidators();
    if (element.isMandatory) {
      validator.required();
    }
    validator.maxLength(isMobile ? 10 : 900);

    return SharpsellTextField(
      key: ValueKey(fieldKey),
      controller: controller,
      headerInfo: HeaderInfo(
        headingText: element.label,
        showAsterisk: element.isMandatory,
      ),
      hintText: element.hint,
      inputType: isMobile ? InputFieldType.numbers : InputFieldType.text,
      trailingButton: isMobile ? Icons.contacts_outlined : null,
      onTrailingButtonTap: isMobile
          ? () => _openContactPicker(onContactPicked: onContactPicked)
          : null,
      validator: validator,
      onTextChanged: (text, _) => onChanged(text),
    );
  }

  Future<void> _openContactPicker({
    required void Function(String phone, String name) onContactPicked,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await UserPermissionDialog.requestContactPermission(
      context: context,
      onPermissionAllowed: () async {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          try {
            final contact =
                await ContactService.openDeviceContactPicker(context);
            if (contact != null &&
                contact.phones.isNotEmpty &&
                contact.phones.first.number.isNotEmpty) {
              final String? phone = ContactService.normalizeIndianMobileNumber(
                contact.phones.first.number,
              );
              if (phone != null) {
                onContactPicked(phone, contact.displayName ?? '');
              } else if (mounted) {
                Toast.show(
                  context: context,
                  text:
                      'Please select a valid contact number from phone book',
                );
              }
            } else if (contact != null && mounted) {
              Toast.show(
                context: context,
                text:
                    'Please select a valid contact number from phone book',
              );
            }
          } catch (e) {
            Log.e('Sharpsell - Error picking contact for presentation: $e');
          }
        });
      },
    );
  }

  void _applyPickedContact({
    required InputViewModel viewModel,
    required InputElementInfo mobileElement,
    required InputElementInfo otherElement,
    required String phone,
    required String contactName,
    required bool isMobileElementOne,
  }) {
    if (isMobileElementOne) {
      _inputOneController.text = phone;
      viewModel.inputOne = phone;
      if (otherElement.shouldShow && !otherElement.isMobileNumber) {
        _inputTwoController.text = contactName;
        viewModel.inputTwo = contactName;
      }
    } else {
      _inputTwoController.text = phone;
      viewModel.inputTwo = phone;
      if (otherElement.shouldShow && !otherElement.isMobileNumber) {
        _inputOneController.text = contactName;
        viewModel.inputOne = contactName;
      }
    }
    viewModel.validateAllMandatoryFields();
    if (viewModel.isWhatsappShareEnabled) {
      viewModel.toggleWhatsappApplyButtonState();
    } else {
      viewModel.showApplyBtnIfTextFieldIsMobileNumber(mobileElement, phone);
    }
    if (viewModel.prospectCollectionConfigForPresentation) {
      viewModel.analyticsEventProperty[Analytics.propertyProspectNumber] = phone;
      if (otherElement.shouldShow && !otherElement.isMobileNumber) {
        viewModel.analyticsEventProperty[Analytics.propertyProspectName] =
            contactName.trim();
      }
    }
  }

  String _addProspectName(String message,String prospectName) =>
      message.contains("#prospectname#")
          ? message.replaceAll("#prospectname#", prospectName)
          : message;

  Widget _whatsappMessageShareWidget({
    required WhatsappMessageShareState state,
    required InputViewModel viewModel,
    required BuildContext context,
    required Presentation? selectedPresentation,
  }) {
    switch (state) {
      case WhatsappMessageShareState.showApplyButtonEnabled:
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: SharpsellButton(
                label: 'Apply',
                hierarchy: ButtonHierarchy.deprecatedFilled,
                onPressed: () async {
                  if (widget._isCommwizShareEnabled) {
                    viewModel.didPressSkipWhatsapp = true;
                    viewModel.updateWhatsappMessageShareUI(
                      WhatsappMessageShareState.hideWhatsappFlow,
                    );
                  } else {
                    FocusManager.instance.primaryFocus!.unfocus();
                    if (!viewModel.isEnteredMobileNumberAreValid()) {
                      Toast.show(
                        context: context,
                        text: "Enter a valid mobile number",
                      );
                      return;
                    }
                    await UserPermissionDialog.requestContactPermission(
                      context: context,
                      onPermissionAllowed: () {
                        viewModel.checkMobileNumberIsAvailableInContacts();
                      },
                    );
                  }
                },
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants().l2),
          ],
        );
      case WhatsappMessageShareState.showApplyButtonDisabled:
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: SharpsellButton(
                label: 'Apply',
                hierarchy: ButtonHierarchy.deprecatedFilled,
                state: ButtonState.disabled,
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants().l2),
          ],
        );
      case WhatsappMessageShareState.showContactNotAvailable:
        return Column(
          children: [
            SizedBox(height: SmartsellSpacingConstants().l1),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Container(
                color: context.theme.brandTertiaryLight.withOpacity(0.2),
                child: Padding(
                  padding: EdgeInsets.all(SmartsellSpacingConstants().s),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset("assets/images/ic_caution.svg",
                          package: 'sharpsell', height: 16, width: 16),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: SmartsellSpacingConstants().s,
                          ),
                          child: Column(
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: context.theme.textTheme.paragraph3Dark,
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: "${viewModel.inputMobileNumber} is ",
                                    ),
                                    const TextSpan(
                                      text: 'not ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const TextSpan(
                                      text: "in your phone contacts. ",
                                    ),
                                    const TextSpan(
                                      text: 'Send a WhatsApp message ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const TextSpan(
                                      text: "first to share the presentation PDF via WhatsApp.",
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: SmartsellSpacingConstants().s),
                              RichText(
                                text: TextSpan(
                                  style: context.theme.textTheme.paragraph3Dark,
                                  children: const <TextSpan>[
                                    TextSpan(
                                      text: "Select ",
                                    ),
                                    TextSpan(
                                      text: 'WhatsApp ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          "if you have both WhatsApp and WhatsApp Business installed. ",
                                    ),
                                    TextSpan(
                                      text: '"WhatsApp Business" is not supported yet.',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants().l1),
            SharpsellButton(
              label: 'Send message',
              hierarchy: ButtonHierarchy.filled,
              leftIcon: Image.asset(
                "assets/images/ic_whatsapp.png",
                package: 'sharpsell',
                height: 20,
                width: 20,
              ),
              onPressed: () async {
                String shareText = await viewModel.getConsentMessageIfRequired(context: context);
                if (shareText.trim().isEmpty) {
                  // If consent share text is empty then, send the unsaved contact text
                  if (context.appModel.userSignature.value != null) {
                    final unSavedContactText = SharpsellPreference()
                        .getSmartsellConfigsData()
                        ?.shareViaUnsavedContactsText;
                    shareText = (context.appModel.userSignature.value!
                        .replaceSignaturePlaceHolders(unSavedContactText ?? ''));
                  }
                }
                shareText = _addProspectName(shareText, viewModel.inputOne);
                if (!context.mounted) return;
                if (context.isPWA) {
                  await ActionIntent.openUrl(
                    context: context,
                    url:
                        "whatsapp://send?phone=${viewModel.getInputMobileNumberWithCountryCode()}&text=$shareText",
                  );
                } else {
                  await NativeChannel.shareToWhatsappContact(
                    context: context,
                    shareText: shareText,
                    phone: viewModel.getInputMobileNumberWithCountryCode(),
                  );
                }
                viewModel.updateWhatsappMessageShareUI(
                  WhatsappMessageShareState.showWhatsappMessageSent,
                );
              },
            ),
            SizedBox(height: SmartsellSpacingConstants().l2),
            SharpsellButton(
              label: 'Skip to share via others',
              hierarchy: ButtonHierarchy.text,
              onPressed: () {
                sendSkipWAShareAnalyticsEvent(context, selectedPresentation?.name ?? "",
                    viewModel.selectedCategoryId.value.name);
                viewModel.didPressSkipWhatsapp = true;
                viewModel.updateWhatsappMessageShareUI(
                  WhatsappMessageShareState.hideWhatsappFlow,
                );
              },
            ),
          ],
        );
      case WhatsappMessageShareState.showWhatsappMessageSent:
        return Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Container(
                color: context.theme.goGreen.withOpacity(0.2),
                child: Padding(
                  padding: EdgeInsets.all(SmartsellSpacingConstants().s),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/images/ic_verified.png",
                        package: 'sharpsell',
                        height: 16,
                        width: 16,
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: SmartsellSpacingConstants().s,
                          ),
                          child: RichText(
                            text: TextSpan(
                              style: context.theme.textTheme.paragraph3Dark,
                              children: <TextSpan>[
                                TextSpan(
                                  text:
                                      'If the WhatsApp message is sent successfully to ${viewModel.inputMobileNumber}, you can now share presentation via WhatsApp to ${viewModel.inputMobileNumber} through “Frequently contacted” section of WhatsApp',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants().l1),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SharpsellButton(
                  label: 'Proceed',
                  hierarchy: ButtonHierarchy.deprecatedFilled,
                  onPressed: () {
                    viewModel.updateWhatsappMessageShareUI(
                      WhatsappMessageShareState.hideWhatsappFlow,
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: SmartsellSpacingConstants().l2),
          ],
        );
      case WhatsappMessageShareState.hideWhatsappFlow:
        return const SizedBox();
    }
  }

  void sendSkipWAShareAnalyticsEvent(BuildContext context, String name, String category) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPresentationName] = name;
    eventProperty[Analytics.propertyPresentationCategory] = category;
    eventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.customer_presentation.name);
    eventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.customer_presentation.name);
    context.analytics.sendEvent(Analytics.eventSkipCustomerPresentationWhatsapp, eventProperty);
  }
}
