import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tuya_home_sdk_flutter/tuya_home_sdk_flutter.dart';

/// Global provider for the Tuya SDK instance.
/// Using a simple [Provider] rather than code-gen to avoid
/// generating a part file for a single-line provider.
final tuyaSdkProvider = Provider<TuyaHomeSdkFlutter>((ref) {
  return TuyaHomeSdkFlutter.instance;
});
