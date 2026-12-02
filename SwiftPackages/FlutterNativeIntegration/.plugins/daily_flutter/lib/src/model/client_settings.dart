// © 2022 Daily, Co. All Rights Reserved

import 'package:freezed_annotation/freezed_annotation.dart';

import 'input.dart';
import 'publishing.dart';
import 'update.dart';

part 'client_settings.freezed.dart';
part 'client_settings.g.dart';

/// Used for updating a client's input and/or publishing settings.
@Freezed(toJson: true)
abstract class ClientSettingsUpdate with _$ClientSettingsUpdate implements Update<ClientSettingsUpdate> {
  /// Update client settings with specific values.
  const factory ClientSettingsUpdate.set({
    Update<InputSettingsUpdate>? inputs,
    Update<PublishingSettingsUpdate>? publishing,

    /// Settings for the connection to the SFU. Only used when joining.
    ConnectionSettings? connection,
  }) = _ClientSettingsUpdate;

  /// Restore client settings to their default values
  static const Update<ClientSettingsUpdate> fromDefaults = UpdateFromDefaults.instance;
}

/// Settings for the connection to the SFU, applied when joining and when reconnecting.
@Freezed(toJson: true)
abstract class ConnectionSettings with _$ConnectionSettings {
  const factory ConnectionSettings({
    /// Your expected download bandwidth, in bits/s, between 30000 and 4294967295. The SFU starts
    /// its estimate of what it can send you from this value (1000000 by default), which also sets
    /// the first target bitrate other participants get.
    int? initialReceiveBitrate,
  }) = _ConnectionSettings;
}
