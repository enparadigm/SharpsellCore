import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell_design_library/app/app.dart';

class SharpsellButtonSettings {
  final String? text;
  final String? titleImage;
  final String? prefixIconUrl;
  final IconData? prefix;
  final IconData? suffix;
  final Function? onTap;
  final GlobalKey? positionKey;

  SharpsellButtonSettings(
      {this.text,
      this.prefix,
      this.prefixIconUrl,
      this.suffix,
      this.onTap,
      this.positionKey,
      this.titleImage});
}

class PageHeaderSettings {
  String? title;
  String? titleImage;
  bool isBackVisible = false;
  String? desc;
  bool isSearchVisible = false;
  String? searchString;
  String? subtopicName;
  bool isYourProgressVisible = false;
  SharpsellButtonSettings? greyButton;
  SharpsellButtonSettings? textButton;
  SharpsellButtonSettings? deprecatedFilledButton;
  SharpsellButtonSettings? filledButton;
  Widget? iconButton1;
  Widget? iconButton2;
  double totalSubtopicCount = 0;
  double passedSubtopicCount = 0;
  Function? onBackClick;

  TextEditingController? searchController;

  Function(String)? searchChanged;

  PageHeaderSettings({
    this.title,
    this.titleImage,
    this.isBackVisible = false,
    this.desc,
    this.isSearchVisible = false,
    this.isYourProgressVisible = false,
    this.textButton,
    this.greyButton,
    this.deprecatedFilledButton,
    this.filledButton,
    this.iconButton1,
    this.iconButton2,
    this.searchChanged,
    this.searchString,
    this.subtopicName,
    this.totalSubtopicCount = 0,
    this.passedSubtopicCount = 0,
    this.searchController,
    this.onBackClick,
  });
}

class PageHeader extends StatefulWidget {
  final PageHeaderSettings settings;

  const PageHeader({required this.settings, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return PageHeaderState();
  }
}

class PageHeaderState extends State<PageHeader> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: context.theme.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (widget.settings.isBackVisible &&
                  ![BreakPoint.webLarge, BreakPoint.webSmall]
                      .contains(context.getBreakPoint))
                if (Utility().shouldShowBackButton(context))
                  InkWell(
                    onTap: () {
                      if (widget.settings.onBackClick != null) {
                        widget.settings.onBackClick!();
                      } else {
                        RouterCommands.pop(context);
                      }
                    },
                    child: SizedBox(
                      width: 40,
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios_outlined,
                          size: 20,
                          color: context.theme.black,
                        ),
                      ),
                    ),
                  ),
              if (widget.settings.titleImage != null &&
                  (widget.settings.titleImage ?? '').isNotEmpty)
                Container(
                  width: 40,
                  height: 40,
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.settings.titleImage!),
                      fit: BoxFit.cover,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(29),
                    ),
                  ),
                ),
              if (widget.settings.titleImage != null &&
                  (widget.settings.titleImage ?? '').isNotEmpty)
                SizedBox(
                  width: SmartsellSpacingConstants.spacing12,
                ),
              Expanded(
                child: Text(
                  widget.settings.title ?? "",
                  style: context.theme.textTheme.heading2Dark.copyWith(
                      color: context.theme.grey900,
                      fontWeight: FontWeight.w700),
                ),
              ),
              if (widget.settings.iconButton1 != null)
                widget.settings.iconButton1!,
              // Callers decide when this icon belongs on desktop.
              // A desktop-browser check here hid the POTD download icon.
              if (widget.settings.iconButton2 != null)
                widget.settings.iconButton2!,
              if (widget.settings.iconButton2 != null)
                SizedBox(
                  width: SmartsellSpacingConstants.spacing12,
                ),
              if (widget.settings.greyButton != null)
                SharpsellButton(
                  key: widget.settings.greyButton?.positionKey,
                  label: (widget.settings.greyButton!.text) ?? '',
                  hierarchy: ButtonHierarchy.grey,
                  leftIcon: widget.settings.greyButton?.prefixIconUrl == null
                      ? widget.settings.greyButton!.prefix == null ? null : Icon(widget.settings.greyButton!.prefix!)
                      : Builder(
                        builder: (iconContext) => ConfigurableImage(
                          imageName: widget.settings.greyButton!.prefixIconUrl!,
                          width: IconTheme.of(iconContext).size,
                          height: IconTheme.of(iconContext).size,
                          filter: IconTheme.of(iconContext).color,
                        ),
                      ),
                  rightIcon: widget.settings.greyButton!.suffix == null ? null : Icon(widget.settings.greyButton!.suffix!),
                  state: widget.settings.greyButton!.onTap == null ? ButtonState.disabled : ButtonState.default_,
                  onPressed: widget.settings.greyButton!.onTap,
                ),
              if (widget.settings.textButton != null)
                Container(
                  width: 12,
                ),
              if (widget.settings.textButton != null)
                SharpsellButton(
                  key: widget.settings.textButton?.positionKey,
                  label: (widget.settings.textButton!.text) ?? '',
                  hierarchy: ButtonHierarchy.text,
                  leftIcon: widget.settings.textButton?.prefixIconUrl == null
                      ? widget.settings.textButton!.prefix == null ? null : Icon(widget.settings.textButton!.prefix!)
                      : Builder(
                        builder: (iconContext) => ConfigurableImage(
                          imageName: widget.settings.textButton!.prefixIconUrl!,
                          width: IconTheme.of(iconContext).size,
                          height: IconTheme.of(iconContext).size,
                          filter: IconTheme.of(iconContext).color,
                        ),
                      ),
                  rightIcon: widget.settings.textButton!.suffix == null ? null : Icon(widget.settings.textButton!.suffix!),
                  state: widget.settings.textButton!.onTap == null ? ButtonState.disabled : ButtonState.default_,
                  onPressed: widget.settings.textButton!.onTap,
                ),
              if (widget.settings.deprecatedFilledButton != null)
                Container(
                  width: 12,
                ),
              if (widget.settings.deprecatedFilledButton != null)
                SharpsellButton(
                  label: (widget.settings.deprecatedFilledButton!.text) ?? '',
                  hierarchy: ButtonHierarchy.deprecatedFilled,
                  leftIcon: widget.settings.deprecatedFilledButton?.prefixIconUrl == null
                      ? widget.settings.deprecatedFilledButton!.prefix == null ? null : Icon(widget.settings.deprecatedFilledButton!.prefix!)
                      : Builder(
                        builder: (iconContext) => ConfigurableImage(
                          imageName: widget.settings.deprecatedFilledButton!.prefixIconUrl!,
                          width: IconTheme.of(iconContext).size,
                          height: IconTheme.of(iconContext).size,
                          filter: IconTheme.of(iconContext).color,
                        ),
                      ),
                  rightIcon: widget.settings.deprecatedFilledButton!.suffix == null ? null : Icon(widget.settings.deprecatedFilledButton!.suffix!),
                  state: widget.settings.deprecatedFilledButton!.onTap == null ? ButtonState.disabled : ButtonState.default_,
                  onPressed: widget.settings.deprecatedFilledButton!.onTap,
                )
              else
                const SizedBox(
                  height: 40,
                ),
              if (widget.settings.filledButton != null)
                Container(
                  width: 12,
                ),
              if (widget.settings.filledButton != null)
                SharpsellButton(
                  label: (widget.settings.filledButton!.text) ?? '',
                  hierarchy: ButtonHierarchy.filled,
                  leftIcon: widget.settings.filledButton?.prefixIconUrl == null
                      ? widget.settings.filledButton!.prefix == null ? null : Icon(widget.settings.filledButton!.prefix!)
                      : Builder(
                        builder: (iconContext) => ConfigurableImage(
                          imageName: widget.settings.filledButton!.prefixIconUrl!,
                          width: IconTheme.of(iconContext).size,
                          height: IconTheme.of(iconContext).size,
                          filter: IconTheme.of(iconContext).color,
                        ),
                      ),
                  rightIcon: widget.settings.filledButton!.suffix == null ? null : Icon(widget.settings.filledButton!.suffix!),
                  state: widget.settings.filledButton!.onTap == null ? ButtonState.disabled : ButtonState.default_,
                  onPressed: widget.settings.filledButton!.onTap,
                )
              else
                const SizedBox(
                  height: 40,
                ),
            ],
          ),
          if ((widget.settings.subtopicName ?? "").isNotEmpty)
            Container(
              height: SmartsellSpacingConstants.spacing2,
            ),
          if ((widget.settings.subtopicName ?? "").isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                widget.settings.subtopicName ?? "",
                style: context.theme.textTheme.paragraph1Dark
                    .copyWith(color: context.theme.grey600),
              ),
            ),
          if ((widget.settings.desc ?? "").isNotEmpty)
            Container(
              height: 8,
            ),
          if ((widget.settings.desc ?? "").isNotEmpty)
            Container(
              constraints: BoxConstraints(
                  maxWidth: SmartsellSpacingConstants.maxWidthConstant),
              child: Text(
                widget.settings.desc ?? "",
                style: context.theme.textTheme.paragraph1Dark.copyWith(
                    fontWeight: FontWeight.w400, color: context.theme.grey600),
              ),
            ),
          if (widget.settings.isSearchVisible)
            Container(
              height: 16,
            ),
          if (widget.settings.isSearchVisible)
            AppSearchBar(
                onTextChanged: widget.settings.searchChanged,
                controller: widget.settings.searchController,
                hintText: widget.settings.searchString,
              ),
          if (widget.settings.isYourProgressVisible)
            Container(
              height: 16,
            ),
          if (widget.settings.isYourProgressVisible)
            Container(
              constraints: const BoxConstraints(maxWidth: 640),
              height: 26,
              padding: EdgeInsets.all(SmartsellSpacingConstants.spacing2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Your Progress',
                        textAlign: TextAlign.center,
                        style: context.theme.textTheme.paragraph3Dark
                            .copyWith(color: context.theme.fontColorDark),
                      ),
                    ],
                  ),
                  SizedBox(width: SmartsellSpacingConstants.spacing8),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // const SizedBox(
                              //   height: 3,
                              // ),
                              LinearPercentIndicator(
                                lineHeight: 8,
                                backgroundColor:
                                    context.theme.brandPrimaryLight.withOpacity(0.2),
                                progressColor: context.theme.brandPrimaryLight,
                                barRadius: const Radius.circular(100),
                                percent: widget.settings.passedSubtopicCount /
                                    widget.settings.totalSubtopicCount,
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                        SmartsellSpacingConstants.spacing8),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: SmartsellSpacingConstants.spacing8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${widget.settings.passedSubtopicCount}/${widget.settings.totalSubtopicCount}",
                              textAlign: TextAlign.center,
                              style: context.theme.textTheme.paragraph3Dark
                                  .copyWith(color: context.theme.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
