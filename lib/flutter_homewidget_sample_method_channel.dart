import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_homewidget_sample_platform_interface.dart';

/// An implementation of [FlutterHomewidgetSamplePlatform] that uses method channels.
class MethodChannelFlutterHomewidgetSample extends FlutterHomewidgetSamplePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_homewidget_sample');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
