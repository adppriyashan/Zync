import 'package:zync/src/features/home/domain/entities/home_entities.dart';

abstract class HomeRepository {
  Future<List<Home>> getHomes();
  Future<List<Device>> getDevices(String homeId);
  Future<void> toggleDevice(String deviceId, bool power);
  Stream<List<Device>> watchDevices(String homeId);
}
