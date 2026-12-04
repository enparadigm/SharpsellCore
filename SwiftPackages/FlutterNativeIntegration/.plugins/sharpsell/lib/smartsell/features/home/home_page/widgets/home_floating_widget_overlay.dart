import 'package:flutter/material.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

class HomeFloatingWidgetOverlay extends StatelessWidget {
  const HomeFloatingWidgetOverlay({
    required this.layout,
    required this.child,
    this.onFloatingTap,
    super.key,
  });
  final NewHomeScreenLayout layout;
  final Widget child;
  final Future<void> Function(HomeScreenFloatingWidget floatingWidget)?
      onFloatingTap;

  @override
  Widget build(BuildContext context) {
    final HomeScreenFloatingWidget? floatingWidget = layout.floatingWidget;
    if (floatingWidget == null) {
      return child;
    }
    return Stack(
      children: <Widget>[
        Positioned.fill(child: child),
        Positioned(
          bottom: _floatingWidgetBottomOffset(context),
          right: _floatingWidgetRightOffset(context),
          child: _buildFloatingWidget(context, floatingWidget),
        ),
      ],
    );
  }

  double _floatingWidgetBottomOffset(BuildContext context) {
    final bool isMobileOrTablet = context.getBreakPoint == BreakPoint.mobile ||
        context.getBreakPoint == BreakPoint.tabletPortrait;
    if (!isMobileOrTablet) {
      return 24;
    }
    return layout.tabs.length == 1 ? 12 : 74;
  }

  double _floatingWidgetRightOffset(BuildContext context) {
    final bool isMobileOrTablet = context.getBreakPoint == BreakPoint.mobile ||
        context.getBreakPoint == BreakPoint.tabletPortrait;
    return isMobileOrTablet ? 12 : 24;
  }

  Widget _buildFloatingWidget(
    BuildContext context,
    HomeScreenFloatingWidget floatingWidget,
  ) {
    final bool hasTitle = floatingWidget.title?.trim().isNotEmpty ?? false;
    final bool hasIcon = floatingWidget.iconUrl?.trim().isNotEmpty ?? false;
    final Color fontColor = BackgroundHelper.getColor(
      floatingWidget.fontColor,
      context,
    );
    final Decoration? iconDecoration = BackgroundHelper.getDecoration(
      floatingWidget.background ?? "transparent",
      context,
    )?.copyWith(
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: context.theme.black.withValues(alpha: 0.16),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
      borderRadius: BorderRadius.circular(12),
    );
    Widget iconWidget = const SizedBox.shrink();
    if (hasIcon) {
      iconWidget = Container(
        height: 56,
        width: 56,
        decoration: iconDecoration,
        child: Padding(
          padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
          child: CachedImage(
            height: 24,
            width: 24,
            imageUrl: floatingWidget.iconUrl!,
            fit: BoxFit.cover,
            cacheManager: FileStore.contentCache,
          ),
        ),
      );
      if (onFloatingTap != null) {
        iconWidget = InkWell(
          onTap: () => onFloatingTap!(floatingWidget),
          child: iconWidget,
        );
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        if (hasTitle)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants.spacing4,
              vertical: SmartsellSpacingConstants.spacing4,
            ),
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              color: fontColor.withValues(alpha: 0.7),
            ),
            child: Text(
              floatingWidget.title!.trim(),
              maxLines: 1,
              style: context.theme.textTheme.heading5Dark.withColor(fontColor),
            ),
          ),
        if (hasTitle) SizedBox(width: SmartsellSpacingConstants.spacing8),
        iconWidget,
      ],
    );
  }
}
