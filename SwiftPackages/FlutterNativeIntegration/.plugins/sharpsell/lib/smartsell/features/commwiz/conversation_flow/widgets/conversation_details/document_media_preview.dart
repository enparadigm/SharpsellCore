import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_media_placeholder.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_error_reporter.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:universal_platform/universal_platform.dart';

/// Reusable document preview card: thumbnail + file icon + title + meta.
///
/// Used by [DocumentBubble] and the template bubble's DOCUMENT header. Does
/// **not** include BubbleChrome, caption, or meta row — the caller wraps those.
class DocumentMediaPreview extends StatefulWidget {
  const DocumentMediaPreview({
    required this.title,
    required this.metaLabel,
    this.fileExtension = 'pdf',
    this.documentUrl,
    this.previewImageUrl,
    this.preview,
    this.previewHeight = 95,
    this.onOpen,
    super.key,
  });

  final String title;

  /// e.g. `66 KB • pdf`
  final String metaLabel;

  /// Extension badge on the doc icon (e.g. `pdf`).
  final String fileExtension;

  /// Remote file URL; used to open PDF viewer or download for [OpenFile].
  final String? documentUrl;

  /// Network thumbnail URL. Ignored when [preview] is provided.
  final String? previewImageUrl;

  /// Optional custom preview widget (e.g. placeholder).
  final Widget? preview;

  final double previewHeight;

  /// Optional override; when set, skips default PDF open / toast behavior.
  final VoidCallback? onOpen;

  static const double _cardRadius = 8;

  @override
  State<DocumentMediaPreview> createState() => _DocumentMediaPreviewState();
}

class _DocumentMediaPreviewState extends State<DocumentMediaPreview> {
  bool _opening = false;

  bool get _isPdf => widget.fileExtension.trim().toLowerCase() == 'pdf';

  Future<void> _handleOpen(BuildContext context) async {
    if (widget.onOpen != null) {
      widget.onOpen!();
      return;
    }

    final String? url = widget.documentUrl?.trim();
    if (url == null || url.isEmpty) {
      Toast.show(context: context, text: 'Document URL not found');
      return;
    }

    if (!_isPdf) {
      await _openExternally(context, url);
      return;
    }

    if ([BreakPoint.mobile].contains(context.getBreakPoint)) {
      RouterCommands.pushToPdfView(
        context: context,
        pdfName: widget.title,
        pdfUrl: url,
        pdfShareText: '',
        isConfidential: 'false',
        showShareButton: false,
      );
    } else {
      showDialog(
        context: context,
        useRootNavigator: true,
        builder: (_) => OrientationBuilder(
          builder: (context, _) {
            return FullScreenPopup(
              pdfUrl: url,
              pdfName: widget.title,
              pdfShareText: '',
              isPdfConfidential: false,
              isPdfPopup: true,
              heading: widget.title,
            );
          },
        ),
      );
    }
  }

  /// Downloads the presigned asset, then opens it with the system (or a
  /// browser download on web). [OpenFile] needs a local path with a real
  /// extension — S3 keys have none.
  Future<void> _openExternally(BuildContext context, String url) async {
    if (_opening) return;
    setState(() => _opening = true);
    try {
      final http.Response response = await http.get(Uri.parse(url));
      if (response.statusCode < 200 || response.statusCode >= 300 || response.bodyBytes.isEmpty) {
        reportCommwizFailure(
          'openDocument',
          Exception('HTTP ${response.statusCode}'),
          StackTrace.current,
        );
        if (context.mounted) {
          Toast.show(context: context, text: 'Could not open document');
        }
        return;
      }
      final String fileName = _safeFileName(
        title: widget.title,
        extension: widget.fileExtension,
      );
      final String mime = mimeTypeForExtension(widget.fileExtension);
      if (UniversalPlatform.isWeb) {
        await ActionIntent.downloadBytesForWeb(
          bytes: response.bodyBytes,
          fileName: fileName,
          mimeType: mime,
        );
        return;
      }
      final Directory dir = await getTemporaryDirectory();
      final File file = File('${dir.path}/$fileName');
      await file.writeAsBytes(response.bodyBytes, flush: true);
      await ActionIntent.openFile(filePath: file.path, type: mime);
    } catch (e, stackTrace) {
      reportCommwizFailure('openDocument', e, stackTrace);
      if (context.mounted) {
        Toast.show(context: context, text: 'Could not open document');
      }
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  static String _safeFileName({
    required String title,
    required String extension,
  }) {
    final String ext = extension.trim().toLowerCase();
    String raw = title.trim();
    if (raw.isEmpty) raw = 'document';
    if (ext.isNotEmpty && !raw.toLowerCase().endsWith('.$ext')) {
      raw = '$raw.$ext';
    }
    final int dot = raw.lastIndexOf('.');
    final String base = dot > 0 ? raw.substring(0, dot) : raw;
    final String suffix = dot > 0 ? raw.substring(dot) : (ext.isEmpty ? '' : '.$ext');
    final String safeBase = base.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    return '${safeBase.isEmpty ? 'document' : safeBase}$suffix';
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _handleOpen(context),
        borderRadius: BorderRadius.circular(DocumentMediaPreview._cardRadius),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minWidth: 164),
          decoration: BoxDecoration(
            color: BrandColors.black.withOpacity(0.15),
            borderRadius: BorderRadius.circular(DocumentMediaPreview._cardRadius),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.preview ??
                  (widget.previewImageUrl != null && widget.previewImageUrl!.isNotEmpty
                      ? BubbleNetworkImage(
                          url: widget.previewImageUrl!,
                          width: double.infinity,
                          height: widget.previewHeight,
                          fallback: BubbleMediaPlaceholder(height: widget.previewHeight),
                        )
                      : BubbleMediaPlaceholder(height: widget.previewHeight)),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.spacing8,
                  AppSpacing.spacing8,
                  AppSpacing.spacing8,
                  AppSpacing.spacing12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DocTypeIcon(extension: widget.fileExtension),
                    const SizedBox(width: AppSpacing.spacing8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: BrandTypography.p1Mob,
                          ),
                          SizedBox(height: AppSpacing.spacing2),
                          Text(
                            widget.metaLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: BrandTypography.p5Mob.copyWith(
                              color: BrandColors.grey600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Figma Icon doc (3004:29146): paper SVG + extension label.
class DocTypeIcon extends StatelessWidget {
  const DocTypeIcon({required this.extension, super.key});

  static const String _assetPath = 'assets/images/commwiz/doc_paper.svg';
  static const Color _extensionColor = BrandColors.error;

  final String extension;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SvgPicture.asset(
          _assetPath,
          package: 'sharpsell',
          width: 22,
          height: 27,
          fit: BoxFit.contain,
        ),
        Positioned(
          top: 9,
          left: 0,
          right: 0,
          child: Text(
            extension.toLowerCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _extensionColor,
              fontSize: 8,
              height: 1,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
