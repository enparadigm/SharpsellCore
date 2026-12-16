import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class ThreePaneCenterScreen extends StatelessWidget {
  final Widget topHeadingSection;
  final Widget boldHeadingSection;
  final Widget bodySection;

  const ThreePaneCenterScreen({
    Key? key,
    required this.topHeadingSection,
    required this.boldHeadingSection,
    required this.bodySection,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SmartsellSpacingConstants().l4,),
        Row(
          children: [
            const Expanded(
              flex: 77,
              child: SizedBox(),
            ),
            Expanded(
              flex: 460,
              child: topHeadingSection,
            ),
            const Expanded(
              flex: 145,
              child: SizedBox(),
            ),
          ],
        ),
        Expanded(
          child: Row(
            children: [
              const Expanded(
                flex: 77,
                child: SizedBox(),
              ),
              Expanded(
                flex: 460,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    boldHeadingSection,
                    SizedBox(height: SmartsellSpacingConstants().l1),
                    Row(
                      children: [
                        Expanded(flex: 2, child: bodySection),
                        const Expanded(child: SizedBox()),
                      ],
                    ),
                  ],
                ),
              ),
              const Expanded(
                flex: 145,
                child: SizedBox(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
