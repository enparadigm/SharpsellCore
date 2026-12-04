import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_html/html.dart' as html;

class GoBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? iconColor;
  final bool disableBackButton;

  const GoBackButton({
    super.key,
    this.onPressed,
    this.iconColor,
    this.disableBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    // Check if we should show the back button
    if (!Utility().shouldShowBackButton(context)) {
      // Hide back button by returning empty container
      return const SizedBox.shrink();
    }

    return IconButton(
      splashColor: context.theme.transparent,
      highlightColor: context.theme.transparent,
      onPressed: disableBackButton
          ? null
          : onPressed ??
              () {
                RouterCommands.pop(context);
              },
      icon: ConfigurableImage(
        imageName: context.theme.appIcons.iconBack.icon,
        height: 24,
        filter: disableBackButton ? context.theme.grey3 : iconColor,
        width: 24,
      ),
    );
  }
}
