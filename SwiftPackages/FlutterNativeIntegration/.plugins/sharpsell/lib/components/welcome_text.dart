import 'package:flutter/material.dart';
import 'package:sharpsell/components/new_home_screen/background_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/shimer_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';

class WelcomeText extends StatelessWidget {
  final WelcomeConfig? data;
  final bool isInitState;
  final double? cornerRadius;
  final List<BoxShadow>? shadow;

  const WelcomeText({
    Key? key,
    required this.data,
    required this.isInitState,
    this.cornerRadius,
    this.shadow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (data == null) {
      return Container();
    }

    return ShimmerWidget(
      isLoading: isInitState,
      child: Container(
        decoration: (BackgroundHelper.getDecoration(
                    data!.backgroundColor ?? 'transparent', context) ??
                BoxDecoration(color: Colors.transparent))
            .copyWith(
          borderRadius: BorderRadius.all(Radius.circular(cornerRadius ?? 8)),
          boxShadow: shadow,
        ),
        padding: EdgeInsets.symmetric(
          vertical: SmartsellSpacingConstants.spacing12,
        ),
        child: Center(
          child: Column(
            children: [
              ValueListenableBuilder<UserSignature?>(
                valueListenable: context.appModel.userSignature,
                builder: (_, userSignature, __) {
                  return Text(
                    userSignature
                            ?.replaceSignaturePlaceHolders(data!.heading) ??
                        data!.heading,
                    style: context.theme.textTheme.heading2Dark.copyWith(
                      color: BackgroundHelper.getColor(
                          data!.fontColor ?? 'dark', context),
                    ),
                    textAlign: TextAlign.center,
                  );
                },
              ),
              SizedBox(height: SmartsellSpacingConstants.spacing4),
              Text(
                data!.description,
                style: context.theme.textTheme.paragraph1Dark.copyWith(
                  color: BackgroundHelper.getColor(
                      data!.fontColor ?? 'dark', context),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
