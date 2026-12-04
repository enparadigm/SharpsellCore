// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: non_constant_identifier_names

part of 'network_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NetworkStats _$NetworkStatsFromJson(Map<String, dynamic> json) =>
    _NetworkStats(
      stats: DetailedNetworkStats.fromJson(
        json['stats'] as Map<String, dynamic>,
      ),
      quality: (json['quality'] as num).toInt(),
      threshold: Threshold.fromJson(json['threshold'] as String),
      previousThreshold: json['previousThreshold'] == null
          ? null
          : Threshold.fromJson(json['previousThreshold'] as String),
    );

Map<String, dynamic> _$NetworkStatsToJson(_NetworkStats instance) =>
    <String, dynamic>{
      'stats': instance.stats.toJson(),
      'quality': instance.quality,
      'threshold': _$ThresholdEnumMap[instance.threshold]!,
      'previousThreshold': ?_$ThresholdEnumMap[instance.previousThreshold],
    };

const _$ThresholdEnumMap = {
  Threshold.good: 'good',
  Threshold.low: 'low',
  Threshold.veryLow: 'veryLow',
};

_DetailedNetworkStats _$DetailedNetworkStatsFromJson(
  Map<String, dynamic> json,
) => _DetailedNetworkStats(
  latest: LatestStats.fromJson(json['latest'] as Map<String, dynamic>),
  worstVideoReceivePacketLoss: (json['worstVideoRecvPacketLoss'] as num?)
      ?.toDouble(),
  worstVideoSendPacketLoss: (json['worstVideoSendPacketLoss'] as num?)
      ?.toDouble(),
);

Map<String, dynamic> _$DetailedNetworkStatsToJson(
  _DetailedNetworkStats instance,
) => <String, dynamic>{
  'latest': instance.latest.toJson(),
  'worstVideoRecvPacketLoss': ?instance.worstVideoReceivePacketLoss,
  'worstVideoSendPacketLoss': ?instance.worstVideoSendPacketLoss,
};

_LatestStats _$LatestStatsFromJson(Map<String, dynamic> json) => _LatestStats(
  receiveBitsPerSecond: (json['receiveBitsPerSecond'] as num?)?.toDouble(),
  sendBitsPerSecond: (json['sendBitsPerSecond'] as num?)?.toDouble(),
  timestamp: (json['timestamp'] as num?)?.toDouble(),
  videoReceiveBitsPerSecond: (json['videoRecvBitsPerSecond'] as num?)
      ?.toDouble(),
  videoSendBitsPerSecond: (json['videoSendBitsPerSecond'] as num?)?.toDouble(),
  videoReceivePacketLoss: (json['videoRecvPacketLoss'] as num?)?.toDouble(),
  videoSendPacketLoss: (json['videoSendPacketLoss'] as num?)?.toDouble(),
  totalReceivePacketLoss: (json['totalRecvPacketLoss'] as num?)?.toDouble(),
  totalSendPacketLoss: (json['totalSendPacketLoss'] as num?)?.toDouble(),
);

Map<String, dynamic> _$LatestStatsToJson(_LatestStats instance) =>
    <String, dynamic>{
      'receiveBitsPerSecond': ?instance.receiveBitsPerSecond,
      'sendBitsPerSecond': ?instance.sendBitsPerSecond,
      'timestamp': ?instance.timestamp,
      'videoRecvBitsPerSecond': ?instance.videoReceiveBitsPerSecond,
      'videoSendBitsPerSecond': ?instance.videoSendBitsPerSecond,
      'videoRecvPacketLoss': ?instance.videoReceivePacketLoss,
      'videoSendPacketLoss': ?instance.videoSendPacketLoss,
      'totalRecvPacketLoss': ?instance.totalReceivePacketLoss,
      'totalSendPacketLoss': ?instance.totalSendPacketLoss,
    };
