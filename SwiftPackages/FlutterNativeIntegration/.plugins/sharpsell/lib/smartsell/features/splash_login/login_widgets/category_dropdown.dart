import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';

class CategoryDropDown extends StatelessWidget {
  final List<Map<String, String>> categoryList;

  const CategoryDropDown(this.categoryList, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((LoginViewModel model) => model);
    return ValueListenableBuilder<Map<String, String>?>(
      valueListenable: viewModel.selectedCategory,
      builder: (context, selectedCategory, _) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().doubleXL),
          child: DropdownButton<Map<String, String>>(
            isExpanded: true,
            value: selectedCategory,
            icon: Icon(Icons.arrow_drop_down, color: context.theme.brandPrimaryLight),
            underline: Container(
              height: 1,
              color: context.theme.darkGrey,
            ),
            hint: Center(
              child: Padding(
                padding: EdgeInsets.only(left: SmartsellSpacingConstants().l3,),
                child: const Text("Select"),
              ),
            ),
            onChanged: (Map<String, String>? newSelectedCategory) {
              viewModel.updateSelectedCategory(newSelectedCategory);
            },
            selectedItemBuilder: (BuildContext context) {
              return categoryList.map((Map<String, String> value) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(left: SmartsellSpacingConstants().l3),
                    child: Text(
                      '${value['name']}',
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: context.theme.textTheme.secondaryStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: context.theme.unNamedColor2Deprecated,
                      ),
                    ),
                  ),
                );
              }).toList();
            },
            items: categoryList.map<DropdownMenuItem<Map<String, String>>>((Map<String, String> value) {
              return DropdownMenuItem<Map<String, String>>(
                value: value,
                child: Center(
                  child: Text(
                    '${value['name']}',
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: context.theme.textTheme.secondaryStyle.copyWith(
                      fontSize: 16,
                      color: context.theme.unNamedColor2Deprecated,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
