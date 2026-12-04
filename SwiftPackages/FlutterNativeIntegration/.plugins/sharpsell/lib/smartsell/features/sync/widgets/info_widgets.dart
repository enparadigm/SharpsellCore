import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';

class InfoLogout extends StatefulWidget {
  InfoLogout({Key? key}) : super(key: key);

  @override
  _InfoLogoutState createState() => _InfoLogoutState();
}

class _InfoLogoutState extends State<InfoLogout> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryPopup(
      child: AlertDialog(
        content: Text(
          Config.isSdk
              ? "Session Expired \n\nTo continue, please reopen the app. Thank you!"
              : "You have been logged out.",
        ),
        actions: <Widget>[
          PointerInterceptor(
            child: SharpsellButton(
              label: 'OK',
              hierarchy: ButtonHierarchy.text,
              onPressed: () async {
                Log.i("Sharpsell - In SDK user have been logged out ");
                await Logout.logout(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}

String getAppStoreAppId() {
  const String appStoreAppId =
  // START APPSTOREAPPID *
  ""
  // END APPSTOREAPPID *
      ;
  return appStoreAppId;
}
