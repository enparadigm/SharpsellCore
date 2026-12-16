import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class ErrorPopupCard extends StatelessWidget {
  final String title;
  final List<Widget> contents;
  final VoidCallback onButtonPressed;

  const ErrorPopupCard({
    required this.title,
    required this.onButtonPressed,
    required this.contents,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Card(
          borderOnForeground: false,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
          padding: const EdgeInsets.symmetric(vertical: 36),
          child: Column(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10, top: 15),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: context.theme.textTheme.heading2Dark,
                    ),
                  ),
                  ...contents,
                ],
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 40, bottom: 9),
                  child: SharpsellButton(
                    label: "OK",
                    hierarchy: ButtonHierarchy.filled,
                    onPressed: onButtonPressed,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),],
    );
  }
}
