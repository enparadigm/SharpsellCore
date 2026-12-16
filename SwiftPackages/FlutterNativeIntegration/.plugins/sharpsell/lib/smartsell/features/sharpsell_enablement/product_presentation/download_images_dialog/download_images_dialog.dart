import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/download_images_dialog/download_images_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/page_with_info.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';

class DownloadImagesDialog extends StatefulWidget {
  final VoidCallback onCancel;
  final VoidCallback onSuccess;
  final VoidCallback onFailed;

  const DownloadImagesDialog({
    Key? key,
    required this.onCancel,
    required this.onSuccess,
    required this.onFailed,
  }) : super(key: key);

  @override
  _DownloadImagesDialogState createState() => _DownloadImagesDialogState();
}

class _DownloadImagesDialogState extends State<DownloadImagesDialog> {
  late DownloadImagesViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<DownloadImagesViewModel>();
    _startDownload();
  }

  void _startDownload() {
    viewModel.startImageDownload(
      onSuccess: () {
        RouterCommands.pop(context);
        widget.onSuccess();
      },
      onFailed: () {
        RouterCommands.pop(context);
        widget.onFailed();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (BreakPoint.mobile == context.getBreakPoint) {
      return Padding(
        padding: EdgeInsets.only(
            left: SmartsellSpacingConstants().l1,
            right: SmartsellSpacingConstants().l1,
            top: SmartsellSpacingConstants().l1,),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Downloading presentation images',
              style: context.theme.textTheme.heading3Dark.withColor(context.theme.black),
            ),
            SizedBox(height: SmartsellSpacingConstants().l3),
            SizedBox(
              height: 3,
              child: ValueListenableBuilder<double>(
                valueListenable: viewModel.percentageCompleted,
                builder: (_, percentageCompleted, __) {
                  return LinearProgressIndicator(
                    value: percentageCompleted,
                    backgroundColor: context.theme.darkGrey.withOpacity(0.5),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      context.theme.brandSecondaryLight,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: SmartsellSpacingConstants().doubleXS),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                ValueListenableBuilder<String>(
                  valueListenable: viewModel.percentageCompletedText,
                  builder: (_, text, __) => Text(text),
                ),
                ValueListenableBuilder<String>(
                  valueListenable: viewModel.completedText,
                  builder: (_, completedText, __) => Text(completedText),
                ),
              ],
            ),
            SizedBox(height: SmartsellSpacingConstants().s),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: SmartsellSpacingConstants().l3,
                ),
                child: SharpsellButton(
                  label: 'Cancel',
                  hierarchy: ButtonHierarchy.grey,
                  onPressed: () {
                    viewModel.cancelDownload();
                    RouterCommands.pop(context);
                    widget.onCancel();
                  },
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return SizedBox(
        width: 480,
        child: Padding(
          padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l1,
              right: SmartsellSpacingConstants().l1,
              top: SmartsellSpacingConstants().l1,),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Downloading presentation images',
                style: context.theme.textTheme.heading3Dark.withColor(context.theme.black),
              ),
              SizedBox(height: SmartsellSpacingConstants().l3),
              SizedBox(
                height: 3,
                child: ValueListenableBuilder<double>(
                  valueListenable: viewModel.percentageCompleted,
                  builder: (_, percentageCompleted, __) {
                    return LinearProgressIndicator(
                      value: percentageCompleted,
                      backgroundColor: context.theme.darkGrey.withOpacity(0.5),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        context.theme.brandSecondaryLight,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().doubleXS),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  ValueListenableBuilder<String>(
                    valueListenable: viewModel.percentageCompletedText,
                    builder: (_, text, __) => Text(text),
                  ),
                  ValueListenableBuilder<String>(
                    valueListenable: viewModel.completedText,
                    builder: (_, completedText, __) => Text(completedText),
                  ),
                ],
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
              Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: SmartsellSpacingConstants().l3,
                  ),
                  child: SharpsellButton(
                    label: 'Cancel',
                    hierarchy: ButtonHierarchy.grey,
                    onPressed: () {
                      viewModel.cancelDownload();
                      RouterCommands.pop(context);
                      widget.onCancel();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}

void showDownloadImagesDialog({
  required BuildContext context,
  required VoidCallback onCancel,
  required VoidCallback onSuccess,
  required VoidCallback onFailed,
  required List<PageWithInfo> pagesToDownload,
}) {
  showDialog(
    context: context,
    useRootNavigator: false,
    builder: (BuildContext context) {
      if (BreakPoint.mobile == context.getBreakPoint) {
        return PrimaryPopup(
          child: Padding(
            padding: EdgeInsets.zero,
            child: Provider<DownloadImagesViewModel>(
              create: (_) => DownloadImagesViewModel(pagesToDownload),
              child: WillPopScope(
                onWillPop: () async => false,
                child: getDialog(onCancel, onSuccess, onFailed, context),
              ),
            ),
          ),
        );
      } else {
        return PrimaryPopup(
          child: Dialog(
            child: Provider<DownloadImagesViewModel>(
              create: (_) => DownloadImagesViewModel(pagesToDownload),
              child: DownloadImagesDialog(
                onCancel: onCancel,
                onSuccess: onSuccess,
                onFailed: onFailed,
              ),
            ),
          ),
        );
      }
    },
  );
}

Widget getDialog(VoidCallback onCancel, VoidCallback onSuccess, VoidCallback onFailed, BuildContext context) {
  return Dialog(
    child: DownloadImagesDialog(
      onCancel: onCancel,
      onSuccess: onSuccess,
      onFailed: onFailed,
    ),
  );
}
