import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';

extension PdfColorExtension on PdfColor {
  PdfColor flattenWithBackground(PdfColor background) {
    return PdfColor(
      alpha * red + (1 - alpha) * background.red,
      alpha * green + (1 - alpha) * background.green,
      alpha * blue + (1 - alpha) * background.blue,
    );
  }
}

pw.Widget getPdfFooter({
  required pw.Context context,
  required String disclaimer,
  required SmartsellAppTheme theme,
}) {
  return pw.Column(
    children: [
      pw.Container(
        alignment: pw.Alignment.centerLeft,
        margin: const pw.EdgeInsets.only(top: 1.0),
        child: getText(
          text: disclaimer,
          fontSize: 12,
          fontColor: PdfColor.fromInt(theme.fontColorDark.value),
          context: context,
        ),
      ),
      pw.Container(height: 4),
      pw.Container(
        alignment: pw.Alignment.centerRight,
        child: getText(
          text: 'Page ${context.pageNumber} of ${context.pagesCount}',
          fontWeight: pw.FontWeight.bold,
          fontColor: PdfColor.fromInt(theme.grey3.value),
          fontSize: 12,
          context: context,
        ),
      ),
    ],
  );
}

pw.Widget getPdfHeader({
  required pw.Context context,
  required String title,
  required String subTitle,
  required SmartsellAppTheme theme,
}) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 12),
    child: pw.Container(
      alignment: pw.Alignment.centerLeft,
      padding: const pw.EdgeInsets.all(8.0),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromInt(theme.lightGrey.value),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          getText(
            text: title,
            fontWeight: pw.FontWeight.bold,
            fontColor: PdfColor.fromInt(theme.fontColorDark.value),
            context: context,
          ),
          getText(
            text: subTitle,
            fontSize: 13,
            fontColor: PdfColor.fromInt(theme.darkGrey.value),
            context: context,
          ),
        ],
      ),
    ),
  );
}

pw.Text getText({
  required String text,
  required PdfColor fontColor,
  required pw.Context context,
  pw.FontWeight? fontWeight,
  double? fontSize,
}) {
  return pw.Text(
    text,
    style: pw.Theme.of(context).defaultTextStyle.copyWith(
          color: fontColor,
          fontWeight: fontWeight,
          fontSize: fontSize ?? 13,
        ),
  );
}

pw.Widget getComparisonTable({
  required pw.Context context,
  required List<String> duration,
  String durationPrefix = "",
  bool isShowSecondaryColumnHeaders = true,
  required List<Map<String, dynamic>> pdfDataResponse,
  required String title,
  required SmartsellAppTheme theme,
  bool isGreyHeader = false,
  bool isPrimaryHeader = false,
}) {
  final Map<int, pw.TableColumnWidth> map = {};
  map[0] = const pw.FixedColumnWidth(200);
  for (int i = 0; i < duration.length; i++) {
    map[i + 1] = const pw.FlexColumnWidth();
  }

  return pw.TableHelper.fromTextArray(
    context: context,
    headerAlignment: pw.Alignment.centerLeft,
    columnWidths: map,
    cellDecoration: (index, data, rowNum) {
      if (rowNum == 1) {
        return pw.BoxDecoration(
          color: isGreyHeader
              ? PdfColor.fromInt(theme.lightGrey.value)
              : PdfColor.fromHex(
                  "${'#${theme.brandSecondaryLight.value.toRadixString(16)}'.substring(3, 9)}1A",
                ).flattenWithBackground(PdfColors.white),
        );
      }
      return const pw.BoxDecoration();
    },
    border: pw.TableBorder.all(color: PdfColor.fromInt(theme.grey2.value)),
    headerStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.bold,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorLight.value),
    ),
    cellStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.normal,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorDark.value),
    ),
    headerDecoration: pw.BoxDecoration(
      color: isGreyHeader
          ? PdfColor.fromInt(theme.darkGrey.value)
          : PdfColor.fromInt(theme.brandSecondaryLight.value),
    ),
    data: <List<dynamic>>[
      <dynamic>[
        getText(
          text: title,
          fontColor: PdfColor.fromInt(theme.fontColorLight.value),
          context: context,
          fontWeight: pw.FontWeight.bold,
        ),
        if (isShowSecondaryColumnHeaders)
          ...List.generate(
            duration.length,
            (index) => getText(
              text: duration[index],
              fontColor: PdfColor.fromInt(theme.fontColorLight.value),
              context: context,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
      ],
      ...List.generate(
        pdfDataResponse.length,
        (index) => <dynamic>[
          getText(
            text: pdfDataResponse[index]['fund_name'].toString(),
            fontColor: PdfColor.fromInt((isPrimaryHeader && index == 0)
                ? theme.brandSecondaryLight.value
                : theme.fontColorDark.value),
            fontWeight: ((isGreyHeader || isPrimaryHeader) && index == 0)
                ? pw.FontWeight.bold
                : pw.FontWeight.normal,
            context: context,
          ),
          ...List<dynamic>.generate(
            duration.length,
            (index2) => getText(
              text: pdfDataResponse[index][
                          "$durationPrefix${duration[index2].toLowerCase().toSnakeCase()}"]
                      as String? ??
                  "",
              fontColor: PdfColor.fromInt((isPrimaryHeader && index == 0)
                  ? theme.brandSecondaryLight.value
                  : theme.fontColorDark.value),
              fontWeight: ((isGreyHeader || isPrimaryHeader) && index == 0)
                  ? pw.FontWeight.bold
                  : pw.FontWeight.normal,
              context: context,
            ),
          ),
        ],
      ),
    ],
  );
}

pw.Widget getSipTable({
  required pw.Context context,
  required List<String> duration,
  required List<String> propertiesForOutput,
  String durationPrefix = "",
  bool isShowSecondaryColumnHeaders = true,
  required List<Map<String, dynamic>> pdfDataResponse,
  required SmartsellAppTheme theme,
}) {
  final Map<int, pw.TableColumnWidth> map = {};

  for (int i = 0; i < duration.length; i++) {
    map[i] = const pw.FlexColumnWidth();
  }

  return pw.TableHelper.fromTextArray(
    context: context,
    headerAlignment: pw.Alignment.centerLeft,
    columnWidths: map,
    border: pw.TableBorder.all(color: PdfColor.fromInt(theme.grey2.value)),
    headerStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.bold,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorLight.value),
    ),
    cellStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.normal,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorDark.value),
    ),
    headerDecoration:
        pw.BoxDecoration(color: PdfColor.fromInt(theme.darkGrey.value)),
    data: <List<dynamic>>[
      <dynamic>[
        if (isShowSecondaryColumnHeaders)
          ...List.generate(
            duration.length,
            (index) => getText(
              text: duration[index],
              fontColor: PdfColor.fromInt(theme.fontColorLight.value),
              context: context,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
      ],
      ...List.generate(
        pdfDataResponse.length,
        (index) => <dynamic>[
          ...List<dynamic>.generate(
            propertiesForOutput.length,
            (index2) {
              return getText(
                text: pdfDataResponse[index][
                            "$durationPrefix${propertiesForOutput[index2].toLowerCase().replaceAll("(₹)", "").trim().toSnakeCase()}"]
                        as String? ??
                    "",
                fontColor: PdfColor.fromInt(theme.fontColorDark.value),
                fontWeight: pw.FontWeight.normal,
                context: context,
              );
            },
          ),
        ],
      ),
    ],
  );
}

pw.Widget getPerformanceTable({
  required pw.Context context,
  required List<MFSelectedParameter> duration,
  required Map<String, dynamic> pdfDataResponse,
  required String title,
  required SmartsellAppTheme theme,
}) {
  final Map<int, pw.TableColumnWidth> map = {};
  map[0] = const pw.FixedColumnWidth(200);
  for (int i = 0; i < duration.length; i++) {
    map[i + 1] = const pw.FlexColumnWidth();
  }

  return pw.TableHelper.fromTextArray(
    context: context,
    headerAlignment: pw.Alignment.centerLeft,
    columnWidths: map,
    cellDecoration: (index, data, rowNum) {
      return const pw.BoxDecoration();
    },
    border: pw.TableBorder.all(color: PdfColor.fromInt(theme.grey2.value)),
    headerStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.bold,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorLight.value),
    ),
    cellStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.normal,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorDark.value),
    ),
    headerDecoration: pw.BoxDecoration(
      color: PdfColor.fromInt(theme.brandSecondaryLight.value),
    ),
    data: <List<dynamic>>[
      <dynamic>[
        getText(
          text: title,
          fontColor: PdfColor.fromInt(theme.fontColorLight.value),
          context: context,
          fontWeight: pw.FontWeight.bold,
        ),
        ...List.generate(
          duration.length,
          (index) => getText(
            text: duration[index].item,
            fontColor: PdfColor.fromInt(theme.fontColorLight.value),
            context: context,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
      ],
      <dynamic>[
        getText(
          text: pdfDataResponse['fund_name'].toString(),
          fontColor: PdfColor.fromInt(theme.fontColorDark.value),
          context: context,
          fontWeight: pw.FontWeight.bold,
        ),
        ...List<dynamic>.generate(
          duration.length,
          (index) => getText(
            text: pdfDataResponse["return${duration[index].item.toSnakeCase()}"]
                    as String? ??
                "",
            fontColor: PdfColor.fromInt(theme.fontColorDark.value),
            context: context,
          ),
        ),
      ],
    ],
  );
}

pw.Widget getSingleLineTable({
  required pw.Context context,
  required String title,
  required String value,
  required SmartsellAppTheme theme,
}) {
  return pw.TableHelper.fromTextArray(
    columnWidths: <int, pw.TableColumnWidth>{
      0: const pw.FlexColumnWidth(),
      1: const pw.FlexColumnWidth(),
    },
    headerAlignment: pw.Alignment.centerLeft,
    headerStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.normal,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorLight.value),
    ),
    border: pw.TableBorder.all(
      color: PdfColor.fromInt(theme.grey2.value),
    ),
    headerDecoration: pw.BoxDecoration(
      color: PdfColor.fromInt(theme.darkGrey.value),
    ),
    context: context,
    data: <List<dynamic>>[
      <dynamic>[
        getText(
          text: title,
          fontColor: PdfColor.fromInt(theme.fontColorLight.value),
          context: context,
          fontWeight: pw.FontWeight.bold,
        ),
        getText(
          text: value,
          fontColor: PdfColor.fromInt(theme.fontColorLight.value),
          context: context,
        ),
      ],
    ],
  );
}

pw.Widget getSimpleTable({
  required pw.Context context,
  required String title,
  bool isGreyHeader = true,
  required Map<String, dynamic> tableValue,
  List<dynamic>? widgets,
  required SmartsellAppTheme theme,
}) {
  return pw.TableHelper.fromTextArray(
    context: context,
    columnWidths: <int, pw.TableColumnWidth>{
      0: const pw.FlexColumnWidth(),
      1: const pw.FlexColumnWidth(),
    },
    headerAlignment: pw.Alignment.centerLeft,
    headerStyle: pw.TextStyle(
      fontWeight: pw.FontWeight.normal,
      fontSize: 13,
      color: PdfColor.fromInt(theme.fontColorLight.value),
    ),
    border: pw.TableBorder.all(
      color: PdfColor.fromInt(theme.grey2.value),
    ),
    headerDecoration: pw.BoxDecoration(
      color: isGreyHeader
          ? PdfColor.fromInt(theme.darkGrey.value)
          : PdfColor.fromInt(theme.brandSecondaryLight.value),
    ),
    data: <List<dynamic>>[
      <pw.Text>[
        getText(
          text: title,
          fontColor: PdfColor.fromInt(theme.fontColorLight.value),
          context: context,
          fontWeight: pw.FontWeight.bold,
        ),
      ],
      widgets ?? [],
      ...List.generate(
        tableValue.keys.length,
        (index) => <pw.Widget>[
          getText(
            text: tableValue.keys.toList()[index],
            fontColor: PdfColor.fromInt(theme.fontColorDark.value),
            context: context,
            fontWeight: pw.FontWeight.bold,
          ),
          getText(
            text: tableValue[tableValue.keys.toList()[index]].toString(),
            fontColor: PdfColor.fromInt(theme.fontColorDark.value),
            context: context,
          ),
        ],
      ),
    ],
  );
}
