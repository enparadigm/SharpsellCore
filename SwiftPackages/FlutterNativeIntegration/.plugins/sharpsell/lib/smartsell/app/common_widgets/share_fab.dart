import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class ShareFab extends StatelessWidget {
  final VoidCallback onClick;
  final double iconHeight;
  final double iconWidth;
  final double fabHeight;
  final double fabWidth;
  final String? text;
  final bool isCopyContent;

  const ShareFab({
    Key? key,
    required this.onClick,
    this.iconHeight = 20,
    this.iconWidth = 20,
    this.fabHeight = 48,
    this.fabWidth = 48,
    this.isCopyContent = false,
    this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (context.isBrowser && context.getBreakPoint == BreakPoint.mobile) {
      return PointerInterceptor(child: getShareFab(context));
    } else {
      return getShareFab(context);
    }
  }

  Widget getShareFab(BuildContext context) {
    return SizedBox(
      height: fabHeight,
      width: fabWidth,
      child: FloatingActionButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
                Radius.circular(SmartsellSpacingConstants().s))),
        onPressed: onClick,
        backgroundColor: context.theme.brandPrimaryLight,
        child: Padding(
          padding: text == null
              ? EdgeInsets.symmetric(
                  vertical: SmartsellSpacingConstants.spacing16,
                  horizontal: SmartsellSpacingConstants.spacing12,
                )
              : EdgeInsets.all(SmartsellSpacingConstants.spacing16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isCopyContent &&
                  !SharpsellPreference().isPrivateShareEnabled())
                Icon(
                  Icons.content_copy_outlined,
                  size: iconHeight,
                  color: context.theme.white,
                )
              else
                ConfigurableImage(
                  imageName: SharpsellPreference().isPrivateShareEnabled()
                      ? context.theme.appIcons.iconShare.icon
                      : context.isDesktopBrowser
                          ? context.theme.appIcons.iconDownload.icon
                          : context.theme.appIcons.iconShare.icon,
                  height: iconHeight,
                  width: iconWidth,
                  filter: context.theme.white,
                ),
              if (text != null)
                Padding(
                  padding: EdgeInsets.only(
                      left: SmartsellSpacingConstants.spacing12),
                  child: Text(text!,
                      textScaler: TextScaler.noScaling,
                      style: context.theme.textTheme.heading3Light),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
