import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sharpsell/bi_automation/form/enums/bi_form_enums.dart';
import 'package:sharpsell/bi_automation/presentation/templates/bi_base_template.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_footer.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_page_header.dart';
import 'package:sharpsell/bi_automation/presentation/widgets/bi_table.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/bi_automation/presentation/enums/bi_presentation_enums.dart';

class MyProductsTemplate extends BIBaseTemplate {
  List<String>? myProductTableHeader = [];
  List<List<dynamic>>? myProductTableRows = [];

  String? pageTitle;
  String? footerCornerImage;
  String? backgroundImageUrl;
  String? pageHeaderBackgroundImageUrl;
  int biTableNoOfRows = 10;
  bool biTableLastRowBold;

  MyProductsTemplate({
    required this.pageTitle,
    required this.pageHeaderBackgroundImageUrl,
    required this.myProductTableHeader,
    required this.myProductTableRows,
    required this.backgroundImageUrl,
    required this.footerCornerImage,
    this.biTableNoOfRows = 10,
    this.biTableLastRowBold = true,
  }) : super() {
    myProductTableHeader ??= [];
    myProductTableRows ??= [];

    pageTitle ??= 'My Benefits';
  }

  factory MyProductsTemplate.fromMap(Map<String, dynamic> map) {
    return MyProductsTemplate(
      pageTitle: map[TemplateVariables.pageTitle.name] as String?,
      pageHeaderBackgroundImageUrl:
          map[TemplateVariables.pageHeaderBackgroundImageUrl.name] as String?,
      myProductTableHeader: (map[TemplateVariables.myProductTableHeader.name] !=
                  null &&
              map[TemplateVariables.myProductTableHeader.name]
                  .toString()
                  .isNotEmpty)
          ? json
              .decode(
                  map[TemplateVariables.myProductTableHeader.name].toString())
              .cast<String>() as List<String>
          : [],
      myProductTableRows: (map[TemplateVariables.myProductTableRows.name] !=
                  null &&
              map[TemplateVariables.myProductTableRows.name]
                  .toString()
                  .isNotEmpty)
          ? json
              .decode(map[TemplateVariables.myProductTableRows.name] as String)
              .cast<List<dynamic>>() as List<List<dynamic>>
          : [],
      biTableLastRowBold: map[TemplateVariables.biTableLastRowBold.name]
              .toString()
              .toLowerCase() ==
          "true",
      biTableNoOfRows:
          (map[TemplateVariables.biTableNoOfRows.name] as String?).tryInt ?? 15,
      backgroundImageUrl:
          map[TemplateVariables.backgroundImageUrl.name] as String?,
      footerCornerImage:
          map[TemplateVariables.footerCornerImage.name] as String?,
    );
  }

  List<Widget> build(BuildContext context) {
    return getPages(context);
  }

  List<List<T>> chunkList<T>(List<T>? list, int chunkSize) {
    List<List<T>> chunks = [];
    if (list != null && list.isNotEmpty) {
      for (var i = 0; i < list.length; i += chunkSize) {
        int end = (i + chunkSize < list.length) ? i + chunkSize : list.length;
        chunks.add(list.sublist(i, end));
      }
    }
    return chunks;
  }

  List<Widget> getPages(BuildContext context) {
    var allPages = <Widget>[];
    var row = <List<dynamic>>[];
    var pageRows = <List<List<dynamic>>>[];
    pageRows = chunkList<List<dynamic>>(myProductTableRows, biTableNoOfRows);

    if (row.isNotEmpty) pageRows.add(row);
    for (var i = 0; i < pageRows.length; i++) {
      Widget page = Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(backgroundImageUrl ?? ""),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                BIPageHeader(
                  header: pageTitle!,
                  pageHeaderBackgroundImageUrl: pageHeaderBackgroundImageUrl!,
                ),
                if (pageRows.isNotEmpty &&
                    myProductTableHeader != null &&
                    myProductTableHeader!.isNotEmpty)
                  Padding(
                    padding:
                        EdgeInsets.all(SmartsellSpacingConstants.spacing12),
                    child: BITable(
                      lastRowBold:
                          biTableLastRowBold && i == pageRows.length - 1,
                      rows: pageRows[i],
                      tableHeaders: myProductTableHeader,
                    ),
                  ),
                const Spacer(),
              ],
            ),
          ),
          BIPageFooter(footerImageUrl: footerCornerImage),
        ],
      );

      allPages.add(page);
    }

    return allPages;
  }

  @override
  List<Widget> renderPages(BuildContext context, {List<int>? rowsPerPage}) {
    return build(context);
  }
}
