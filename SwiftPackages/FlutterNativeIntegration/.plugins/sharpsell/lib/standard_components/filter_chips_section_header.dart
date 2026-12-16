import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/sharpsell_icon_button.dart';

class StandardFilterChips extends StatefulWidget {
  String? listHeading;
  List<String>? listItems;
  String? selected;
  Function(int)? sectionClicked;
  bool shouldAddLeftPadding;
  final bool showBottomDivider;

  /// When `true`, omits the built-in section padding so chips align with a
  /// parent that already applies horizontal inset (e.g. Agenda screen).
  final bool trimSectionPadding;

  StandardFilterChips({
    Key? key,
    this.listHeading,
    this.selected,
    this.listItems,
    this.sectionClicked,
    this.shouldAddLeftPadding = false,
    this.showBottomDivider = true,
    this.trimSectionPadding = false,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return StandardFilterChipsState();
  }
}

class StandardFilterChipsState extends State<StandardFilterChips> {
  ScrollController controller = ScrollController();
  bool isStart = true;
  bool isEnd = true;

  /// Attached to the currently selected chip so it can be scrolled into view
  /// (e.g. when landing via a deeplink that selects an off-screen chip).
  final GlobalKey _selectedChipKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _ensureSelectedChipVisible());
  }

  @override
  void didUpdateWidget(covariant StandardFilterChips oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The selection or the chip list itself can change after the first build
    // (e.g. pipeline config loads asynchronously on a deeplink landing), so
    // re-evaluate scrolling whenever either changes.
    if (oldWidget.selected != widget.selected ||
        !listEquals(oldWidget.listItems, widget.listItems)) {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _ensureSelectedChipVisible());
    }
  }

  /// Scrolls the selected chip into view (centered) only when it isn't already
  /// fully visible — so a deeplinked off-screen chip is revealed, while tapping
  /// an already-visible chip doesn't cause the bar to jump.
  ///
  /// No-op until the selected chip has been laid out (a large [cacheExtent]
  /// keeps realistic chip counts built so this resolves on the next frame).
  void _ensureSelectedChipVisible() {
    if (!mounted || !controller.hasClients) return;
    final items = widget.listItems;
    if (items == null) return;
    final index = items.indexWhere((e) => e == widget.selected);
    if (index < 0) return;
    final chipContext = _selectedChipKey.currentContext;
    if (chipContext == null) return;
    final chipBox = chipContext.findRenderObject() as RenderBox?;
    final viewportBox =
        Scrollable.of(chipContext).context.findRenderObject() as RenderBox?;
    if (chipBox == null || viewportBox == null) return;
    final chipStart =
        chipBox.localToGlobal(Offset.zero, ancestor: viewportBox).dx;
    final chipEnd = chipStart + chipBox.size.width;
    final isFullyVisible = chipStart >= 0 && chipEnd <= viewportBox.size.width;
    if (isFullyVisible) return;
    Scrollable.ensureVisible(
      chipContext,
      alignment: 0.5,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollListener() {
    try {
      if (controller.offset >= controller.position.maxScrollExtent && !controller.position.outOfRange) {
        setState(() {
          isEnd = true;
        });
      } else {
        setState(() {
          isEnd = false;
        });
      }
      if (controller.offset <= controller.position.minScrollExtent && !controller.position.outOfRange) {
        setState(() {
          isStart = true;
        });
      } else {
        setState(() {
          isStart = false;
        });
      }
    } catch (e) {
      print("controller not attached $e");
    }
  }

  Widget _buildListView() {
    return ListView.separated(
      padding: widget.shouldAddLeftPadding ? EdgeInsets.only(left: SmartsellSpacingConstants.spacing24) : null,
      controller: controller,
      scrollDirection: Axis.horizontal,
      // Keep off-screen chips built so a deeplinked selection can be scrolled
      // into view via [Scrollable.ensureVisible] (which needs the chip laid out).
      cacheExtent: 3000,
      itemCount: widget.listItems!.length,
      separatorBuilder: (context, index) {
        return SizedBox(width: SmartsellSpacingConstants.spacing8);
      },
      itemBuilder: (context, index) {
        final bool isSelected = widget.listItems![index] == widget.selected;
        // TODO (Garvit): Replace this with CommonButton
        final Widget chip = LegacyChipComponent(
          key: const ValueKey('sectionClicked'),
          onPressed: () {
            widget.sectionClicked!(index);
          },
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing16),
          elevation: 0,
          primary: isSelected ? context.theme.brandSecondaryLight : context.theme.white,
          onPrimary: context.theme.brandSecondaryLight.withOpacity(0.1),
          side: BorderSide(color: context.theme.brandSecondaryLight),
          radius: 16,
          text: widget.listItems![index],
          textStyle: isSelected
              ? context.theme.textTheme.heading3Light
              : context.theme.textTheme.heading4Dark.copyWith(color: context.theme.brandSecondaryLight),
        );
        // Tag the selected chip so [_ensureSelectedChipVisible] can scroll to it.
        return isSelected
            ? KeyedSubtree(key: _selectedChipKey, child: chip)
            : chip;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration.zero, () {
      if ((widget.listItems ?? []).isNotEmpty) {
        _scrollListener();
      }
    });

    final isCompactMobile = [BreakPoint.mobile, BreakPoint.tabletPortrait]
        .contains(context.getBreakPoint);
    final chipRowHeight = 32.0;
    final double sectionHeight = widget.trimSectionPadding
        ? chipRowHeight
        : isCompactMobile
            ? ((widget.listHeading ?? '').isNotEmpty ? 72.0 : 48.0)
            : 48.0;

    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              height: sectionHeight,
              child: Padding(
                padding: widget.trimSectionPadding
                    ? EdgeInsets.zero
                    : context.getBreakPoint != BreakPoint.mobile
                        ? EdgeInsets.symmetric(
                            horizontal: SmartsellSpacingConstants.spacing16,
                            vertical: SmartsellSpacingConstants.spacing8,
                          )
                        : EdgeInsets.only(
                            top: SmartsellSpacingConstants.spacing8,
                            bottom: SmartsellSpacingConstants.spacing8,
                            right: SmartsellSpacingConstants.spacing8,
                          ),
                child: [BreakPoint.mobile, BreakPoint.tabletPortrait].contains(context.getBreakPoint)
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if ((widget.listHeading ?? "").isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(left: SmartsellSpacingConstants.spacing24),
                              child: Text(
                                widget.listHeading!,
                                style: context.theme.textTheme.paragraph3Dark,
                              ),
                            ),
                          if ((widget.listHeading ?? "").isNotEmpty)
                            SizedBox(height: SmartsellSpacingConstants.spacing8),
                          if ((widget.listItems ?? []).isNotEmpty)
                            SizedBox(
                              height: 32,
                              child: _buildListView(),
                            ),
                        ],
                      )
                    : Row(
                        children: [
                          if ((widget.listHeading ?? "").isNotEmpty)
                            Text(
                              widget.listHeading!,
                              style: context.theme.textTheme.paragraph3Dark,
                            ),
                          if ((widget.listHeading ?? "").isNotEmpty)
                            SizedBox(width: SmartsellSpacingConstants.spacing8),
                          if ((widget.listItems ?? []).isNotEmpty) Expanded(child: _buildListView()),
                        ],
                      ),
              ),
            ),
            if (!isStart && context.getBreakPoint != BreakPoint.mobile)
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  alignment: Alignment.centerLeft,
                  height: sectionHeight,
                  width: 154,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      colors: [context.theme.white, context.theme.white.withOpacity(0)],
                    ),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                      ),
                    ),
                  ),
                  // padding: const EdgeInsets.only(left: 12),
                  child: SharpsellIconButton(
                    onButtonPressed: () => controller.animateTo(
                      controller.offset - 200,
                      duration: const Duration(
                        milliseconds: 500,
                      ),
                      curve: Curves.easeInOut,
                    ),
                    icon: Icons.chevron_left_outlined,
                  ),
                ),
              ),
            if (!isEnd && context.getBreakPoint != BreakPoint.mobile)
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  alignment: Alignment.centerRight,
                  height: sectionHeight,
                  width: 154,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      colors: [context.theme.white, context.theme.white.withOpacity(0)],
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                    ),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                      ),
                    ),
                  ),
                  // padding: const EdgeInsets.only(right: 12),
                  child: SharpsellIconButton(
                    onButtonPressed: () => controller.animateTo(
                      controller.offset + 200,
                      duration: const Duration(
                        milliseconds: 500,
                      ),
                      curve: Curves.easeInOut,
                    ),
                    icon: Icons.chevron_right_outlined,
                  ),
                ),
              ),
          ],
        ),
        if (widget.showBottomDivider && context.getBreakPoint != BreakPoint.mobile)
          Container(
            height: 1,
            color: context.theme.darkGrey2,
          ),
      ],
    );
  }
}
