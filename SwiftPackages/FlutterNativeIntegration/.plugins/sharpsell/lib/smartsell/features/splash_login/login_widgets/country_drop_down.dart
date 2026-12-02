import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/splash_login/login_view_model.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

class CountryDropDown extends StatelessWidget {
  final List<Country> countryList;

  const CountryDropDown(this.countryList, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((LoginViewModel model) => model);
    return ValueListenableBuilder<Country?>(
      valueListenable: viewModel.selectedCountry,
      builder: (context, selectedCountry, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: DropdownButton<Country>(
            isExpanded: true,
            value: selectedCountry,
            icon: Icon(Icons.arrow_drop_down, color: context.theme.brandPrimaryLight),
            underline: Container(
              height: 1,
              color: context.theme.darkGrey,
            ),
            hint: Center(
              child: Padding(
                padding: EdgeInsets.only(left: SmartsellSpacingConstants().l3,),
                child: const Text("----"),
              ),
            ),
            onChanged: (Country? newSelectedCountry) {
              viewModel.updateSelectedCountry(newSelectedCountry);
            },
            selectedItemBuilder: (BuildContext context) {
              return countryList.map((Country value) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(left: SmartsellSpacingConstants().l3),
                    child: Text(
                      '${value.name} (${value.code})',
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
            items: countryList.map<DropdownMenuItem<Country>>((Country value) {
              return DropdownMenuItem<Country>(
                value: value,
                child: Center(
                  child: Text(
                    '${value.name} (${value.code})',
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
