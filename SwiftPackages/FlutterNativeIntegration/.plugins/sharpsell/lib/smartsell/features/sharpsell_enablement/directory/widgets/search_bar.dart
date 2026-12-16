import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/language_dropdown.dart';
import 'package:sharpsell_design_library/app/app.dart';

class SearchBar extends StatefulWidget {
  const SearchBar({
    Key? key,
  }) : super(key: key);

  @override
  _SearchBarState createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<DirectoryViewModel>();
    return Material(
      elevation: 6,
      color: context.theme.white,
      shadowColor: context.theme.smallShadow.color,
      child: Padding(
        padding: EdgeInsets.only(
            bottom: SmartsellSpacingConstants.spacing8,
            top: SmartsellSpacingConstants.spacing8),
        child: Row(
          children: <Widget>[
            SizedBox(width: SmartsellSpacingConstants.spacing24),
            Expanded(
              child: AppSearchBar(
                  onTextChanged: (value) {
                    viewModel.search(value);
                  },
                  controller: viewModel.searchController,
                  hintText: 'What are you looking for?',
                ),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: viewModel.showLanguageFilter,
              builder: (_, showLanguageFilter, __) {
                if (showLanguageFilter) {
                  return Row(
                    children: [
                      SizedBox(width: SmartsellSpacingConstants.spacing8),
                      const LanguageDropDown(),
                    ],
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
            SizedBox(width: SmartsellSpacingConstants.spacing24),
          ],
        ),
      ),
    );
  }
}
