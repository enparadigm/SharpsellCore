import 'package:flutter/widgets.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

import '../../common_widgets/bi_configurable_image.dart';

class BIPageFooter extends StatelessWidget {
  final String? footerImageUrl;
  final bool showBottomRightIcon;

  const BIPageFooter({
    super.key,
    required this.footerImageUrl,
    this.showBottomRightIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            color: context.theme.accentDark,
            height: SmartsellSpacingConstants.spacing4,
          ),
        ),
        if (footerImageUrl != null && footerImageUrl!.isNotEmpty)
          Align(
            alignment: Alignment.bottomRight,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 88,),
              child: BIConfigurableImage(imageUrl: footerImageUrl),
            ),
          ),
      ],
    );
  }
}
