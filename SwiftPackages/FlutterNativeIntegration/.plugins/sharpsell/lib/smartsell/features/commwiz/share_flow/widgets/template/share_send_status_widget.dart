import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/share_send_view_model.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Send status overlay (uploading / preparing / fail / success).
///
/// In-progress: Figma `4446:104545`. Error: `4267:61762`.
/// Success + free-form banner: `4446:104523`.
class ShareSendStatusWidget extends StatelessWidget {
  const ShareSendStatusWidget({
    required this.phase,
    required this.progressPercent,
    required this.recipientFirstName,
    required this.showFreeFormBanner,
    required this.onClose,
    required this.onRetry,
    required this.onGoToConversation,
    this.canRetry = false,
    this.isConfigurationError = false,
    super.key,
  });

  final ShareSendPhase phase;
  final int progressPercent;
  final String recipientFirstName;
  final bool showFreeFormBanner;
  final VoidCallback onClose;
  final VoidCallback onRetry;
  final VoidCallback onGoToConversation;

  /// When false, failed states show the error illustration only (no CTA).
  final bool canRetry;

  /// HTTP 422 — show the admin/configuration copy instead of retry copy.
  final bool isConfigurationError;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: BrandColors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing16,
              vertical: AppSpacing.spacing4,
            ),
            child: Row(
              children: [
                const Expanded(child: SizedBox.shrink()),
                if (_showClose)
                  SharpsellIconButton(
                    icon: const Icon(Icons.close),
                    hierarchy: IconButtonHierarchy.standard,
                    size: IconButtonSize.default_,
                    onPressed: onClose,
                  ),
              ],
            ),
          ),
          _statusBody(),
          if (_showFooter) _footer(),
        ],
      ),
    );
  }

  bool get _showClose {
    switch (phase) {
      case ShareSendPhase.idle:
      case ShareSendPhase.uploadingMedia:
      case ShareSendPhase.preparingMessage:
        return false;
      case ShareSendPhase.success:
      case ShareSendPhase.uploadFailed:
      case ShareSendPhase.messageFailed:
        return true;
    }
  }

  bool get _showFooter {
    switch (phase) {
      case ShareSendPhase.success:
        return true;
      case ShareSendPhase.uploadFailed:
      case ShareSendPhase.messageFailed:
        return canRetry;
      case ShareSendPhase.idle:
      case ShareSendPhase.uploadingMedia:
      case ShareSendPhase.preparingMessage:
        return false;
    }
  }

  /// Shared layout: 16px section padding, 24px around the 300px cloud + copy.
  Widget _statusBody() {
    final bool isSuccess = phase == ShareSendPhase.success;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.spacing16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing16,
              vertical: AppSpacing.spacing24,
            ),
            child: Column(
              children: [
                _illustration(),
                Text(
                  _title,
                  textAlign: TextAlign.center,
                  style: BrandTypography.h3Mob.copyWith(
                    color: BrandColors.black,
                  ),
                ),
                SizedBox(
                  height: isSuccess ? AppSpacing.spacing4 : AppSpacing.spacing8,
                ),
                Text(
                  _subtitle,
                  textAlign: TextAlign.center,
                  style: BrandTypography.p1Mob.copyWith(
                    color: BrandColors.black,
                  ),
                ),
              ],
            ),
          ),
          if (isSuccess && showFreeFormBanner)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spacing12,
              ),
              child: _FreeFormBanner(recipientFirstName: recipientFirstName),
            ),
        ],
      ),
    );
  }

  Widget _illustration() {
    switch (phase) {
      case ShareSendPhase.uploadingMedia:
      case ShareSendPhase.preparingMessage:
        return SizedBox(
          height: 300,
          width: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Lottie.asset(
                'assets/animations/cloud_upload.json',
                fit: BoxFit.contain,
                repeat: true,
                package: 'sharpsell',
              ),
              TweenAnimationBuilder<double>(
                tween: Tween<double>(end: progressPercent.toDouble()),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutCubic,
                builder: (BuildContext context, double value, _) {
                  return Text(
                    '${value.toInt()}%',
                    style: BrandTypography.h3Mob.copyWith(
                      color: BrandColors.brandSecondaryDark,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      case ShareSendPhase.success:
        return Lottie.asset(
          'assets/animations/cloud_success.json',
          fit: BoxFit.contain,
          repeat: false,
          height: 300,
          width: 300,
          package: 'sharpsell',
        );
      case ShareSendPhase.uploadFailed:
      case ShareSendPhase.messageFailed:
        return Lottie.asset(
          'assets/animations/cloud_error.json',
          fit: BoxFit.contain,
          repeat: false,
          height: 300,
          width: 300,
          package: 'sharpsell',
        );
      case ShareSendPhase.idle:
        return const SizedBox.shrink();
    }
  }

  String get _title {
    switch (phase) {
      case ShareSendPhase.uploadingMedia:
        return 'Uploading media...';
      case ShareSendPhase.preparingMessage:
        return 'Preparing your message...';
      case ShareSendPhase.uploadFailed:
        return "Couldn't upload media";
      case ShareSendPhase.messageFailed:
        return "Couldn't process your request";
      case ShareSendPhase.success:
        return 'Message request received';
      case ShareSendPhase.idle:
        return '';
    }
  }

  static const String _configurationErrorSubtitle =
      'Your request to send a message to this recipient could not be '
      'completed because of a configuration error. Please contact your admin.';

  String get _subtitle {
    switch (phase) {
      case ShareSendPhase.uploadingMedia:
        return 'Please keep this screen open. Closing it, refreshing '
            'the page or going back will cancel the upload.';
      case ShareSendPhase.preparingMessage:
        return 'Please keep this screen open. Closing it, refreshing '
            'the page or going back will cancel the request.';
      case ShareSendPhase.uploadFailed:
        return isConfigurationError
            ? _configurationErrorSubtitle
            : "Your media wasn't uploaded. Check your internet "
                'and try again.';
      case ShareSendPhase.messageFailed:
        return isConfigurationError
            ? _configurationErrorSubtitle
            : "Your message couldn't be processed. Check your internet "
                'and try again.';
      case ShareSendPhase.success:
        return 'Your request has been accepted. Check the conversation '
            'for the latest delivery status.';
      case ShareSendPhase.idle:
        return '';
    }
  }

  Widget _footer() {
    final bool isSuccess = phase == ShareSendPhase.success;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: 1, color: BrandColors.grey100),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.spacing16),
          child: SizedBox(
            width: double.infinity,
            child: SharpsellButton(
              hierarchy: ButtonHierarchy.filled,
              label: isSuccess ? 'Go to this conversation' : 'Try again',
              onPressed: isSuccess ? onGoToConversation : onRetry,
            ),
          ),
        ),
      ],
    );
  }
}

/// `cloud_upload.json` has unnamed fills, so [ValueDelegate] crashes in
/// `resolveKeyPath`. Hue-rotate the baked-in blue toward
/// [BrandColors.brandSecondaryDark]; white stays white.
// ColorFilter get _uploadCloudColorFilter {
//   const double sourceHue = 200;
//   final double targetHue = HSVColor.fromColor(BrandColors.brandSecondaryDark).hue;
//   return ColorFilter.matrix(_hueRotationMatrix(targetHue - sourceHue));
// }

// List<double> _hueRotationMatrix(double degrees) {
//   final double radians = degrees * math.pi / 180;
//   final double cosA = math.cos(radians);
//   final double sinA = math.sin(radians);
//   const double lumR = 0.213;
//   const double lumG = 0.715;
//   const double lumB = 0.072;
//   return <double>[
//     lumR + cosA * (1 - lumR) - sinA * lumR,
//     lumG - cosA * lumG - sinA * lumG,
//     lumB - cosA * lumB + sinA * (1 - lumB),
//     0,
//     0,
//     lumR - cosA * lumR + sinA * 0.143,
//     lumG + cosA * (1 - lumG) + sinA * 0.140,
//     lumB - cosA * lumB - sinA * 0.283,
//     0,
//     0,
//     lumR - cosA * lumR - sinA * (1 - lumR),
//     lumG - cosA * lumG + sinA * lumG,
//     lumB + cosA * (1 - lumB) + sinA * lumB,
//     0,
//     0,
//     0,
//     0,
//     0,
//     1,
//     0,
//   ];
// }

class _FreeFormBanner extends StatelessWidget {
  const _FreeFormBanner({required this.recipientFirstName});

  final String recipientFirstName;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.spacing8),
      decoration: BoxDecoration(
        color: BrandColors.successLight,
        border: Border.all(color: BrandColors.success),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 20,
            color: BrandColors.success,
          ),
          const SizedBox(width: AppSpacing.spacing8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Reply directly is available',
                  style: BrandTypography.p2Mob.copyWith(
                    color: BrandColors.black,
                  ),
                ),
                const SizedBox(height: AppSpacing.spacing2),
                Text(
                  'You can freely message $recipientFirstName without a '
                  'template until this 24 hour window closes.',
                  style: BrandTypography.p3Mob.copyWith(
                    color: BrandColors.black,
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
