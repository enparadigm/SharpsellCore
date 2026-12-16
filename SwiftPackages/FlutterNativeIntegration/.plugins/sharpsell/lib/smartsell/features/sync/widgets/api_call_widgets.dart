import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

class ApiCallStart extends StatelessWidget {
  const ApiCallStart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Final touches coming together now!"),
          SizedBox(height: SmartsellSpacingConstants().l5),
          LinearProgressIndicator(
            backgroundColor: context.theme.darkGrey.withOpacity(0.5),
            valueColor: AlwaysStoppedAnimation<Color>(
              context.theme.brandSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}

class ApiCallFail extends StatefulWidget {
  final Function(String) onPop;

  const ApiCallFail({Key? key, required this.onPop}) : super(key: key);

  @override
  State<ApiCallFail> createState() => ApiCallFailState();
}

class ApiCallFailState extends State<ApiCallFail> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (await SharpsellApiService().isInternetConnected()) {
        widget.onPop("");
      } else {
        widget.onPop("");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }
}
