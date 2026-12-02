import 'package:flutter/cupertino.dart';

enum Device { phone, tablet }

class DeviceType {
  Device getDeviceType() {
    final data = MediaQueryData.fromView(WidgetsBinding.instance.window);
    // Android 17 ignores orientation locks at sw >= 600dp. Treat that same
    // cutoff as a tablet so we do not request a lock the OS will drop.
    return data.size.shortestSide < 600 ? Device.phone : Device.tablet;
  }

  bool get isPhone => getDeviceType() == Device.phone;

  bool get isTablet => getDeviceType() == Device.tablet;
}