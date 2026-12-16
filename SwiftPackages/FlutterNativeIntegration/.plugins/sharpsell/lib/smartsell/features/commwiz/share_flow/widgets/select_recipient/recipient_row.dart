import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/utils/conversation_formatters.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Single-select recipient row: initials avatar + name + phone.
///
/// When [ShareRecipient.isOptedOut], the row matches Figma opted-out
/// (grey avatar, grey name, "Opted Out" tag) and is not tappable.
class RecipientRow extends StatelessWidget {
  const RecipientRow({
    required this.recipient,
    required this.onTap,
    super.key,
  });

  final ShareRecipient recipient;
  final VoidCallback onTap;

  static const double _avatarSize = 40;
  static const double _rowHeight = 55;
  static const String _optedOutLabel = 'Opted Out';

  @override
  Widget build(BuildContext context) {
    final bool isOptedOut = recipient.isOptedOut;
    final Widget row = SizedBox(
      height: _rowHeight,
      child: Padding(
        padding: const EdgeInsets.only(left: AppSpacing.spacing16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.spacing8 + AppSpacing.spacing2,
              ),
              child: _RecipientAvatar(
                name: recipient.name,
                phoneNumber: recipient.phoneNumber,
                isOptedOut: isOptedOut,
              ),
            ),
            const SizedBox(width: AppSpacing.spacing16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: AppSpacing.spacing12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recipient.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: isOptedOut
                                ? BrandTypography.h5Mob.copyWith(
                                    color: BrandColors.grey600,
                                  )
                                : BrandTypography.h5Mob,
                          ),
                          Text(
                            recipient.displayPhoneNumber,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: BrandTypography.p1Mob.copyWith(
                              color: BrandColors.grey600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isOptedOut) ...[
                      const SizedBox(width: AppSpacing.spacing8),
                      const SimpleTag(
                        text: _optedOutLabel,
                        variant: SimpleTagVariant.neutralMedium,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (isOptedOut) return row;
    return InkWell(onTap: onTap, child: row);
  }
}

class _RecipientAvatar extends StatelessWidget {
  const _RecipientAvatar({
    required this.name,
    required this.phoneNumber,
    required this.isOptedOut,
  });

  final String name;
  final String phoneNumber;
  final bool isOptedOut;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: RecipientRow._avatarSize,
      height: RecipientRow._avatarSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isOptedOut ? BrandColors.grey200 : BrandColors.brandSecondaryLight20,
      ),
      child: Text(
        ConversationFormatters.initials(name, phoneNumber: phoneNumber),
        style: BrandTypography.p2Mob.copyWith(
          color: isOptedOut ? BrandColors.grey600 : BrandColors.brandSecondaryLight50,
        ),
      ),
    );
  }
}
