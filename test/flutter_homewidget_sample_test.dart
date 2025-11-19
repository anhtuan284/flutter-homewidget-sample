import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_homewidget_sample/flutter_homewidget_sample.dart';
import 'package:flutter_homewidget_sample/flutter_homewidget_sample_platform_interface.dart';
import 'package:flutter_homewidget_sample/flutter_homewidget_sample_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterHomewidgetSamplePlatform
    with MockPlatformInterfaceMixin
    implements FlutterHomewidgetSamplePlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterHomewidgetSamplePlatform initialPlatform = FlutterHomewidgetSamplePlatform.instance;

  test('$MethodChannelFlutterHomewidgetSample is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterHomewidgetSample>());
  });

  test('getPlatformVersion', () async {
    FlutterHomewidgetSample flutterHomewidgetSamplePlugin = FlutterHomewidgetSample();
    MockFlutterHomewidgetSamplePlatform fakePlatform = MockFlutterHomewidgetSamplePlatform();
    FlutterHomewidgetSamplePlatform.instance = fakePlatform;

    expect(await flutterHomewidgetSamplePlugin.getPlatformVersion(), '42');
  });
}
