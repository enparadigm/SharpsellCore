import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';

enum ToastType { success, error, grey, darkGrey, warning }

class Toast {
  static final Toast _singleton = Toast._internal();
  late FToast _fToast;

  factory Toast() {
    return _singleton;
  }

  Toast._internal() {
    _fToast = FToast();
  }

  static Widget _getToast(BuildContext context, String text,Decoration? decoration,TextStyle? textStyle,EdgeInsetsGeometry? padding) {
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24, vertical: SmartsellSpacingConstants.spacing12),
      decoration: decoration ??
          BoxDecoration(
            borderRadius: BorderRadius.circular(25.0),
            color: const Color.fromRGBO(65, 65, 65, 0.5),
          ),
      child: Text(
        text,
        style: textStyle ?? context.theme.textTheme.heading4Light,
      ),
    );
  }

  static void show({
    required BuildContext context,
    String? text,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Decoration? decoration,
    TextStyle? textStyle,
    EdgeInsetsGeometry? padding,
    Duration duration = const Duration(seconds: 2),
  }) {
    if (text == null) return;
    Toast()._fToast.init(context);
    Toast()._fToast.showToast(
          child: _getToast(context, text, decoration, textStyle, padding),
          gravity: gravity,
          toastDuration: duration,
        );
  }

  static void removeAllExistingToasts() {
    Toast()._fToast.removeCustomToast();
    Toast()._fToast.removeQueuedCustomToasts();
  }
}

class ToastNew {
  static final ToastNew _singleton = ToastNew._internal();
  late FToast _fToast;
  static final _sharpsellTheme = SmartsellAppTheme();
  static Map<ToastType, ToastTheme> toastThemes = {
    // ToastType.primary: ToastTheme(
    //     backgroundColor: AppColors.primary25,
    //     borderColor: AppColors.primary300,
    //     iconColor: AppColors.primary600,
    //     fontColor: AppColors.primary700),
    ToastType.success: ToastTheme(
        backgroundColor: _sharpsellTheme.goGreen.withOpacity(0.2),
        borderColor: _sharpsellTheme.goGreen,
        iconColor: _sharpsellTheme.goGreenDark,
        fontColor: _sharpsellTheme.goGreenDark),
    ToastType.error: ToastTheme(
        //const Color(0xFFFF16161A)
        backgroundColor: Colors.red.shade50, // todo: opacity is not accepting in this, needs to be fixed
        borderColor: _sharpsellTheme.vermilion,
        iconColor: _sharpsellTheme.vermilionDark,
        fontColor: _sharpsellTheme.vermilionDark),
    ToastType.grey: ToastTheme(
        backgroundColor: _sharpsellTheme.lightGrey,
        borderColor: _sharpsellTheme.grey2,
        iconColor: _sharpsellTheme.darkGrey,
        fontColor: _sharpsellTheme.darkGrey),
    ToastType.darkGrey: ToastTheme(
        backgroundColor: _sharpsellTheme.iconGrey,
        borderColor: _sharpsellTheme.iconGrey,
        iconColor: _sharpsellTheme.white,
        fontColor: _sharpsellTheme.white),
    ToastType.warning: ToastTheme(
        backgroundColor: _sharpsellTheme.lightYellowMellow,
        borderColor: _sharpsellTheme.lightYellowMellow,
        iconColor: _sharpsellTheme.darkYellow,
        fontColor: _sharpsellTheme.darkYellow),
  };

  factory ToastNew() {
    return _singleton;
  }

  ToastNew._internal() {
    _fToast = FToast();
  }

  static Widget getToast(
    BuildContext context,
    String title,
    String messsage,
    ToastType type, {
    bool showIcon = true,
    String? linkMessage,
    // override created for font size to accomodate font scaling scenarios present in BI-Automation
    double? textScaleFactor,
    Function()? onLinkClick,
    bool showCloseIcon = false,
  }) {
    Widget childView;
    if (messsage.contains("<b>") || messsage.contains("<br>")) {
      childView = HtmlWidget(
        messsage,
        textStyle: context.theme.textTheme.paragraph1Dark.copyWith(
          color: toastThemes[type]!.fontColor,
        ),
      );
    } else {
      childView = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.trim() != "")
            Text(
              title,
              style: context.theme.textTheme.paragraph2Dark.copyWith(
                  fontWeight: FontWeight.w600,
                  color: toastThemes[type]!.fontColor),
            ),
          if (messsage.trim() != "" && title.trim() != "") const SizedBox(height: 4),
          if (messsage.trim() != "")
            Text(messsage,
                maxLines: 3,
                style: context.theme.textTheme.paragraph1Dark.copyWith(fontWeight: FontWeight.w400, color: toastThemes[type]!.fontColor)),
          if (linkMessage != null && linkMessage != "") ...[
            const SizedBox(height: 12),
            InkWell(
              onTap: onLinkClick,
              child: Row(
                children: [
                  Text(linkMessage,
                      style: context.theme.textTheme.paragraph1Dark.copyWith(fontWeight: FontWeight.w600, color: toastThemes[type]!.fontColor)),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.open_in_new,
                    color: toastThemes[type]!.fontColor,
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ],
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        color: context.theme.white,
        boxShadow: <BoxShadow>[context.theme.xlShadow],
      ),
      child: Container(
        constraints: const BoxConstraints(minWidth: 440),
        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: toastThemes[type]!.borderColor),
          color: toastThemes[type]!.backgroundColor,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (showIcon && type == ToastType.success)
              Icon(
                Icons.check_circle_outline,
                color: toastThemes[type]!.borderColor,
              ),
            if (showIcon && (type == ToastType.warning || type == ToastType.grey || type == ToastType.darkGrey))
              Icon(
                Icons.info_outline_rounded,
                color: toastThemes[type]!.iconColor,
              ),
            if (showIcon && type == ToastType.error)
              Icon(
                Icons.warning_amber,
                color: toastThemes[type]!.borderColor,
              ),
            SizedBox(width: SmartsellSpacingConstants.spacing8),
            Flexible(
                child: MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      textScaler: context.getBreakPoint == BreakPoint.mobile &&
                              textScaleFactor != null
                          ? TextScaler.linear(
                              textScaleFactor ?? 1,
                            )
                          : null,
                    ),
                    child: childView)),
            if (showCloseIcon) ...[
              const SizedBox(width: 12),
              InkWell(
                onTap: () {
                  Toast()._fToast.removeQueuedCustomToasts();
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: Icon(
                    Icons.close,
                    color: toastThemes[type]!.fontColor,
                    size: 20,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  static void show({
    required BuildContext context,
    String title = "",
    String message = "",
    ToastGravity gravity = ToastGravity.BOTTOM,
    Duration duration = const Duration(seconds: 3),
    ToastType type = ToastType.success,
    bool showIcon = true,
    String? linkMessage,
    double? textScaleFactor,
    Function()? onLinkClick,
    bool showCloseIcon = false,
  }) {
    try {
      Toast()._fToast.init(context);
      Toast()._fToast.showToast(
            child: getToast(
              context,
              title,
              message,
              type,
              showIcon: showIcon,
              linkMessage: linkMessage,
              textScaleFactor: textScaleFactor,
              onLinkClick: onLinkClick,
              showCloseIcon: showCloseIcon,
            ),
            gravity: gravity,
            toastDuration: duration,
          );
    } catch (e) {
      print(e);
    }
  }

  static void removeAllExistingToasts() {
    Toast()._fToast.removeCustomToast();
    Toast()._fToast.removeQueuedCustomToasts();
  }

  static void showNoInternetToast({required BuildContext context}) {
    removeAllExistingToasts();
    if (!context.mounted) return;
    ToastNew.show(context: context, title: SharpsellStringConstants.defaultNoInternetConnectionMessage, type: ToastType.error);
  }
}

class ToastTheme {
  late final Color backgroundColor;
  late final Color iconColor;
  late final Color fontColor;
  late final Color borderColor;

  ToastTheme({required this.backgroundColor, required this.iconColor, required this.fontColor, required this.borderColor});
}
