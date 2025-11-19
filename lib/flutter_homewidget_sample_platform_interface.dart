import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_homewidget_sample_method_channel.dart';

abstract class FlutterHomewidgetSamplePlatform extends PlatformInterface {
  /// Constructs a FlutterHomewidgetSamplePlatform.
  FlutterHomewidgetSamplePlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterHomewidgetSamplePlatform _instance = MethodChannelFlutterHomewidgetSample();

  /// The default instance of [FlutterHomewidgetSamplePlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterHomewidgetSample].
  static FlutterHomewidgetSamplePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterHomewidgetSamplePlatform] when
  /// they register themselves.
  static set instance(FlutterHomewidgetSamplePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
