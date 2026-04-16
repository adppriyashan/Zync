import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_entities.freezed.dart';
part 'home_entities.g.dart';

@freezed
class Home with _$Home {
  const factory Home({
    required String id,
    required String name,
    required String ownerId,
    @Default([]) List<String> memberIds,
  }) = _Home;

  factory Home.fromJson(Map<String, dynamic> json) => _$HomeFromJson(json);
}

@freezed
class Device with _$Device {
  const factory Device({
    required String id,
    required String tuyaDevId,
    required String homeId,
    required String customName,
    required String category, // 'light', 'plug', 'switch', etc.
    @Default(false) bool isOnline,
    @Default({}) Map<String, dynamic> status, // Real-time state (e.g., {'power': true, 'brightness': 50})
  }) = _Device;

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
}
