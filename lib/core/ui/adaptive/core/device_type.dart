import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';

import 'platform_utils.dart';

enum DeviceType { phone, tablet, desktop, foldable, watch }

class DeviceInfo {
  static Future<DeviceType> getDeviceType(BuildContext context) async {
    final deviceInfo = DeviceInfoPlugin();

    if (PlatformUtils.isWeb) return DeviceType.desktop;

    if (PlatformUtils.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      final size = MediaQuery.sizeOf(context);
      final shortestSide = size.shortestSide;
      return shortestSide < 600 ? DeviceType.phone : DeviceType.tablet;
    }

    if (PlatformUtils.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return iosInfo.model.toLowerCase().contains('ipad')
          ? DeviceType.tablet
          : DeviceType.phone;
    }

    return DeviceType.desktop;
  }

  static Future<bool> isFoldable() async {
    if (!PlatformUtils.isAndroid) return false;
    try {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      // Check system features for foldable
      final features = androidInfo.systemFeatures;
      return features.contains('android.hardware.folding') ||
          features.contains('android.hardware.type.foldable');
    } catch (e) {
      return false;
    }
  }
}
