
import 'flutter_homewidget_sample_platform_interface.dart';

class FlutterHomewidgetSample {
  Future<String?> getPlatformVersion() {
    return FlutterHomewidgetSamplePlatform.instance.getPlatformVersion();
  }
}
