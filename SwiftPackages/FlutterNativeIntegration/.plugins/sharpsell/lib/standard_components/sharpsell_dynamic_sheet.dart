import 'package:flutter/material.dart';
import 'package:sharpsell/components/sharpsell_icon_button.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/widgets/label_checkbox.dart';
import 'package:sharpsell/standard_components/adaptive_action_buttons.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell_design_library/app/app.dart'
    show
        AppSpacing,
        BrandColors,
        ButtonHierarchy,
        ButtonState,
        SharpsellButton,
        SimpleTag,
        SimpleTagVariant;

class ModalHeaderSettings {
  String heading;
  String? subHeading;

  /// Optional chip shown inline next to [heading] (e.g. conversation source).
  String? tag;
  IconData? featureIcon;
  Color? iconColor;
  CrossAxisAlignment alignment;
  bool showCloseButton;
  VoidCallback? onClose;
  bool hideHeader;

  ModalHeaderSettings({
    required this.heading,
    this.subHeading,
    this.tag,
    this.featureIcon,
    this.iconColor,
    this.alignment = CrossAxisAlignment.start,
    this.showCloseButton = false,
    this.onClose,
    this.hideHeader = false,
  });
}

class ModalFooterSettings {
  SharpsellButtonSettings? linkButton;
  SharpsellButtonSettings? accentButton;
  MainAxisAlignment alignment;
  bool showCheckbox;
  List<SharpsellButtonSettings>? accentButtonOptions;
  bool showVerticalButtonsForMobile;
  bool checkboxInitialValue;
  bool isCheckBoxMandatory;
  bool hideFooter;
  String checkboxText;

  /// Optional list of actions shown as an adaptive row. Each [AdaptiveActionItem]
  /// wraps settings and style (default accent). When non-null and non-empty,
  /// [AdaptiveActionButtons] is rendered in the footer above the link/accent buttons.
  final List<AdaptiveActionItem>? actions;

  /// Forwarded to [AdaptiveActionButtons.splitAware]. Enables the
  /// "All actions" layout where the primary item also appears inside the
  /// popup menu and split items render with a trailing icon button.
  /// Defaults to `false` so existing modal sheet footers keep their
  /// current 1/2/2+ adaptive behaviour.
  final bool splitAware;

  /// Forwarded to [AdaptiveActionButtons.moreActionsButtonText].
  final String moreActionsButtonText;

  ModalFooterSettings({
    @Deprecated('Use actions instead') this.linkButton,
    @Deprecated('Use actions instead') this.accentButton,
    this.alignment = MainAxisAlignment.center,
    this.checkboxText = "Remember me",
    this.showCheckbox = false,
    this.accentButtonOptions,
    this.showVerticalButtonsForMobile = false,
    this.checkboxInitialValue = false,
    this.isCheckBoxMandatory = false,
    this.actions,
    this.splitAware = false,
    this.hideFooter = false,
    this.moreActionsButtonText = 'More actions',
  });
}

/// A dynamic bottom sheet widget that can display either a list of selectable items
/// or a custom child widget with a bottom CTA button.
///
/// This widget provides a consistent UI pattern for selection dialogs and custom
/// content sheets. It includes a header with title and close button, optional
/// dividers, and a bottom action button.
///
/// Example usage:
/// ```dart
/// SharpsellDynamicSheet(
///   heading: "Select Language",
///   items: ["English", "Hindi", "Spanish"],
///   onBottomCTAClick: (index) => print("Selected: $index"),
/// )
/// ```
///
/// Or with custom content:
/// ```dart
/// SharpsellDynamicSheet(
///   heading: "Custom Content",
///   child: CustomWidget(),
///   onBottomCTAClick: (index) => print("Continue clicked"),
/// )
/// ```
class SharpsellDynamicSheet extends StatefulWidget {
  final ModalHeaderSettings headerSettings;
  final ModalFooterSettings footerSettings;

  /// List of items to display as selectable options.
  ///
  /// If provided, the widget will render a list of selectable items.
  /// Either [items] or [child] must be provided, but not both.
  final List<String>? items;

  /// Whether this sheet is being used as a dialog (affects border radius).
  ///
  /// When true, applies rounded corners to all sides.
  /// When false, only applies rounded corners to the top.
  final bool isForDialog;
  final bool shouldPopOnAction;

  /// Custom widget to display in the body of the sheet.
  ///
  /// If provided, this widget will be displayed instead of the items list.
  /// Either [items] or [child] must be provided, but not both.
  final Widget? child;

  /// The currently selected item index (0-based).
  ///
  /// This value is updated when user selects different items from the list.
  int userSelectedItemIndex;

  /// Whether to show dividers between header, content, and footer sections.
  final bool isDividedEnabled;

  /// Whether to add extra padding on top and bottom of child
  final bool isPaddingRequired;

  /// Either [items] or [child] must be provided:
  /// - If [items] is provided, a selectable list will be displayed
  /// - If [child] is provided, the custom widget will be displayed
  ///
  /// Throws an [AssertionError] if neither [items] nor [child] is provided,
  /// or if both are provided simultaneously.
  SharpsellDynamicSheet({
    required this.headerSettings,
    required this.footerSettings,
    super.key,
    this.items,
    this.isForDialog = false,
    this.shouldPopOnAction = true,
    this.userSelectedItemIndex = 0,
    this.child,
    this.isDividedEnabled = true,
    this.isPaddingRequired = true,
  })  : assert(
          (items != null && child == null) || (items == null && child != null),
          'Either items or child must be provided, but not both. '
          'items: $items, child: $child',
        ),
        assert(
          items == null || userSelectedItemIndex >= 0 && userSelectedItemIndex < items.length,
          'userSelectedItemIndex must be within the bounds of items list. '
          'userSelectedItemIndex: $userSelectedItemIndex, items length: ${items.length}',
        );

  @override
  State<SharpsellDynamicSheet> createState() => _DynamicBottomSheetState();
}

class _DynamicBottomSheetState extends State<SharpsellDynamicSheet> {
  bool checkboxValue = false;

  @override
  Widget build(BuildContext context) {
    // bool shouldExpandButtonWidth = false;
    // if (context.getBreakPoint != BreakPoint.mobile && widget.footerSettings.linkButton != null && widget.footerSettings.accentButton != null) {
    //   shouldExpandButtonWidth = true;
    // }
    return Material(
      borderRadius: widget.isForDialog
          ? const BorderRadius.all(Radius.circular(12.0))
          : const BorderRadius.vertical(top: Radius.circular(12.0)),
      color: context.theme.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: widget.headerSettings.alignment,
        children: [
          if (!widget.headerSettings.hideHeader) ...[
            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12.0)),
                color: context.theme.white,
              ),
              width: double.infinity,
              padding: EdgeInsets.all(
                SmartsellSpacingConstants.spacing16,
              ),
              child: Stack(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: widget.headerSettings.alignment,
                          children: [
                            if (widget.headerSettings.featureIcon != null)
                              Icon(
                                widget.headerSettings.featureIcon,
                                color: widget.headerSettings.iconColor ?? context.theme.fullBlack,
                                size: 48,
                              ),
                            if (widget.headerSettings.featureIcon != null)
                              SizedBox(
                                height: SmartsellSpacingConstants.spacing16,
                              ),
                            // below extra spacing for 4 has been added to accommodate horizontal alignment of text and close icon (x)
                            // since they are in stack, they dont have context of each others' position
                            if (widget.headerSettings.featureIcon == null)
                              SizedBox(
                                height: SmartsellSpacingConstants.spacing4,
                              ),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: AppSpacing.spacing4,
                              children: [
                                Text(
                                  widget.headerSettings.heading,
                                  style: context.theme.textTheme.heading3Dark,
                                ),
                                if (widget.headerSettings.tag != null &&
                                    widget.headerSettings.tag!.trim().isNotEmpty)
                                  Padding(
                                    padding: EdgeInsetsGeometry.only(left: AppSpacing.spacing4),
                                    child: SimpleTag(
                                      text: widget.headerSettings.tag!.trim(),
                                      variant: SimpleTagVariant.neutralLight,
                                    ),
                                  ),
                              ],
                            ),
                            if (widget.headerSettings.subHeading != null)
                              SizedBox(
                                height: SmartsellSpacingConstants.spacing8,
                              ),
                            if (widget.headerSettings.subHeading != null)
                              Text(
                                widget.headerSettings.subHeading ?? '',
                                style: context.theme.textTheme.heading4Dark,
                              ),
                          ],
                        ),
                      ),
                      if (widget.headerSettings.showCloseButton) ...[
                        SizedBox(
                          width: SmartsellSpacingConstants.spacing40,
                        )
                      ]
                    ],
                  ),
                  if (widget.headerSettings.showCloseButton)
                    Align(
                      alignment: Alignment.topRight,
                      child: SharpsellIconButton(
                        icon: Icons.close,
                        isSmallerButton: true,
                        onButtonPressed: widget.headerSettings.onClose ??
                            () => RouterCommands.pop(
                                  context,
                                  pathParameters: true,
                                ),
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (widget.isDividedEnabled) Divider(height: 1, color: context.theme.grey2),
          Flexible(child: getChild()),
          if (widget.isDividedEnabled) Divider(height: 1, color: context.theme.grey2),
          if (widget.footerSettings.showCheckbox && !widget.footerSettings.hideFooter)
            SizedBox(
              height: SmartsellSpacingConstants.spacing12,
            ),
          if (widget.footerSettings.showCheckbox && !widget.footerSettings.hideFooter)
            LabelCheckBox(
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing16,
              ),
              text: widget.footerSettings.checkboxText,
              onChanged: (value) => setState(() {
                checkboxValue = value;
              }),
              initValue: widget.footerSettings.checkboxInitialValue,
              textStyle: context.theme.textTheme.paragraph1Dark,
            ),
          if (!widget.footerSettings.hideFooter)
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(widget.isForDialog ? 12 : 0),
                  bottomRight: Radius.circular(widget.isForDialog ? 12 : 0),
                ),
                color: context.theme.white,
              ),
              padding: EdgeInsets.all(
                SmartsellSpacingConstants.spacing16,
              ).copyWith(
                top: widget.footerSettings.showCheckbox
                    ? SmartsellSpacingConstants.spacing12
                    : SmartsellSpacingConstants.spacing16,
              ),
              child: _buildFooterChild(context),
            ),
        ],
      ),
    );
  }

  /// Builds the footer content: optional [AdaptiveActionButtons] row when
  /// [footerSettings.actions] is set, then the link/accent button row or column.
  Widget _buildFooterChild(BuildContext context) {
    final hasActions =
        widget.footerSettings.actions != null && widget.footerSettings.actions!.isNotEmpty;

    final linkAccentContent = context.getBreakPoint == BreakPoint.mobile &&
            widget.footerSettings.showVerticalButtonsForMobile
        ? Column(
            children: [
              if (widget.footerSettings.linkButton != null)
                Row(
                  children: [
                    Expanded(
                      child: SharpsellButton(
                        key: widget.footerSettings.linkButton?.positionKey,
                        label: (widget.footerSettings.linkButton!.text) ?? '',
                        hierarchy: ButtonHierarchy.text,
                        leftIcon: widget.footerSettings.linkButton!.prefix == null
                            ? null
                            : Icon(widget.footerSettings.linkButton!.prefix!),
                        rightIcon: widget.footerSettings.linkButton!.suffix == null
                            ? null
                            : Icon(widget.footerSettings.linkButton!.suffix!),
                        onPressed: widget.footerSettings.linkButton!.onTap ??
                            () => RouterCommands.pop(context),
                      ),
                    ),
                  ],
                ),
              if (widget.footerSettings.linkButton != null)
                SizedBox(
                  height: SmartsellSpacingConstants.spacing8,
                ),
              if (widget.footerSettings.accentButton != null)
                Row(
                  children: [
                    Expanded(
                      child: SharpsellButton(
                        label: (widget.footerSettings.accentButton!.text) ?? '',
                        hierarchy: ButtonHierarchy.filled,
                        leftIcon: widget.footerSettings.accentButton!.prefix == null
                            ? null
                            : Icon(widget.footerSettings.accentButton!.prefix!),
                        rightIcon: widget.footerSettings.accentButton!.suffix == null
                            ? null
                            : Icon(widget.footerSettings.accentButton!.suffix!),
                        state: widget.footerSettings.accentButton!.onTap != null &&
                                (!widget.footerSettings.isCheckBoxMandatory || checkboxValue)
                            ? ButtonState.default_
                            : ButtonState.disabled,
                        onPressed: widget.footerSettings.accentButton!.onTap != null &&
                                (!widget.footerSettings.isCheckBoxMandatory || checkboxValue)
                            ? () {
                                if (widget.items != null && widget.items!.isNotEmpty) {
                                  widget.footerSettings.accentButton!
                                      .onTap!(widget.userSelectedItemIndex);
                                } else {
                                  widget.footerSettings.accentButton!.onTap!.call();
                                }
                                if (widget.shouldPopOnAction) {
                                  RouterCommands.pop(context);
                                }
                              }
                            : null,
                      ),
                    ),
                  ],
                ),
            ],
          )
        : Row(
            mainAxisAlignment: widget.footerSettings.alignment,
            children: [
              if (widget.footerSettings.linkButton != null)
                if (context.getBreakPoint == BreakPoint.mobile ||
                    widget.footerSettings.accentButton != null)
                  Expanded(
                    child: SharpsellButton(
                      key: widget.footerSettings.linkButton?.positionKey,
                      label: (widget.footerSettings.linkButton!.text) ?? '',
                      hierarchy: ButtonHierarchy.text,
                      leftIcon: widget.footerSettings.linkButton!.prefix == null
                          ? null
                          : Icon(widget.footerSettings.linkButton!.prefix!),
                      rightIcon: widget.footerSettings.linkButton!.suffix == null
                          ? null
                          : Icon(widget.footerSettings.linkButton!.suffix!),
                      onPressed: widget.footerSettings.linkButton!.onTap ??
                          () => RouterCommands.pop(context),
                    ),
                  )
                else
                  SharpsellButton(
                    key: widget.footerSettings.linkButton?.positionKey,
                    label: (widget.footerSettings.linkButton!.text) ?? '',
                    hierarchy: ButtonHierarchy.text,
                    leftIcon: widget.footerSettings.linkButton!.prefix == null
                        ? null
                        : Icon(widget.footerSettings.linkButton!.prefix!),
                    rightIcon: widget.footerSettings.linkButton!.suffix == null
                        ? null
                        : Icon(widget.footerSettings.linkButton!.suffix!),
                    onPressed: widget.footerSettings.linkButton!.onTap ??
                        () => RouterCommands.pop(context),
                  ),
              if (widget.footerSettings.linkButton != null)
                SizedBox(
                  width: SmartsellSpacingConstants.spacing8,
                ),
              if (widget.footerSettings.accentButton != null)
                if (context.getBreakPoint == BreakPoint.mobile ||
                    widget.footerSettings.linkButton != null)
                  Expanded(
                    child: SharpsellButton(
                      label: (widget.footerSettings.accentButton!.text) ?? '',
                      hierarchy: ButtonHierarchy.filled,
                      leftIcon: widget.footerSettings.accentButton!.prefix == null
                          ? null
                          : Icon(widget.footerSettings.accentButton!.prefix!),
                      rightIcon: widget.footerSettings.accentButton!.suffix == null
                          ? null
                          : Icon(widget.footerSettings.accentButton!.suffix!),
                      state: widget.footerSettings.accentButton!.onTap != null &&
                              (!widget.footerSettings.isCheckBoxMandatory || checkboxValue)
                          ? ButtonState.default_
                          : ButtonState.disabled,
                      onPressed: widget.footerSettings.accentButton!.onTap != null &&
                              (!widget.footerSettings.isCheckBoxMandatory || checkboxValue)
                          ? () {
                              if (widget.items != null && widget.items!.isNotEmpty) {
                                widget.footerSettings.accentButton!
                                    .onTap!(widget.userSelectedItemIndex);
                              } else {
                                widget.footerSettings.accentButton!.onTap!.call();
                              }
                              if (widget.shouldPopOnAction) {
                                RouterCommands.pop(context);
                              }
                            }
                          : null,
                    ),
                  )
                else
                  SharpsellButton(
                    label: (widget.footerSettings.accentButton!.text) ?? '',
                    hierarchy: ButtonHierarchy.filled,
                    leftIcon: widget.footerSettings.accentButton!.prefix == null
                        ? null
                        : Icon(widget.footerSettings.accentButton!.prefix!),
                    rightIcon: widget.footerSettings.accentButton!.suffix == null
                        ? null
                        : Icon(widget.footerSettings.accentButton!.suffix!),
                    state: widget.footerSettings.accentButton!.onTap != null &&
                            (!widget.footerSettings.isCheckBoxMandatory || checkboxValue)
                        ? ButtonState.default_
                        : ButtonState.disabled,
                    onPressed: widget.footerSettings.accentButton!.onTap != null &&
                            (!widget.footerSettings.isCheckBoxMandatory || checkboxValue)
                        ? () {
                            if (widget.items != null && widget.items!.isNotEmpty) {
                              widget.footerSettings.accentButton!
                                  .onTap!(widget.userSelectedItemIndex);
                            } else {
                              widget.footerSettings.accentButton!.onTap!.call();
                            }
                            if (widget.shouldPopOnAction) {
                              RouterCommands.pop(context);
                            }
                          }
                        : null,
                  ),
            ],
          );

    if (hasActions) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AdaptiveActionButtons(
            reverseOrder: true,
            splitAware: widget.footerSettings.splitAware,
            moreActionsButtonText: widget.footerSettings.moreActionsButtonText,
            actions: widget.footerSettings.actions!,
            useSmallHeightButtons: false,
            expandSingleButtonToFullWidth: false,
            showVerticalButtonsForMobile: widget.footerSettings.showVerticalButtonsForMobile,
          ),
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          linkAccentContent,
        ],
      );
    }
    return linkAccentContent;
  }

  //Widget Declaration
  Widget getChild() {
    if (widget.child != null) {
      return Padding(
        padding: widget.isDividedEnabled
            ? widget.isPaddingRequired
                ? EdgeInsets.symmetric(vertical: SmartsellSpacingConstants.spacing16)
                : EdgeInsets.zero
            : EdgeInsets.zero,
        child: widget.child,
      );
    } else if (widget.items != null) {
      return ListView.separated(
        // added zero because extra bottom padding comes in ios
        // https://github.com/flutter/flutter/issues/156149
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        itemCount: widget.items!.length,
        separatorBuilder: (context, index) {
          return Container(height: 1, color: context.theme.grey2);
        },
        itemBuilder: (context, index) {
          final bool isSelected = widget.userSelectedItemIndex == index;
          return ListTile(
            onTap: () {
              setState(() {
                widget.userSelectedItemIndex = index;
              });
              // widget.onItemClick(index);
            },
            tileColor: isSelected
                ? context.theme.brandSecondaryLight.withOpacity(0.1)
                : context.theme.white,
            title: Text(
              widget.items![index],
              style: context.theme.textTheme.paragraph2Dark,
            ),
            trailing: isSelected
                ? Icon(Icons.check_circle,
                    color: context.theme.brandSecondaryLight) // Checkmark icon
                : null,
          );
        },
      );
    } else {
      return Container();
    }
  }
  //endregion
}
