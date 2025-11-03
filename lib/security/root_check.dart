import 'package:flutter/services.dart';

class RootCheck {
  static const MethodChannel _channel =
  MethodChannel('com.sritindiapvtltd.ysraarogyasri_app.security');

  /// Returns true if device is likely rooted.
  static Future<bool> isDeviceRooted() async {
    try {
      final bool? rooted = await _channel.invokeMethod<bool>('isDeviceRooted');
      return rooted ?? false;
    } on PlatformException catch (_) {
      return false;
    }
  }
}
