import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sync/sync_view_model.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/string_constants.dart';

class FileDownloadNoNewFile extends StatefulWidget {
  final VoidCallback pop;

  const FileDownloadNoNewFile({Key? key, required this.pop}) : super(key: key);

  @override
  _FileDownloadNoNewFileState createState() => _FileDownloadNoNewFileState();
}

class _FileDownloadNoNewFileState extends State<FileDownloadNoNewFile> {
  double _width = 10;
  double _height = 10;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {
          _width = 60;
          _height = 60;
        }),);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: Dialog(
        insetPadding: EdgeInsets.all(SmartsellSpacingConstants().l3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l1,
              right: SmartsellSpacingConstants().l1,
              top: SmartsellSpacingConstants().l1,),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: SmartsellSpacingConstants().fourXL),
              AnimatedContainer(
                height: _height,
                width: _width,
                decoration: BoxDecoration(
                  color: context.theme.brandSecondaryLight,
                  borderRadius: BorderRadius.circular(50),
                ),
                duration: const Duration(milliseconds: 500),
                curve: Curves.fastOutSlowIn,
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/ic_download_complete.svg',
                    package: 'sharpsell',
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l1),
              Align(
                child: Text(
                  'Your content is up to date!',
                  style: context.theme.textTheme.heading2Dark,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().m),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants().l2,
                ),
                child: Text(
                  'There are no updates found.',
                  style: context.theme.textTheme.heading4Dark,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
              InkWell(
                onTap: () {
                  widget.pop();
                },
                child: Text(
                  'OKAY!',
                  style: context.theme.textTheme.paragraph3Dark.copyWith(color: context.theme.brandPrimaryLight),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
            ],
          ),
        ),
      ),
    );
  }
}

class FileDownloadPermission extends StatelessWidget {
  final SyncViewModel viewModel;
  final Function pop;

  const FileDownloadPermission({
    Key? key,
    required this.viewModel,
    required this.pop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: Dialog(
        insetPadding: EdgeInsets.all(SmartsellSpacingConstants().l3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: SmartsellSpacingConstants().l3,
            right: SmartsellSpacingConstants().l3,
            top: SmartsellSpacingConstants().l3,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Align(
                child: Text(
                  'Download Content',
                  style: context.theme.textTheme.heading2Dark,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
              Text(
                'If you need to use the app offline, you can choose to download all content (${viewModel.totalDownloadCount}) now.',
                style: context.theme.textTheme.heading4Dark,
              ),
              // Flexible(
              //   child: ListView.builder(
              //     shrinkWrap: true,
              //     itemCount: viewModel.languageList.length,
              //     itemBuilder: (context, index) {
              //       return _LanguageCheckBox(
              //         label: viewModel.getCheckboxLabel(
              //           viewModel.languageList[index],
              //         ),
              //         onClick: () {
              //           viewModel.modifySelectedLanguageList(
              //             viewModel.languageList[index],
              //           );
              //         },
              //       );
              //     },
              //   ),
              // ),
              SizedBox(height: SmartsellSpacingConstants().l5),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  SharpsellButton(
                    label: 'LATER',
                    hierarchy: ButtonHierarchy.text,
                    onPressed: () {
                      pop(false);
                    },
                  ),
                  SizedBox(width: SmartsellSpacingConstants().s),
                  SharpsellButton(
                    label: SharpsellStringConstants.downloadButtonText.toUpperCase(),
                    hierarchy: ButtonHierarchy.text,
                    onPressed: () async {
                      // if (!viewModel.isLanguageSelected()) {
                      //   Toast.show(
                      //     context: context,
                      //     text: 'Please choose a language.',
                      //   );
                      // } else {
                      //   viewModel.startFileDownloads();
                      // }
                      // viewModel.startFileDownloads();
                      pop(true);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageCheckBox extends StatefulWidget {
  final String label;
  final Function onClick;

  const _LanguageCheckBox({
    Key? key,
    required this.label,
    required this.onClick,
  }) : super(key: key);

  @override
  __LanguageCheckBoxState createState() => __LanguageCheckBoxState();
}

class __LanguageCheckBoxState extends State<_LanguageCheckBox> {
  bool value = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(widget.label),
      value: value,
      onChanged: (value) {
        setState(() {
          if (value != null) {
            this.value = value;
          } else {
            this.value = false;
          }
        });
        widget.onClick();
      },
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}

class FileDownloadStart extends StatelessWidget {
  final SyncViewModel viewModel;
  final VoidCallback pop;

  const FileDownloadStart({
    Key? key,
    required this.viewModel,
    required this.pop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l1,
              right: SmartsellSpacingConstants().l1,
              top: SmartsellSpacingConstants().l1,),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: SmartsellSpacingConstants().doubleXL),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants().l2,
                ),
                child: ValueListenableBuilder<double?>(
                  valueListenable: viewModel.completionValue,
                  builder: (_, completionValue, __) {
                    return LinearPercentIndicator(
                      lineHeight: 16,
                      progressColor: context.theme.brandSecondaryLight,
                      backgroundColor: context.theme.lightGrey,
                      percent: completionValue ?? 0,
                      animationDuration: 1000,
                      animateFromLastPercent: true,
                      animation: true,
                      linearStrokeCap: LinearStrokeCap.roundAll,
                    );
                  },
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().s),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SmartsellSpacingConstants().l2,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    ValueListenableBuilder<String?>(
                      valueListenable: viewModel.percentageText,
                      builder: (_, percentageText, __) {
                        return Text(percentageText ?? "");
                      },
                    ),
                    ValueListenableBuilder<String?>(
                      valueListenable: viewModel.completionText,
                      builder: (_, completionText, __) {
                        return Text(completionText ?? "");
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().xL),
              Align(
                child: Text(
                  'Updating...',
                  style: context.theme.textTheme.heading2Dark,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().m),
              Align(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SmartsellSpacingConstants().l2,
                  ),
                  child: Text(
                    'Please hold on while we get the app up to speed',
                    style: context.theme.textTheme.heading4Dark,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
              Align(
                child: InkWell(
                  onTap: () {
                    viewModel.cancelDownload();
                    pop();
                  },
                  child: Text(
                    'CANCEL',
                    style: context.theme.textTheme.paragraph1Dark.copyWith(color: context.theme.brandPrimaryLight),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
            ],
          ),
        ),
      ),
    );
  }
}

class FileDownloadSuccess extends StatefulWidget {
  final VoidCallback pop;

  const FileDownloadSuccess({Key? key, required this.pop}) : super(key: key);

  @override
  _FileDownloadSuccessState createState() => _FileDownloadSuccessState();
}

class _FileDownloadSuccessState extends State<FileDownloadSuccess> {
  double _width = 10;
  double _height = 10;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {
          _width = 60;
          _height = 60;
        }),);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: Dialog(
        insetPadding: EdgeInsets.all(SmartsellSpacingConstants().l3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l1,
              right: SmartsellSpacingConstants().l1,
              top: SmartsellSpacingConstants().l1,),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: SmartsellSpacingConstants().fourXL),
              AnimatedContainer(
                height: _height,
                width: _width,
                decoration: BoxDecoration(
                  color: context.theme.brandSecondaryLight,
                  borderRadius: BorderRadius.circular(50),
                ),
                duration: const Duration(milliseconds: 500),
                curve: Curves.fastOutSlowIn,
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/ic_download_complete.svg',
                    package: 'sharpsell',
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l1),
              Text(
                'Update complete!',
                style: context.theme.textTheme.heading2Dark,
              ),
              SizedBox(height: SmartsellSpacingConstants().m),
              Align(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SmartsellSpacingConstants().l2,
                  ),
                  child: Text(
                    'You can continue using the application. Thank you for your patience',
                    style: context.theme.textTheme.heading4Dark,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
              InkWell(
                onTap: () {
                  widget.pop();
                },
                child: Text(
                  'OKAY!',
                  style: context.theme.textTheme.paragraph3Dark.copyWith(color: context.theme.brandPrimaryLight),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
            ],
          ),
        ),
      ),
    );
  }
}

class FileDownloadFail extends StatefulWidget {
  final VoidCallback pop;

  const FileDownloadFail({Key? key, required this.pop}) : super(key: key);

  @override
  _FileDownloadFailState createState() => _FileDownloadFailState();
}

class _FileDownloadFailState extends State<FileDownloadFail> {
  double _width = 10;
  double _height = 10;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {
          _width = 72;
          _height = 72;
        }),);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: Dialog(
        insetPadding: EdgeInsets.all(SmartsellSpacingConstants().l3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l1,
              right: SmartsellSpacingConstants().l1,
              top: SmartsellSpacingConstants().l1,),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: SmartsellSpacingConstants().fourXL),
              AnimatedContainer(
                height: _height,
                width: _width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                duration: const Duration(milliseconds: 500),
                curve: Curves.fastOutSlowIn,
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/ic_warning.svg',
                    package: 'sharpsell',
                  ),
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l1),
              Align(
                child: Text(
                  'Update has failed. Please try again later',
                  style: context.theme.textTheme.heading2Dark,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().tripleXL),
              InkWell(
                onTap: () {
                  widget.pop();
                },
                child: Text(
                  'OKAY!',
                  style: context.theme.textTheme.paragraph3Dark.copyWith(color: context.theme.brandPrimaryLight),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: SmartsellSpacingConstants().l2),
            ],
          ),
        ),
      ),
    );
  }
}
