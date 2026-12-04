// import 'package:flutter/material.dart';
// import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
// import 'package:sharpsell/smartsell/app/config/config.dart';
// import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
// import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
// import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
//
// class ConfigSelector extends StatelessWidget {
//   const ConfigSelector({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: MobileAppBar(
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         title: const Text(
//           "URL Selector",
//           style: TextStyle(color: Colors.black),
//         ),
//       ),
//       body: Center(
//         child: ListView.separated(
//           physics: const BouncingScrollPhysics(),
//           shrinkWrap: true,
//           padding: EdgeInsets.all(SmartsellSpacingConstants().m),
//           itemCount: Config.preDefinedConfigs.length,
//           separatorBuilder: (_, index) => const SizedBox(height: 8),
//           itemBuilder: (_, index) {
//             return _envButton(context, Config.preDefinedConfigs[index]);
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _envButton(BuildContext context, Config config) {
//     return ButtonElevated(
//       onPressed: () {
//         context.preferences.setConfig(config);
//         SharpsellApiService().update(config.baseUrl);
//         // SharpsellRouter.pushNamed(
//         //   SmartsellRouter.login,
//         //   arguments: LoginType.mobile,
//         // );
//       },
//       text: config.env,
//     );
//   }
// }
