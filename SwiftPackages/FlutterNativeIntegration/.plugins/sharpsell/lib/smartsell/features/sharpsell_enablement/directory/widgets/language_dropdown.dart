import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';

class LanguageDropDown extends StatelessWidget {
  const LanguageDropDown({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<DirectoryViewModel>();
    return ValueListenableBuilder<LinkedHashMap<int, Language>>(
      valueListenable: viewModel.languages,
      builder: (_, languageMap, __) {
        return _getDropDownButton(context, languageMap, viewModel);
      },
    );
  }

  Widget _getDropDownButton(
    BuildContext context,
    LinkedHashMap<int, Language> languageMap,
    DirectoryViewModel viewModel,
  ) {
    return GestureDetector(
      onTap: () {
        _showLanguageMenu(context, languageMap, viewModel);
      },
      child: Container(
        padding: EdgeInsets.only(left: SmartsellSpacingConstants().m),
        height: 36,
        decoration: BoxDecoration(
          color: context.theme.brandSecondaryDark,
          borderRadius: BorderRadius.circular(4.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ValueListenableBuilder<Language?>(
              valueListenable: viewModel.selectedLanguage,
              builder: (_, language, __) {
                return Text(
                  viewModel.getDropDownButtonText(language),
                  style: context.theme.textTheme.primaryStyle.copyWith(
                    color: context.theme.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                );
              },
            ),
            Icon(
              Icons.arrow_drop_down,
              size: 25,
              color: context.theme.white,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showLanguageMenu(
    BuildContext context,
    LinkedHashMap<int, Language> languageMap,
    DirectoryViewModel viewModel,
  ) async {
    final Language? selectedValue = await showMenu<Language>(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      context: context,
      elevation: 2,
      items: languageMap.values.map((Language language) {
        return PopupMenuItem<Language>(
          height: 40,
          value: language,
          child: Text(
            viewModel.getDropDownText(language),
            style: context.theme.textTheme.primaryStyle.size(14),
          ),
        );
      }).toList(),
      position: const RelativeRect.fromLTRB(1, 120, 0, 0),
    );
    if (selectedValue != null) {
      viewModel.changeSelectedLanguage(selectedValue);
    }
  }
}
