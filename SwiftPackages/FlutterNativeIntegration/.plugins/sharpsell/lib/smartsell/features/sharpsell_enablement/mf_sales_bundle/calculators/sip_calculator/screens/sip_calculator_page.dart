import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:sharpsell/components/custom_month_year_picker/picker_dialog.dart';
import 'package:sharpsell_design_library/app/app.dart'
    show HeaderInfo, InputFieldType, SharpsellTextField;
import 'package:sharpsell/smartsell/app/common_helpers/text_field_validators.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/calculators/sip_calculator/view_models/sip_calculator_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/form_date_picker_field.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';
import 'package:sharpsell/standard_components/utility.dart';

class SipCalculator extends StatefulWidget {
  const SipCalculator({
    Key? key,
  }) : super(key: key);

  @override
  State<SipCalculator> createState() => _SipCalculatorState();
}

class _SipCalculatorState extends State<SipCalculator> {
  late SipCalculatorViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<SipCalculatorViewModel>();
    viewModel.setDefaultValues();
  }

  @override
  Widget build(BuildContext context) {
    context.read<MfProductDetailViewModel>().calculateSipClick = () {
      FocusScope.of(context).unfocus();
      viewModel.callCalculateApi(context);
      // if (!context.isBrowser && !isWhatsappShare) {
      //   widget.viewModel.sendSalesBundleShareViaAppsEvents(contentType: Analytics.analyticOnePagerContentID);
      // }
    };
    // setDefaultValues();
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Padding(
                  padding: EdgeInsets.only(
                    left: context.getBreakPoint == BreakPoint.mobile
                        ? SmartsellSpacingConstants.spacing12
                        : SmartsellSpacingConstants.spacing16,
                    right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                        ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                        : context.getBreakPoint == BreakPoint.mobile
                            ? SmartsellSpacingConstants.spacing12
                            : SmartsellSpacingConstants.spacing16,
                    top: SmartsellSpacingConstants.spacing16,
                    bottom: SmartsellSpacingConstants.spacing16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                final selected = await showMonthYearPicker(
                                  context: context,
                                  initialDate: viewModel.selectedStartDate,
                                  firstDate: DateTime.parse(viewModel.fund.inceptionDate!),
                                  lastDate: DateTime.parse(viewModel.fund.lastNavDate ?? ""),
                                );
                                if (selected != null && selected != viewModel.selectedStartDate) {
                                  if(selected.isAfter(viewModel.selectedEndDate) || (selected.year == viewModel.selectedEndDate.year && selected.month == viewModel.selectedEndDate.month)){
                                    Toast.show(context: context, text: 'Start date cannot be same or after selected end date');
                                  }else{
                                    setState(() {
                                      viewModel.selectedStartDate = selected;
                                    });
                                  }
                                }
                              },
                              splashColor: context.theme.transparent,
                              highlightColor: context.theme.transparent,
                              child: FormDatePicker(
                                isMandatory: true,
                                headingText: "Start Date",
                                valueText: DateFormat('MMM yyyy').format(viewModel.selectedStartDate),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: SmartsellSpacingConstants.spacing12,
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                final selected = await showMonthYearPicker(
                                  context: context,
                                  initialDate: viewModel.selectedEndDate,
                                  firstDate: DateTime.parse(viewModel.fund.inceptionDate!),
                                  lastDate: DateTime.parse(viewModel.fund.lastNavDate ?? ""),
                                );
                                if (selected != null && selected != viewModel.selectedEndDate) {
                                  if(selected.isBefore(viewModel.selectedStartDate)  || (selected.month == viewModel.selectedStartDate.month && selected.year == viewModel.selectedStartDate.year)) {
                                    Toast.show(context: context, text: 'End date cannot be same or before selected start date');
                                  }else{
                                    setState(() {
                                      viewModel.selectedEndDate = selected;
                                      final DateTime selectedAsOnDateBasedOnEndDate = Utility().findLastDateOfMonth(
                                          selected);
                                      viewModel.selectedAsOnDate = selectedAsOnDateBasedOnEndDate.isAfter(
                                          DateTime.now().subtract(const Duration(days: 1))) ? DateTime.now().subtract(
                                          const Duration(days: 1),) : selectedAsOnDateBasedOnEndDate;
                                    });
                                  }
                                }
                              },
                              splashColor: context.theme.transparent,
                              highlightColor: context.theme.transparent,
                              child: FormDatePicker(
                                isMandatory: true,
                                headingText: "End Date",
                                valueText: DateFormat('MMM yyyy').format(viewModel.selectedEndDate),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing12,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                final DateTime? picked = await showDatePicker(
                                  builder: (context, child) {
                                    return Theme(
                                      data: Theme.of(context).copyWith(
                                        colorScheme: ColorScheme.light(
                                          primary: context.theme.brandSecondaryLight, // header background color
                                          onPrimary: context.theme.white, // header text color
                                          onSurface: context.theme.iconGrey, // body text color
                                        ),
                                        textButtonTheme: TextButtonThemeData(
                                          style: TextButton.styleFrom(
                                            foregroundColor: context.theme.brandSecondaryDark, // button text color
                                          ),
                                        ),
                                      ),
                                      child: child!,
                                    );
                                  },
                                  initialEntryMode: DatePickerEntryMode.calendarOnly,
                                  context: context,
                                  initialDate: viewModel.selectedAsOnDate,
                                  firstDate: viewModel.selectedStartDate,
                                  lastDate: Utility().findLastDateOfMonth(viewModel.selectedEndDate).isAfter(DateTime.now().subtract(const Duration(days: 1))) ? DateTime.now().subtract(const Duration(days: 1)) : Utility().findLastDateOfMonth(viewModel.selectedEndDate) ,
                                );
                                if (picked != null && picked != viewModel.selectedAsOnDate) {
                                  setState(() {
                                    viewModel.selectedAsOnDate = picked;
                                  });
                                }
                              },
                              splashColor: context.theme.transparent,
                              highlightColor: context.theme.transparent,
                              child: FormDatePicker(
                                isMandatory: true,
                                headingText: "As on Date",
                                valueText:
                                DateFormat('dd MMM yyyy').format(viewModel.selectedAsOnDate),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing12,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: SharpsellTextField(
                              key: const ValueKey('sip-lump-sum'),
                              hintText: 'Enter amount here',
                              headerInfo: const HeaderInfo(headingText: 'Initial Lump Sum'),
                              inputType: InputFieldType.numbers,
                              leadingText: '₹',
                              enableDebounce: true,
                              controller: viewModel.initialInvestmentController,
                              validator: TextFieldValidators()
                                ..minNumber(
                                  viewModel.fund.calcValidation!.lumpsumMinimum,
                                  isCurrency: true,
                                )
                                ..maxNumber(
                                  viewModel.fund.calcValidation!.lumpsumMaximum,
                                  isCurrency: true,
                                ),
                              onTextChanged: (text, isFieldContainsError) {
                                viewModel.isInitialInvestValid = !isFieldContainsError;
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing12,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: SharpsellTextField(
                              key: const ValueKey('sip-monthly-amount'),
                              hintText: 'Enter amount here',
                              headerInfo: const HeaderInfo(
                                headingText: 'Monthly SIP Amount',
                                showAsterisk: true,
                              ),
                              inputType: InputFieldType.numbers,
                              leadingText: '₹',
                              enableDebounce: true,
                              controller: viewModel.sipAmountController,
                              validator: TextFieldValidators()
                                ..required()
                                ..minNumber(
                                  viewModel.fund.calcValidation!.sipMinimum,
                                  isCurrency: true,
                                )
                                ..maxNumber(
                                  viewModel.fund.calcValidation!.sipMaximum,
                                  isCurrency: true,
                                ),
                              onTextChanged: (text, isFieldContainsError) {
                                viewModel.isSipAmountValid = !isFieldContainsError;
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing12,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              height: 1,
                              color: context.theme.darkGrey2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing12,
                      ),
                      Text(
                        'Advanced Options:',
                        style: context.theme.textTheme.heading3Dark,
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing12,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: SharpsellTextField(
                              key: const ValueKey('sip-step-up'),
                              hintText: '--',
                              headerInfo: const HeaderInfo(headingText: 'Step Up %'),
                              inputType: InputFieldType.numbers,
                              trailingText: '%',
                              enableDebounce: true,
                              controller: viewModel.stepUpPercentController,
                              validator: TextFieldValidators()
                                ..minNumber(1)
                                ..maxNumber(100),
                              onTextChanged: (text, isFieldContainsError) {
                                viewModel.isStepUpPercentValid = !isFieldContainsError;
                              },
                            ),
                          ),
                          // SizedBox(
                          //   width: SmartsellSpacingConstants.spacing12,
                          // ),
                          // Expanded(
                          //   child: SharpsellTextField(
                          //     key: const ValueKey('sip-top-up'),
                          //     hintText: '--',
                          //     headerInfo: const HeaderInfo(headingText: 'Top Up Value'),
                          //     inputType: InputFieldType.numbers,
                          //     leadingText: '₹',
                          //     enableDebounce: true,
                          //     controller: viewModel.topUpValueController,
                          //     validator: TextFieldValidators()
                          //       ..minNumber(1, isCurrency: true)
                          //       ..maxNumber(9999999999, isCurrency: true),
                          //     onTextChanged: (text, isFieldContainsError) {
                          //       viewModel.isTopUpValueValid = !isFieldContainsError;
                          //     },
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        if (context.getBreakPoint == BreakPoint.mobile)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants.spacing12,
              vertical: SmartsellSpacingConstants.spacing16,
            ),
            child: Row(
              children: [
                Expanded(
                  child: SharpsellButton(
                    label: 'Calculate',
                    hierarchy: ButtonHierarchy.filled,
                    leftIcon: Icon(Icons.calculate_outlined),
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      viewModel.callCalculateApi(context);
                    },
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
