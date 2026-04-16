// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeImpl _$$HomeImplFromJson(Map<String, dynamic> json) => _$HomeImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      ownerId: json['ownerId'] as String,
      memberIds: (json['memberIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$HomeImplToJson(_$HomeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'ownerId': instance.ownerId,
      'memberIds': instance.memberIds,
    };

_$DeviceImpl _$$DeviceImplFromJson(Map<String, dynamic> json) => _$DeviceImpl(
      id: json['id'] as String,
      tuyaDevId: json['tuyaDevId'] as String,
      homeId: json['homeId'] as String,
      customName: json['customName'] as String,
      category: json['category'] as String,
      isOnline: json['isOnline'] as bool? ?? false,
      status: json['status'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$DeviceImplToJson(_$DeviceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tuyaDevId': instance.tuyaDevId,
      'homeId': instance.homeId,
      'customName': instance.customName,
      'category': instance.category,
      'isOnline': instance.isOnline,
      'status': instance.status,
    };
