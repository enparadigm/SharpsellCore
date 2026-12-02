import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:sharpsell/components/mixins/consent_message_mixin.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/services/contact_service.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/download_images_dialog/download_images_dialog.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/route_args/customer_presentation_input.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/presentation_category_with_info.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:universal_platform/universal_platform.dart';

enum PresentationPageState { init, empty, showList }

enum WhatsappMessageShareState {
  showApplyButtonEnabled,
  showApplyButtonDisabled,
  showContactNotAvailable,
  showWhatsappMessageSent,
  hideWhatsappFlow,
}

class InputViewModel with ConsentMessageMixin {
  static const String _clientDataRecipientName = "recipient_name";
  static const String _clientDataRecipientNumber = "recipient_number";

  bool clickedContinue = false;
  final SmartsellDatabase db;
  final Analytics analytics;
  CustomerPresentationInput? initialInput;
  final LeadContextPayload? initialLeadContext;
  bool isLoadingFirstTime = true;
  bool didPressSkipWhatsapp = false;
  final UserSignature signature;
  final SharpsellPreference pref = SharpsellPreference();
  final HashMap<String, dynamic> analyticsEventProperty = HashMap();
  int? presentationCategoryId;

  InputViewModel({
    required this.db,
    required this.analytics,
    required this.signature,
    this.initialInput,
    this.initialLeadContext,
    this.presentationCategoryId,
  });

  final ValueNotifier<List<Presentation>> _presentationList = ValueNotifier([]);
  final ValueNotifier<Presentation?> _selectedPresentation =
      ValueNotifier(null);
  final ValueNotifier<List<SectionWithInfo>> _sectionList = ValueNotifier([]);
  final ValueNotifier<List<SectionWithInfo>> _selectedSections =
      ValueNotifier([]);
  final ValueNotifier<bool> _isAllMandatoryFieldsEntered = ValueNotifier(false);
  final List<PageWithInfo> _outputPages = [];
  final List<PageWithInfo> _pagesToDownload = [];
  final ValueNotifier<PresentationPageState> _state =
      ValueNotifier(PresentationPageState.init);
  final ValueNotifier<PresentationCategory> _selectedCategory =
      ValueNotifier(PresentationCategory.dummyAll());
  LinkedHashMap<int, PresentationCategoryWithInfo> _presentationOriginalData =
      LinkedHashMap();
  final ValueNotifier<WhatsappMessageShareState> _whatsappMessageShareState =
      ValueNotifier(WhatsappMessageShareState.hideWhatsappFlow);

  String inputOne = "";
  String inputTwo = "";
  Uint8List? inputLogo;

  Future<void> updateSelectedPresentation(Presentation? newPresentation) async {
    final Presentation? oldPresentation = _selectedPresentation.value;
    if (oldPresentation != null &&
        newPresentation != null &&
        oldPresentation.id == newPresentation.id) {
      // if the same presentation is selected from the dropdown
      // don't reset the any value
      return;
    }
    if (newPresentation != null) {
      inputOne = _resolveInitialFieldValue(
        routerValue: initialInputOne,
        isMobileNumber: newPresentation.textElement1.isMobileNumber,
      );
      inputTwo = _resolveInitialFieldValue(
        routerValue: initialInputTwo,
        isMobileNumber: newPresentation.textElement2.isMobileNumber,
      );
      inputLogo = null;
      didPressSkipWhatsapp = false;
      _selectedPresentation.value = newPresentation;
      _updateSectionCheckboxList(newPresentation);
      validateAllMandatoryFields();
      if (isWhatsappShareEnabled) {
        toggleWhatsappApplyButtonState();
      } else {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.hideWhatsappFlow,
        );
      }

      updateQueryURL(selectedPresentationId: newPresentation.id);
    }
  }

  Future<void> _updateSectionCheckboxList(
    Presentation presentationMaster,
  ) async {
    final List<SectionWithInfo> list =
        await db.productPresentationDao.getAllSectionsForPresentation(
      presentationId: presentationMaster.id,
    );
    if (list.isNotEmpty) {
      _sectionList.value = list;
      _initializeSelectedSections();
    }
  }

  void _initializeSelectedSections() {
    final List<SectionWithInfo> list = [];
    for (final sectionWithInfo in _sectionList.value) {
      if (sectionWithInfo.sectionInfo.isMandatory ||
          sectionWithInfo.sectionInfo.isSelectedByDefault) {
        list.add(sectionWithInfo);
      }
    }
    // Adding the empty list to avoid duplication of adding the previous presentation data
    _selectedSections.value = list;
    //Adding validateAllMandatoryFields here because sometimes we are getting the selected section's value empty
    validateAllMandatoryFields();
  }

  void reOrderSelectedSectionList({
    required int oldIndex,
    required int newIndex,
  }) {
    int localNewIndex = newIndex;
    if (oldIndex < localNewIndex) localNewIndex -= 1;

    final List<SectionWithInfo> list = List.from(_selectedSections.value);
    final SectionWithInfo itemAtNewPosition = list[localNewIndex];
    final SectionWithInfo itemAtOldPosition = list[oldIndex];

    if (itemAtOldPosition.sectionInfo.isPositionFixed ||
        itemAtNewPosition.sectionInfo.isPositionFixed) return;

    final SectionWithInfo obj = list.removeAt(oldIndex);
    list.insert(localNewIndex, obj);
    _selectedSections.value = list;
  }

  void addOrRemoveFromSelectedSectionList({
    required SectionWithInfo changedSection,
    required bool isChecked,
  }) {
    final List<SectionWithInfo> list = List.from(_selectedSections.value);
    if (isChecked) {
      int insertedPosition = -1;
      for (int i = 0; i < list.length; i++) {
        final SectionWithInfo curSection = list[i];
        if (changedSection.sectionInfo.defaultIndex <
            curSection.sectionInfo.defaultIndex) {
          list.insert(i, changedSection);
          insertedPosition = i;
          break;
        }
      }
      if (insertedPosition == -1) list.add(changedSection);
    } else {
      list.remove(changedSection);
    }
    _selectedSections.value = list;
    //Adding validateAllMandatoryFields here because sometimes we are getting the selected section's value empty
    validateAllMandatoryFields();
  }

  Future<void> _preparePagesForSelectedSections() async {
    final List<SectionWithInfo> list = List.from(_selectedSections.value);
    _outputPages.clear();
    for (final SectionWithInfo section in list) {
      final List<PageWithInfo> pagesForSection = await db.productPresentationDao
          .getAllPagesForSection(sectionId: section.section.id);
      _outputPages.addAll(pagesForSection);
    }
  }

  Future<void> _prepareBgImagesForPages() async {
    _pagesToDownload.clear();
    for (final PageWithInfo pageInfo in _outputPages) {
      final String imageUrl = pageInfo.page.bgImage;
      if (imageUrl.isNotEmpty && imageUrl.startsWith("http")) {
        final File? file = await FileStore.cache.fetch(imageUrl);
        if (file == null) {
          _pagesToDownload.add(pageInfo);
        } else {
          pageInfo.bgFile = file;
          pageInfo.bgFileUrl = imageUrl;
        }
      }
    }
  }

  Future<bool> isImageDownloadRequired() async {
    await _preparePagesForSelectedSections();
    await _prepareBgImagesForPages();
    return _pagesToDownload.isNotEmpty;
  }

  bool isEnteredMobileNumberAreValid() {
    final String? mobileNumber = inputMobileNumber;
    if (mobileNumber == null || mobileNumber.isEmpty) {
      return false;
    }
    return ContactService.isValidIndianMobileNumber(mobileNumber);
  }

  void validateAllMandatoryFields() {
    final Presentation? presentation = _selectedPresentation.value;
    if (presentation != null) {
      final InputElementInfo textEle1 = presentation.textElement1;
      final InputElementInfo textEle2 = presentation.textElement2;
      final InputElementInfo imageEle = presentation.imageElement;

      //checking selectedSections in the below conditions because sometimes we are getting the selected section's value as empty
      final bool hasInvalidMobile = inputMobileNumber != null &&
          inputMobileNumber!.isNotEmpty &&
          !isEnteredMobileNumberAreValid();
      if ((textEle1.shouldShow && textEle1.isMandatory && inputOne.isEmpty) ||
          (textEle2.shouldShow && textEle2.isMandatory && inputTwo.isEmpty) ||
          (imageEle.shouldShow && imageEle.isMandatory && inputLogo == null ||
              _selectedSections.value.isEmpty) ||
          hasInvalidMobile ||
          hasWhitespaceOnlyName) {
        _isAllMandatoryFieldsEntered.value = false;
      } else {
        _isAllMandatoryFieldsEntered.value = true;
      }

      // isLoadingFirstTime = false;
    }
  }

  void toggleWhatsappApplyButtonState() {
    final Presentation? presentation = _selectedPresentation.value;
    if (presentation != null) {
      final InputElementInfo textEle1 = presentation.textElement1;
      final InputElementInfo textEle2 = presentation.textElement2;
      if ((textEle1.shouldShow && textEle1.isMandatory && inputOne.isEmpty) ||
          (textEle2.shouldShow && textEle2.isMandatory && inputTwo.isEmpty) ||
          hasWhitespaceOnlyName) {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.showApplyButtonDisabled,
        );
      } else {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.showApplyButtonEnabled,
        );
      }
    }
  }

  List<PresentationCategory> getCategories() {
    final List<PresentationCategory> res = [];
    if (_presentationOriginalData.values
        .map((e) => e.category)
        .toList()
        .isNotEmpty) {
      final PresentationCategory dummyAll = PresentationCategory.dummyAll();
      res.add(dummyAll);
    }
    res.addAll(
      _presentationOriginalData.values.map((e) => e.category).toList(),
    );
    return res;
  }

  Future<void> loadPresentationData() async {
    _presentationOriginalData =
        await db.productPresentationDao.getAllCategoriesWithPresentation();
    if (_presentationOriginalData.isEmpty) {
      _state.value = PresentationPageState.empty;
    } else {
      if (presentationCategoryId != null) {
        if (_presentationOriginalData[presentationCategoryId!] != null) {
          _selectedCategory.value = PresentationCategory(
              id: presentationCategoryId!,
              name: _presentationOriginalData[presentationCategoryId!]
                      ?.category
                      .name ??
                  "",
              sequence: 0);
        } else {
          _selectedCategory.value = PresentationCategory(
              id: presentationCategoryId!, name: "", sequence: 0);
        }
      }

      _prepareDataForSelectedCategory();
    }
  }

  void _prepareDataForSelectedCategory() {
    PresentationCategory selectedCategory = _selectedCategory.value;

    // Route/deeplink category id may not exist in local DB (SDK timing, stale id).
    if (selectedCategory.id != PresentationCategory.dummyAll().id &&
        !_presentationOriginalData.containsKey(selectedCategory.id)) {
      _selectedCategory.value = PresentationCategory.dummyAll();
      selectedCategory = _selectedCategory.value;
    }

    final List<Presentation> dataForSelectedCategory = [];
    if (selectedCategory.id == PresentationCategory.dummyAll().id) {
      for (final element in _presentationOriginalData.values) {
        dataForSelectedCategory.addAll(element.presentation);
      }
      //Sort the presentation based on sequence
      dataForSelectedCategory.sort((a, b) => a.sequence.compareTo(b.sequence));
    } else {
      final PresentationCategoryWithInfo obj =
          _presentationOriginalData[selectedCategory.id]!;
      dataForSelectedCategory.addAll(obj.presentation);
    }
    // isLoadingFirstTime = true;
    _pushDataToUI(dataForSelectedCategory);
  }

  void _pushDataToUI(List<Presentation> dataToDisplay) {
    if (dataToDisplay.isNotEmpty) {
      _presentationList.value = dataToDisplay;
      int index;
      if (initialInput != null && isLoadingFirstTime) {
        index = dataToDisplay.indexWhere(
          (element) =>
              element.id == initialInput?.presentationId ||
              element.name == initialInput?.presentationName,
        );
        index = index == -1 ? 0 : index;
      } else {
        index = 0;
      }
      updateSelectedPresentation(dataToDisplay[index]);
      _state.value = PresentationPageState.showList;
    } else {
      _state.value = PresentationPageState.empty;
    }
  }

  void updateSelectedCategoryId(PresentationCategory category) {
    _selectedCategory.value = category;
    updateQueryURL(presentationCategoryId: _selectedCategory.value.id);
    _prepareDataForSelectedCategory();
  }

  void sendCreatePresentationEvent({
    required String presentationName,
    required String presentationCategoryName,
  }) {
    analyticsEventProperty[Analytics.propertyPresentationName] =
        presentationName;
    analyticsEventProperty[Analytics.propertyPresentationCategory] =
        presentationCategoryName;
    analyticsEventProperty[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(WidgetName.customer_presentation.name);
    analyticsEventProperty[Analytics.propertyPluginName] =
        Utility().getPluginName(WidgetName.customer_presentation.name);
    analytics.sendEvent(
      Analytics.eventCreateCustomerPresentation,
      analyticsEventProperty,
    );
  }

  Future<void> checkMobileNumberIsAvailableInContacts() async {
    if (inputMobileNumber != null) {
      final bool isContactAvailable =
          await ContactService.checkMobileNumberIsAvailableInContacts(
        inputMobileNumber,
      );
      if (!isContactAvailable) {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.showContactNotAvailable,
        );
      } else {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.hideWhatsappFlow,
        );
      }
    } else {
      /*If the whatsapp share is enabled for the presentation, then the input mobile number should be mandatory text field
      in some edge cases if the input mobile number is not mandatory then showing the full presentation on click on apply button
      even if the input mobile number field is empty.
      */
      updateWhatsappMessageShareUI(WhatsappMessageShareState.hideWhatsappFlow);
    }
  }

  void updateWhatsappMessageShareUI(WhatsappMessageShareState state) {
    Log.i("updating ui state");
    _whatsappMessageShareState.value = state;
  }

  String? getInputMobileNumberWithCountryCode() {
    String? mobileNumber = inputMobileNumber;
    if (mobileNumber != null && mobileNumber.isNotEmpty) {
      if (mobileNumber.length <= 10) {
        mobileNumber = "91$mobileNumber";
      }
    }
    return mobileNumber;
  }

  void showApplyBtnIfTextFieldIsMobileNumber(
    InputElementInfo textElement,
    String text,
  ) {
    if (UniversalPlatform.isAndroid) {
      if (textElement.isMobileNumber &&
          !textElement.isMandatory &&
          text.isNotEmpty &&
          !hasWhitespaceOnlyName) {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.showApplyButtonEnabled,
        );
      } else {
        updateWhatsappMessageShareUI(
          WhatsappMessageShareState.hideWhatsappFlow,
        );
      }
    }
  }

  bool get isWhatsappShareEnabled {
    if (UniversalPlatform.isAndroid) {
      final Presentation? presentation = selectedPresentation.value;
      if (presentation != null &&
          ((presentation.textElement1.isMobileNumber &&
                  presentation.textElement1.isMandatory) ||
              (presentation.textElement2.isMobileNumber &&
                  presentation.textElement2.isMandatory))) {
        return true;
      }
    }
    return false;
  }

  String? get shareTextBody {
    final Presentation? presentation = selectedPresentation.value;
    final String? text = presentation?.shareTextBody;
    if (presentation != null && text != null) {
      String result = signature.replaceSignaturePlaceHolders(text);

      final ele1 = presentation.textElement1;
      result = result.replaceAll(ele1.placeHolder, inputOne);

      final ele2 = presentation.textElement2;
      return result.replaceAll(ele2.placeHolder, inputTwo);
    }
    return null;
  }

  Future<void> onContinueClick(BuildContext context) async {
    try {
      FocusManager.instance.primaryFocus!.unfocus();
      validateAllMandatoryFields();
      final bool isDownloadRequired = await isImageDownloadRequired();
      final categories = getCategories()
          .where((category) =>
              category.id == selectedPresentation.value!.categoryId)
          .toList();
      sendCreatePresentationEvent(
        presentationName: selectedPresentation.value!.name,
        presentationCategoryName:
            categories.isNotEmpty ? categories.first.name : "",
      );
      if (isDownloadRequired) {
        showDownloadImagesDialog(
          context: context,
          pagesToDownload: pagesToDownload,
          onCancel: () {},
          onSuccess: () {
            _showOutput(context);
          },
          onFailed: () {
            Toast.show(
              context: context,
              text: "Couldn't download images. Please try again!!",
            );
          },
        );
      } else {
        // giving time to close the keyboard properly
        // otherwise the height is not being calculated correctly in the output page
        CircularLoader.show(context: context);
        await Future.delayed(const Duration(seconds: 1));
        CircularLoader.hide();
        _showOutput(context);
      }
    } catch (e) {
      print(e);
    }
  }

  void _showOutput(BuildContext context) {
    final Presentation? presentation = selectedPresentation.value;
    if (presentation == null) return;
    if (outputPages.isEmpty) return;
    final categories = getCategories()
        .where((category) => category.id == presentation.categoryId)
        .toList();
    final ProductPresentationOutput output = ProductPresentationOutput(
      inputLogo: inputLogo,
      inputOne:
          presentation.textElement1.isMobileNumber ? inputOne : inputOne.trim(),
      inputTwo:
          presentation.textElement2.isMobileNumber ? inputTwo : inputTwo.trim(),
      pagesWithInfo: outputPages,
      presentation: presentation,
      categoryId: presentation.categoryId,
      categoryName: categories.isNotEmpty ? categories.first.name : "",
      shouldShowWhatsappShare: isWhatsappShareEnabled && !didPressSkipWhatsapp,
    );
    RouterCommands.pushProductPresentationOutput(
      context: context,
      presentationOutput: output,
      presentationCategoryId: selectedCategoryId.value.id.toString(),
    );
  }

  Future<String> getConsentMessageIfRequired(
      {required BuildContext context}) async {
    final prospectNumber = getInputMobileNumberWithCountryCode();
    if (prospectNumber != null &&
        prospectNumber.isNotEmpty &&
        consentMessage().isNotEmpty) {
      final String consentMsg = await appendConsentMessageInShareTextIfRequired(
        isProspectDataCollectionEnabled:
            prospectCollectionConfigForPresentation,
        prospectNumber: prospectNumber,
        context: context,
      );
      return "$shareTextBody $consentMsg";
    }
    return shareTextBody ?? '';
  }

  List<PageWithInfo> get pagesToDownload => _pagesToDownload;

  List<PageWithInfo> get outputPages => _outputPages;

  ValueNotifier<List<SectionWithInfo>> get selectedSections =>
      _selectedSections;

  ValueNotifier<List<SectionWithInfo>> get sectionList => _sectionList;

  ValueNotifier<List<Presentation>> get presentationList => _presentationList;

  ValueNotifier<Presentation?> get selectedPresentation =>
      _selectedPresentation;

  ValueNotifier<PresentationPageState> get state => _state;

  ValueNotifier<PresentationCategory> get selectedCategoryId =>
      _selectedCategory;

  ValueNotifier<bool> get isAllMandatoryFieldsEntered =>
      _isAllMandatoryFieldsEntered;

  ValueNotifier<WhatsappMessageShareState> get whatsappMessageShareState =>
      _whatsappMessageShareState;

  String get initialInputOne {
    if (isLoadingFirstTime) {
      return initialInput?.inputOne ?? "";
    }
    return "";
  }

  String get initialInputTwo {
    if (isLoadingFirstTime) {
      return initialInput?.inputTwo ?? "";
    }
    return "";
  }

  String _resolveInitialFieldValue({
    required String routerValue,
    required bool isMobileNumber,
  }) {
    if (routerValue.isNotEmpty) {
      return isMobileNumber ? sanitisedPhoneNumer(routerValue) : routerValue;
    }
    if (!isLoadingFirstTime) {
      return "";
    }

    final Map<String, dynamic> clientData = pref.getClientDataJson() ?? {};
    final String clientDataKey = isMobileNumber
        ? _clientDataRecipientNumber
        : _clientDataRecipientName;
    final String clientValue =
        clientData[clientDataKey]?.toString().trim() ?? "";
    if (clientValue.isNotEmpty) {
      return isMobileNumber ? sanitisedPhoneNumer(clientValue) : clientValue;
    }

    final LeadContextPayload? payload = initialLeadContext;
    if (payload == null) {
      return "";
    }

    return isMobileNumber
        ? sanitisedPhoneNumer(payload.phone)
        : payload.displayName.trim();
  }

  String sanitisedPhoneNumer(String mobileNumber) {
    String sanitized = mobileNumber.trim();
    // Remove spaces, dashes, brackets, and other non-digit noise. Keep '+' so
    // country-code prefixes like +91 can still be detected.
    sanitized = sanitized.replaceAll(RegExp(r'[^\d+]'), '');
    // Strip country-code prefix when the value is longer than a 10-digit local number.
    if (sanitized.startsWith('+91') && sanitized.length > 10) {
      sanitized = sanitized.substring(3);
    } else if (sanitized.startsWith('91') && sanitized.length > 10) {
      sanitized = sanitized.substring(2);
    }
    return sanitized;
  }

  String? get inputMobileNumber {
    final Presentation? presentation = selectedPresentation.value;
    String? mobileNumber;
    if (presentation != null) {
      if (presentation.textElement1.isMobileNumber) {
        mobileNumber = inputOne;
      }
      if (presentation.textElement2.isMobileNumber) {
        mobileNumber = inputTwo;
      }
    }
    return mobileNumber;
  }

  bool get hasWhitespaceOnlyName {
    final Presentation? presentation = selectedPresentation.value;
    if (presentation == null) return false;

    InputElementInfo? nameElement;
    String? name;
    if (presentation.textElement1.isMobileNumber) {
      nameElement = presentation.textElement2;
      name = inputTwo;
    } else if (presentation.textElement2.isMobileNumber) {
      nameElement = presentation.textElement1;
      name = inputOne;
    }

    return nameElement?.shouldShow == true &&
        nameElement!.isMandatory &&
        name != null &&
        name.isNotEmpty &&
        name.trim().isEmpty;
  }

  void updateQueryURL(
      {int? presentationCategoryId, int? selectedPresentationId}) {
    presentationCategoryId ??= _selectedCategory.value.id;
    selectedPresentationId ??= _selectedPresentation.value?.id;
    initialInput ??= CustomerPresentationInput();
    initialInput =
        initialInput!.copyWith(presentationId: selectedPresentationId);
    AppRouter().router.replaceNamed(
          AppRouter.productPresentationInput,
          pathParameters: {
            AppRouter.argPresentationCategoryId:
                presentationCategoryId.toString(),
          },
          queryParameters: initialInput != null
              ? {
                  AppRouter.argPresentationId:
                      initialInput!.presentationId.toString(),
                  AppRouter.argPresentationName: initialInput!.presentationName,
                  AppRouter.argInputOne: initialInput!.inputOne,
                  AppRouter.argInputTwo: initialInput!.inputTwo
                }
              : {},
        );
  }

  bool get prospectCollectionConfigForPresentation {
    return SharpsellPreference()
        .getProspectCollectionConfig()
        .collectProspectDataPresentation;
  }
}
