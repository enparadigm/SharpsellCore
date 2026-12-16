import 'dart:typed_data';

import 'package:sharpsell_design_library/app/app.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/crop_image.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_image_picker_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_platform/universal_platform.dart';

/// Callback that uploads raw file bytes and returns the resulting URL on
/// success, or `null` on failure.
typedef FileUploadHandler = Future<String?> Function(
  String fileName,
  Uint8List fileBytes,
);

/// Metadata for a file that has been uploaded (or mock-uploaded).
class UploadedFileInfo {
  final String name;

  /// File size in bytes.
  final int size;
  final String url;

  const UploadedFileInfo({
    required this.name,
    required this.size,
    required this.url,
  });

  /// Parses a raw config value into a list of [UploadedFileInfo].
  ///
  /// Accepts a `List` of entries, or a single `Map` (auto-wrapped into a
  /// one-element list) to tolerate older payloads. Each entry must be a
  /// `Map` with:
  /// - `url` (String) — required; entries without a non-empty URL are skipped.
  /// - `file_name` (String) — falls back to `name` if not present.
  /// - `file_size` (int, **bytes**) — falls back to `size` if not present.
  ///
  /// Returns an empty list when [value] cannot be parsed.
  static List<UploadedFileInfo> parseList(dynamic value) {
    final List entries;
    if (value is List) {
      entries = value;
    } else {
      return const <UploadedFileInfo>[];
    }

    final result = <UploadedFileInfo>[];
    for (final entry in entries) {
      final url = entry['url']?.toString() ?? '';
      if (url.isEmpty) continue;
      final name =
          (entry['file_name'] ?? entry['name'])?.toString() ?? '';
      final rawSize = entry['file_size'] ?? entry['size'];
      final size = rawSize is num
          ? rawSize.toInt()
          : int.tryParse(rawSize?.toString() ?? '') ?? 0;
      result.add(UploadedFileInfo(name: name, size: size, url: url));
    }
    return result;
  }
}

class _PickedFileData {
  final String name;
  final int size;
  final Future<Uint8List> Function() readBytes;

  const _PickedFileData({
    required this.name,
    required this.size,
    required this.readBytes,
  });
}

/// A reusable file upload widget that handles both single and multi-file
/// scenarios. Manages picking, validation, uploading progress, and file
/// list display internally. Reports uploaded file URLs to the parent via
/// [onChanged].
///
/// Matches the Figma design with:
/// - Outer grey container with label + counter
/// - White bordered "Click to upload" trigger
/// - Uploading progress card with LinearProgressIndicator
/// - Selected file rows with name, size, and clear button
class FileUploadWidget extends StatefulWidget {
  /// Label text shown in the header row.
  final String label;

  /// Whether the field is required (shows * after label).
  final bool isRequired;

  /// Maximum number of files allowed. 1 = single file, >1 = multi.
  final int maxFiles;

  /// Allowed file extensions (without dots). Null = all types.
  final List<String>? supportedFormats;

  /// Maximum file size in MB per file. Null = no limit.
  final int? maxFileSizeMB;

  /// Called whenever the list of uploaded file URLs changes.
  final ValueChanged<List<String>> onChanged;

  /// Strategy for uploading file bytes. Returns the CDN URL on success,
  /// `null` on failure.
  final FileUploadHandler uploadFile;

  /// Called when an upload starts (`true`) or finishes (`false`).
  final ValueChanged<bool>? onUploadingChanged;

  /// Called before opening the file picker. Return `false` to abort.
  final bool Function()? onBeforePick;

  /// Called when the pick/upload flow ends without an active upload.
  final VoidCallback? onPickFlowEnded;

  /// Whether the widget is interactive. When `false`, the upload trigger
  /// is disabled and each file row hides its remove (X) button.
  final bool enabled;

  /// Files to seed the widget with (e.g. pre-uploaded server files).
  /// Rendered immediately as file rows on first build. The trigger will
  /// be disabled automatically if the seeded count reaches [maxFiles].
  final List<UploadedFileInfo>? initialFiles;

  const FileUploadWidget({
    required this.label,
    required this.onChanged,
    required this.uploadFile,
    super.key,
    this.isRequired = false,
    this.maxFiles = 1,
    this.supportedFormats,
    this.maxFileSizeMB,
    this.onUploadingChanged,
    this.onBeforePick,
    this.onPickFlowEnded,
    this.enabled = true,
    this.initialFiles,
  });

  @override
  State<FileUploadWidget> createState() => _FileUploadWidgetState();
}

class _FileUploadWidgetState extends State<FileUploadWidget> {
  static const _imageExtensions = {
    'jpg', 'jpeg', 'png', 'heic', 'heif', 'gif', 'bmp', 'webp',
  };

  static const _videoExtensions = {
    'mp4', 'mov',
  };

  final List<UploadedFileInfo> _files = [];
  bool _isUploading = false;
  int _currentUploadIndex = 0;
  int _totalUploadCount = 0;

  @override
  void initState() {
    super.initState();
    final seed = widget.initialFiles;
    if (seed != null && seed.isNotEmpty) {
      _files.addAll(seed.take(widget.maxFiles));
    }
  }

  bool get _canPickMore =>
      widget.enabled &&
      !_isUploading &&
      _files.length < widget.maxFiles;

  bool get _hasMediaFormats {
    final formats = widget.supportedFormats;
    if (formats == null) return false;
    return formats.any(
      (format) =>
          _imageExtensions.contains(format.toLowerCase()) ||
          _videoExtensions.contains(format.toLowerCase()),
    );
  }

  bool get _hasOnlyVideoFormats {
    final formats = widget.supportedFormats;
    if (formats == null || formats.isEmpty) return false;
    return formats.every(
      (format) => _videoExtensions.contains(format.toLowerCase()),
    );
  }

  String get _formatDescription {
    final formats = widget.supportedFormats;
    if (formats != null && formats.isNotEmpty) {
      final formatted = formats.join(', ');
      final sizePart = widget.maxFileSizeMB != null
          ? '. Max ${widget.maxFileSizeMB} MB'
          : '';
      return '$formatted formats$sizePart';
    }
    if (widget.maxFileSizeMB != null) {
      return 'All file types. Max ${widget.maxFileSizeMB} MB';
    }
    return 'All file types supported';
  }

  void _notifyParent() {
    widget.onChanged(_files.map((file) => file.url).toList());
  }

  void _setUploading(bool value) {
    if (_isUploading == value) return;
    _isUploading = value;
    widget.onUploadingChanged?.call(value);
    if (!value) {
      widget.onPickFlowEnded?.call();
    }
  }

  @override
  void dispose() {
    if (_isUploading) {
      widget.onUploadingChanged?.call(false);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.spacing12),
      decoration: BoxDecoration(
        color: BrandColors.grey100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeaderRow(),
          SizedBox(height: AppSpacing.spacing4),
          _buildUploadTrigger(context),
          if (_isUploading) ...[
            SizedBox(height: AppSpacing.spacing8),
            _buildUploadingCard(),
          ],
          if (_files.isNotEmpty && !_isUploading) ...[
            SizedBox(height: AppSpacing.spacing8),
            ..._files.asMap().entries.map(
                  (entry) => Padding(
                    padding: EdgeInsets.only(
                      bottom: entry.key < _files.length - 1
                          ? AppSpacing.spacing8
                          : 0,
                    ),
                    child: _FileRow(
                      file: entry.value,
                      canRemove: widget.enabled,
                      onRemove: () => _removeFile(entry.key),
                    ),
                  ),
                ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey600),
                  softWrap: true,
                ),
              ),
              if (widget.isRequired)
                Padding(
                  padding: EdgeInsets.only(left: AppSpacing.spacing2),
                  child: Text(
                    '*',
                    style: BrandTypography.p2Mob.copyWith(color: BrandColors.errorDark),
                  ),
                ),
            ],
          ),
        ),
        Text(
          '${_files.length}/${widget.maxFiles} file(s) added',
          style: BrandTypography.p3Mob.copyWith(color: BrandColors.grey600),
        ),
      ],
    );
  }

  Widget _buildUploadTrigger(BuildContext context) {
    final isDisabled = !_canPickMore;

    return InkWell(
      borderRadius: BorderRadius.circular(AppSpacing.spacing8),
      onTap: isDisabled
          ? null
          : () => _hasMediaFormats && !UniversalPlatform.isWeb
              ? _showMediaSourceSheet(context)
              : _pickFiles(context),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.spacing8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.spacing8),
          border: Border.all(color: BrandColors.grey200),
          color: BrandColors.white,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isDisabled ? BrandColors.grey100 : BrandColors.brandPrimaryLight10,
              child: Icon(
                Icons.add_circle_outline,
                color: isDisabled ? BrandColors.grey400 : BrandColors.brandPrimaryLight,
                size: 20,
              ),
            ),
            SizedBox(width: AppSpacing.spacing8),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Click to upload',
                    style: BrandTypography.h5Mob.copyWith(
                      color: isDisabled ? BrandColors.grey400 : BrandColors.brandPrimaryLight,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: AppSpacing.spacing4),
                  Text(
                    _formatDescription,
                    style: BrandTypography.p3Mob.copyWith(
                      color: BrandColors.grey600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadingCard() {
    final progress = _totalUploadCount > 0
        ? _currentUploadIndex / _totalUploadCount
        : 0.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.spacing12),
      decoration: BoxDecoration(
        color: BrandColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.spacing8),
      ),
      child: Column(
        children: [
          Text(
            'We are uploading your file(s) now. This will just take a moment \u2014 please stay on the screen',
            textAlign: TextAlign.center,
            style: BrandTypography.p3Mob,
          ),
          SizedBox(height: AppSpacing.spacing12),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing12,
              vertical: AppSpacing.spacing8,
            ),
            decoration: BoxDecoration(
              color: BrandColors.white,
              borderRadius: BorderRadius.circular(AppSpacing.spacing8),
              border: Border.all(color: BrandColors.grey200),
            ),
            child: Row(
              children: [
                Text(
                  'Uploading',
                  style:
                      BrandTypography.p5Mob,
                ),
                SizedBox(width: AppSpacing.spacing8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: BrandColors.grey200,
                      valueColor: AlwaysStoppedAnimation<Color>(BrandColors.brandSecondaryLight),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.spacing12),
                Text(
                  '$_currentUploadIndex / $_totalUploadCount files',
                  style:
                      BrandTypography.p3Mob,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showMediaSourceSheet(BuildContext context) {

    if ([BreakPoint.mobile, BreakPoint.tabletPortrait]
        .contains(context.getBreakPoint)) {
      showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        builder: (_) => buildSheet(isForDialog: false,parentContext: context),
      );
    } else {
      showDialog(
        context: context,
        useRootNavigator: false,
        builder: (_) => Dialog(
          insetPadding:
              EdgeInsets.all(SmartsellSpacingConstants.spacing16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: SizedBox(
            width: 480,
            child: buildSheet(isForDialog: true,parentContext: context),
          ),
        ),
      );
    }
  }

  Widget buildSheet({required bool isForDialog, required BuildContext parentContext}) {
    return SharpsellDynamicSheet(
      headerSettings: ModalHeaderSettings(
        heading: 'Select source',
        showCloseButton: true,
      ),
      footerSettings: ModalFooterSettings(),
      isForDialog: isForDialog,
      isDividedEnabled: true,
      isPaddingRequired: false,
      child: _MediaSourceOptions(
        showCamera: !_hasOnlyVideoFormats,
        onGallery: () {
          RouterCommands.pop(parentContext);
          _pickMediaFromGallery(parentContext);
        },
        onCamera: () {
          RouterCommands.pop(parentContext);
          _pickImageFromCamera(parentContext);
        },
        onFiles: () {
          RouterCommands.pop(parentContext);
          _pickFiles(parentContext);
        },
      ),
    );
  }

  Future<void> _pickMediaFromGallery(BuildContext context) async {
    if (widget.onBeforePick != null && !widget.onBeforePick!()) return;

    final remaining = widget.maxFiles - _files.length;
    if (remaining <= 0) {
      widget.onPickFlowEnded?.call();
      return;
    }

    try {
    final pref = SharpsellPreference();

    if (UniversalPlatform.isIOS) {
      final status = await Permission.photos.status;
      if (status.isGranted || status.isLimited) {
        await _openGalleryMultiSelect(context, remaining);
      } else if (!pref.isGalleryDisclosureShown) {
        await UserPermissionDialog.requestGalleryPermission(
          context: context,
          onImageSelected: (file) async {
            if (file != null && mounted) {
              await _processAndUploadXFile(file, context);
            }
          },
          onPermissionAllowedFromDisclaimer: () {
            _openGalleryMultiSelect(context, remaining);
          }
        );
      } else {
        final requestedStatus = await Permission.photos.request();
        if (requestedStatus.isGranted || requestedStatus.isLimited) {
          await _openGalleryMultiSelect(context, remaining);
        } else {
          if (!context.mounted) return;
          UserPermissionDialog.showOpenSettingsDialog(
            context: context,
            permissionType: PermissionType.gallery,
            onClickOpenSettingsButton: () => openAppSettings(),
            onClickNotNowButton: () {},
          );
        }
      }
    } else if (UniversalPlatform.isAndroid) {
      if (!pref.isGalleryDisclosureShown) {
        await UserPermissionDialog.requestGalleryPermission(
          context: context,
          onImageSelected: (file) async {
            if (file != null && mounted) {
              await _processAndUploadXFile(file, context);
            }
          },
          onPermissionAllowedFromDisclaimer: ()=>_openGalleryMultiSelect(context, remaining)
        );
      } else {
        await _openGalleryMultiSelect(context, remaining);
      }
    } else {
      await _openGalleryMultiSelect(context, remaining);
    }
    } finally {
      if (!_isUploading) {
        widget.onPickFlowEnded?.call();
      }
    }
  }

  Future<void> _validateAndUploadFiles(
    BuildContext context,
    List<_PickedFileData> files,
  ) async {
    final formats = widget.supportedFormats;
    final maxSizeMB = widget.maxFileSizeMB;

    final validFiles = <_PickedFileData>[];
    bool hasUnsupportedFormat = false;
    bool hasOversizedFile = false;

    final formatsLowerCase = formats != null ? formats.map((e) => e.toLowerCase()).toList() : null;

    for (final file in files) {
      if (formats != null && formats.isNotEmpty) {
        final fileExtension = file.name.split('.').last.toLowerCase();
        if (!formatsLowerCase!.contains(fileExtension)) {
          hasUnsupportedFormat = true;
          continue;
        }
      }
      if (maxSizeMB != null && file.size / (1024 * 1024) > maxSizeMB) {
        hasOversizedFile = true;
        continue;
      }
      validFiles.add(file);
    }

    if (!mounted) return;

    if (hasUnsupportedFormat && context.mounted) {
      final formatList =
          formats!.map((format) => format.toUpperCase()).join(', ');
      ToastNew.show(
        context: context,
        title: 'One or more files have unsupported format',
        message: 'Upload files in $formatList format.',
        type: ToastType.error,
      );
    }

    if (hasOversizedFile && context.mounted) {
      ToastNew.show(
        context: context,
        title: 'One or more files are too large',
        message: 'Upload files smaller than $maxSizeMB MB.',
        type: ToastType.error,
      );
    }

    if (validFiles.isEmpty) return;

    setState(() {
      _setUploading(true);
      _currentUploadIndex = 0;
      _totalUploadCount = validFiles.length;
    });

    final uploaded = <UploadedFileInfo>[];
    for (int i = 0; i < validFiles.length; i++) {
      if (!mounted) return;
      setState(() => _currentUploadIndex = i + 1);

      final fileBytes = await validFiles[i].readBytes();
      final url = await widget.uploadFile(validFiles[i].name, fileBytes);
      if (url != null) {
        uploaded.add(UploadedFileInfo(
          name: validFiles[i].name,
          size: validFiles[i].size,
          url: url,
        ));
      }
    }

    if (!mounted) return;

    if (uploaded.length < validFiles.length && context.mounted) {
      ToastNew.show(
        context: context,
        title: 'Upload failed',
        message: 'Check your connection and try again.',
        type: ToastType.error,
      );
    }

    setState(() {
      _setUploading(false);
      _files.addAll(uploaded);
    });

    if (uploaded.isNotEmpty) _notifyParent();
  }

  Future<void> _openGalleryMultiSelect(BuildContext context, int limit) async {
    try {
      configureAndroidImagePickerToUseAndroidPhototPicker();
      final picker = ImagePicker();
      final List<XFile> selectedFiles;

      if(limit == 1){
        XFile? file = await picker.pickMedia();
        selectedFiles = file != null ? [file] : [];
      } else{
        selectedFiles = await picker.pickMultipleMedia(limit: limit);
      }

      if (selectedFiles.isEmpty || !mounted) return;

      final filesToProcess = selectedFiles.take(limit).toList();
      final pickedFiles = <_PickedFileData>[];
      for (final xFile in filesToProcess) {
        final fileSize = await xFile.length();
        pickedFiles.add(_PickedFileData(
          name: xFile.name,
          size: fileSize,
          readBytes: () => xFile.readAsBytes(),
        ));
      }

      if (!mounted) return;
      await _validateAndUploadFiles(context, pickedFiles);
    } catch (e, stackTrace) {
      Log.e('Sharpsell - LMS: FileUploadWidget._openGalleryMultiSelect failed', e, stackTrace);
      await SentryService().captureException(
        e,
        stackTrace: stackTrace,
        tag: FeatureTag.lms,
        extra: {'label': widget.label, 'maxFiles': widget.maxFiles},
      );
    }
  }

  Future<void> _pickImageFromCamera(BuildContext context) async {
    if (widget.onBeforePick != null && !widget.onBeforePick!()) return;

    try {
      await SharpsellImagePickerHelper().getImageFromCamera(
        context,
        SharpsellPreference().getSignature(),
        onImageSelected: (file) async {
          final croppedFile = await CropImage.crop(imagePath: file.path,isFreeCrop: true);
          if (croppedFile != null) {
            final xFile = XFile(croppedFile.path);
            if (mounted) await _processAndUploadXFile(xFile, context);
          }
        },
      );
    } catch (e, stackTrace) {
      Log.e('Sharpsell - LMS: FileUploadWidget._pickImageFromCamera failed', e, stackTrace);
      await SentryService().captureException(
        e,
        stackTrace: stackTrace,
        tag: FeatureTag.lms,
        extra: {'label': widget.label, 'maxFiles': widget.maxFiles},
      );
    } finally {
      if (!_isUploading) {
        widget.onPickFlowEnded?.call();
      }
    }
  }

  Future<void> _processAndUploadXFile(
      XFile xFile, BuildContext context) async {
    if (!mounted) return;
    final remaining = widget.maxFiles - _files.length;
    if (remaining <= 0) return;

    final formats = widget.supportedFormats;
    if (formats != null && formats.isNotEmpty) {
      final fileExtension = xFile.name.split('.').last.toLowerCase();
      if (!formats.any((format) => format.toLowerCase() == fileExtension)) {
        if (!context.mounted) return;
        final formatList =
            formats.map((format) => format.toUpperCase()).join(', ');
        ToastNew.show(
          context: context,
          title: 'One or more files have unsupported format',
          message: 'Upload files in $formatList format.',
          type: ToastType.error,
        );
        return;
      }
    }

    final maxSizeMB = widget.maxFileSizeMB;
    final fileSize = await xFile.length();
    if (maxSizeMB != null && fileSize / (1024 * 1024) > maxSizeMB) {
      if (!context.mounted) return;
      ToastNew.show(
        context: context,
        title: 'One or more files are too large',
        message: 'Upload files smaller than $maxSizeMB MB.',
        type: ToastType.error,
      );
      return;
    }

    setState(() {
      _setUploading(true);
      _currentUploadIndex = 0;
      _totalUploadCount = 1;
    });

    final Uint8List fileBytes = await xFile.readAsBytes();
    setState(() => _currentUploadIndex = 1);
    final url = await widget.uploadFile(xFile.name, fileBytes);

    if (!mounted) return;

    if (url != null) {
      setState(() {
        _setUploading(false);
        _files.add(UploadedFileInfo(
          name: xFile.name,
          size: fileBytes.length,
          url: url,
        ));
      });
      _notifyParent();
    } else {
      setState(() => _setUploading(false));
      if (context.mounted) {
        ToastNew.show(
          context: context,
          title: 'Upload failed',
          message: 'Check your connection and try again.',
          type: ToastType.error,
        );
      }
    }
  }

  void _removeFile(int index) {
    setState(() => _files.removeAt(index));
    _notifyParent();
  }

  Future<void> _pickFiles(BuildContext context) async {
    if (widget.onBeforePick != null && !widget.onBeforePick!()) return;

    final formats = widget.supportedFormats;
    final useCustomType = formats != null && formats.isNotEmpty;
    final remaining = widget.maxFiles - _files.length;

    try {
      final List<PlatformFile> filesToUpload = remaining > 1
          ? await FilePicker.pickFiles(
              type: useCustomType ? FileType.custom : FileType.any,
              allowedExtensions: useCustomType ? formats : null,
            )
          : await FilePicker.pickFile(
              type: useCustomType ? FileType.custom : FileType.any,
              allowedExtensions: useCustomType ? formats : null,
            ).then((file) => file == null ? <PlatformFile>[] : [file]);

      if (filesToUpload.isEmpty) {
        widget.onPickFlowEnded?.call();
        return;
      }
      if (filesToUpload.length > remaining) {
        if (context.mounted) {
          ToastNew.show(
            context: context,
            title: 'Too many files selected',
            message: 'Upload up to ${widget.maxFiles} files at a time.',
            type: ToastType.error,
          );
        }
        widget.onPickFlowEnded?.call();
        return;
      }

      final pickedFiles = <_PickedFileData>[];
      for (final file in filesToUpload) {
        final size = file.lengthSync() ?? await file.length() ?? 0;
        pickedFiles.add(_PickedFileData(
          name: file.name,
          size: size,
          readBytes: () => file.readAsBytes(),
        ));
      }

      await _validateAndUploadFiles(context, pickedFiles);
    } catch (e, stackTrace) {
      Log.e('Sharpsell - LMS: FileUploadWidget._pickFiles failed', e, stackTrace);
      await SentryService().captureException(
        e,
        stackTrace: stackTrace,
        tag: FeatureTag.lms,
        extra: {'label': widget.label, 'maxFiles': widget.maxFiles},
      );
    } finally {
      if (!_isUploading) {
        widget.onPickFlowEnded?.call();
      }
    }
  }

  void configureAndroidImagePickerToUseAndroidPhototPicker() {
    try{
      if (!UniversalPlatform.isAndroid) {
        return;
      }
      final ImagePickerPlatform implementation = ImagePickerPlatform.instance;
      if (implementation is ImagePickerAndroid) {
        implementation.useAndroidPhotoPicker = true;
      }
    } catch(e,stackTrace){
      Log.e('Sharpsell: Failed to configureSharpsellAndroidImagePicker', e, stackTrace);
      SentryService().captureException(
        e,
        stackTrace: stackTrace,
      );
    }
  }
}

/// A single file row showing name, size, and an optional clear button.
///
/// When [canRemove] is `false`, the remove (X) icon is hidden so the row is
/// read-only.
class _FileRow extends StatelessWidget {
  final UploadedFileInfo file;
  final VoidCallback onRemove;
  final bool canRemove;

  const _FileRow({
    required this.file,
    required this.onRemove,
    this.canRemove = true,
  });

  String get _fileSize {
    final mb = file.size / (1024 * 1024);
    if (mb >= 1) return '${mb.toStringAsFixed(1)} MB';
    final kb = file.size / 1024;
    return '${kb.toStringAsFixed(0)} KB';
  }

  @override
  Widget build(BuildContext context) {
    // When read-only, swap file icon, name, and size to grey3 to match the
    // disabled palette used by the other field types.
    final Color fileIconColor = canRemove ? BrandColors.grey600 : BrandColors.grey400;
    final Color nameColor = canRemove ? BrandColors.black : BrandColors.grey400;
    final Color sizeColor = canRemove ? BrandColors.grey600 : BrandColors.grey400;

    return Container(
      decoration: BoxDecoration(
        color: BrandColors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: BrandColors.grey200),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              height: double.infinity,
              decoration: BoxDecoration(
                color: BrandColors.grey100,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSpacing.spacing8),
                  bottomLeft: Radius.circular(AppSpacing.spacing8),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.spacing8),
                child: Icon(
                  Icons.file_present,
                  size: 16,
                  color: fileIconColor,
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.spacing8, vertical: AppSpacing.spacing4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      file.name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: BrandTypography.p1Mob.copyWith(color: nameColor),
                    ),
                    Text(
                      _fileSize,
                      style: BrandTypography.p3Mob.copyWith(color: sizeColor),
                    ),
                  ],
                ),
              ),
            ),
            if (canRemove) ...[
              Material(
                color: context.theme.transparent,
                child: InkWell(
                  onTap: onRemove,
                  customBorder: const CircleBorder(),
                  child: const Padding(
                    padding: EdgeInsets.all(AppSpacing.spacing6),
                    child: Icon(
                      Icons.clear,
                      size: 20,
                      color: BrandColors.grey800,
                    ),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.spacing2),
            ],
          ],
        ),
      ),
    );
  }
}

class _MediaSourceOptions extends StatelessWidget {
  final VoidCallback onGallery;
  final VoidCallback onCamera;
  final VoidCallback onFiles;
  final bool showCamera;

  const _MediaSourceOptions({
    required this.onGallery,
    required this.onCamera,
    required this.onFiles,
    this.showCamera = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildOption(
          icon: Icons.photo_library_outlined,
          label: 'Gallery',
          onTap: onGallery,
        ),
        Divider(height: 1, color: BrandColors.grey200),
        if (showCamera && !UniversalPlatform.isWeb) ...[
          _buildOption(
            icon: Icons.camera_alt_outlined,
            label: 'Camera',
            onTap: onCamera,
          ),
          Divider(height: 1, color: BrandColors.grey200),
        ],
        _buildOption(
          icon: Icons.snippet_folder_outlined,
          label: 'Files',
          onTap: onFiles,
        ),
      ],
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SmartsellSpacingConstants.spacing16,
          vertical: SmartsellSpacingConstants.spacing12,
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: BrandColors.grey800),
            SizedBox(width: SmartsellSpacingConstants.spacing16),
            Text(
              label,
              style: BrandTypography.p2Mob.copyWith(
                color: BrandColors.grey600,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
