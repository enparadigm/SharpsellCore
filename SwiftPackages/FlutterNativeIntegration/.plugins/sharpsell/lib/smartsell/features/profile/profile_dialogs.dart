import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/profile/profile_details_screen.dart';
import 'package:sharpsell/smartsell/features/profile/profile_model.dart';
import 'package:sharpsell/smartsell/features/profile/profile_screen.dart';

Future<void> showProfileOptionsDialog(BuildContext context) {
  return showDialog(
    context: context,
    useRootNavigator: false,
    barrierColor: context.theme.transparent,
    builder: (BuildContext context) {
      return Provider<ProfileModel>(
        create: (c) => ProfileModel(),
        child: Material(
          type: MaterialType.transparency,
          child: Align(
            alignment: Alignment.topRight,
            child: PointerInterceptor(
              child: Container(
                margin: EdgeInsets.only(top: 0.9 * kToolbarHeight, right: SmartsellSpacingConstants().s),
                decoration: BoxDecoration(
                  color: context.theme.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: context.theme.black.withOpacity(0.3),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: const ProfileScreen(showAsDialog: true),
              ),
            ),
          ),
        ),
      );
    },
  );
}

void showEditProfileDialog(BuildContext context) {
  showDialog(
    context: context,
    useRootNavigator: false,
    builder: (BuildContext context) {
      return Provider<ProfileModel>(
        create: (c) => ProfileModel(),
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          child: PointerInterceptor(child: const ProfileDetailsScreen(showAsDialog: true)),
        ),
      );
    },
  );
}
