import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_analytics/device_info.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/database/analytics_events.dart';
import 'package:sharpsell/smartsell/database/dao/analytics_dao.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/aes_util.dart';

/// Analytics is a singleton class which subscribe to the stream
/// Class provides a [controller] with the stream it controls.
/// This controller allows sending data, error and done events on its [stream].
/// This class can be used to create a simple stream that others can listen on, and to push events to that stream.
class SharpsellAnalytics {
  final List<String> _failedDestinations = [];
  final AnalyticsDao _dao = AnalyticsDao(OpenAnalyticsDb.db);
  final LmsTrackDao _lmsTrackDao = LmsTrackDao(OpenAnalyticsDb.db);
  String? _userId;
  final Map<String, String> _userProperties = {};
  final _deviceData = DeviceInfo();
  static final SharpsellAnalytics _singleton = SharpsellAnalytics._internal();

  factory SharpsellAnalytics() => _singleton;

  /// LMS Track endpoint URL for direct events (same payload as regular analytics).
  static String lmsTrackEndpointUrl = '${SharpsellPreference().getConfig()!.baseUrl}/lms/v1/track';

  static const String _lmsxSystemSetupPlugin = 'lmsx_system_setup';

  static bool get _isLmsTrackEnabled =>
      Config.isPluginEnabled(pluginName: _lmsxSystemSetupPlugin);

  //Calling the analytics api every 60 sec to upload the recorded events
  final Duration _dispatchWindow = const Duration(seconds: 60);

  SharpsellAnalytics._internal() {
    if (Analytics.isAnalyticsEnabled) _periodicBatchDispatch();
  }

  void _periodicBatchDispatch() {
    Timer.periodic(_dispatchWindow, (timer) async {
      await uploadLmsTrackDataToServer();
      await uploadAnalyticsDataToServer();
    });
  }

  /// LMS Track batch: get first 50 from LMS Track table, POST to LMS Track URL, mark and delete uploaded.
  Future<void> uploadLmsTrackDataToServer() async {
    if (!Analytics.isAnalyticsEnabled || !_isLmsTrackEnabled) return;
    Log.d('Sharpsell - Updating LMS Track events to server');
    if (!await SharpsellApiService().isInternetConnected()) {
      Log.d(
        'Sharpsell - User offline. Aborting LMS Track upload. Retrying in ${_dispatchWindow.inSeconds} seconds',
      );
      return;
    }
    final dispatchBatch = await _lmsTrackDao.getFirst50Events();
    if (dispatchBatch.isEmpty) {
      Log.d('Sharpsell - LMS Track event queue is empty');
      return;
    }
    try {
      final success = await _sendToLmsTrackRemotes(dispatchBatch);
      if (success) {
        _lmsTrackDao.deleteUploadedEvents();
        Log.i(
          'Sharpsell - LMS Track analytics updated successfully - dispatched ${dispatchBatch.length} events',
        );
      }
    } catch (e) {
      Log.e('Sharpsell - LMS Track dispatch failed. Error - $e');
    }
  }

  Future<bool> _sendToLmsTrackRemotes(List<LmsTrackEvent> payloads) async {
    await _deviceData.getDeviceInfo();
    bool success = false;
    final List<Map> data = [];
    for (final payload in payloads) {
      final Map<String, dynamic> json = jsonDecode(payload.content) as Map<String, dynamic>;
      data.add(json);
    }
    try {
      success = await _sendToRemote(lmsTrackEndpointUrl, data);
    } catch (e) {
      Log.e('Sharpsell - LMS Track remote send failed. Error - $e');
    }
    if (success) {
      for (final payload in payloads) {
        _lmsTrackDao.markAsUploaded(target: payload.content);
      }
    }
    return success;
  }

  Future<void> uploadAnalyticsDataToServer() async {
    if (Analytics.isAnalyticsEnabled) {
      Log.d('Sharpsell - Updating sharpsell analytic events to server(s)');
      if (!await SharpsellApiService().isInternetConnected()) {
        Log.d(
          'Sharpsell - User offline. Aborting event upload to server. Retrying in ${_dispatchWindow.inSeconds} seconds',
        );
        return;
      }
      final dispatchBatch = await _dao.getFirst50Events();
      if (dispatchBatch.isEmpty) {
        Log.d('Sharpsell - Sharpsell analytics event queue is empty. No record found in data base');
        return;
      }

      try {
        final success = await _sendToAllRemotes(dispatchBatch);
        if (success) {
          _dao.deleteUploadedEvents();
          Log.i(
              'Sharpsell - Sharpsell analytics updated successfully - dispatched ${dispatchBatch.length} events');
        }
      } catch (e) {
        Log.e('Sharpsell - Sharpsell analytics dispatch failed. Error - $e');
        Log.w(
          'Sharpsell - Sharpsell analytics first Payload in _dispatchPayloads ${dispatchBatch.first.toJsonString()}',
        );
      }
    }
  }

  Future<bool> uploadDirectAnalyticsDataToServer(Event event) async {
    if (Analytics.isAnalyticsEnabled) {
      Log.d('Sharpsell - Updating sharpsell analytic events to server(s)');
      if (!await SharpsellApiService().isInternetConnected()) {
        Log.d(
          'Sharpsell - User offline. Aborting event upload to server. Retrying in ${_dispatchWindow.inSeconds} seconds',
        );
        return false;
      }

      try {
        await _deviceData.getDeviceInfo();
        bool success = false;
        final List<Map> data = [jsonDecode(event.content) as Map<String, dynamic>];
        final List<String> analyticsUploadEndpoints =
            SharpsellPreference().getSharpsellAnalyticsDestinations();
        Log.d("Sharpsell - In house analytics endpoint - $analyticsUploadEndpoints");
        for (final destination in analyticsUploadEndpoints) {
          final res = await _sendToRemote(destination, data);
          if (!res) _failedDestinations.add(destination);
          success = success || res;
        }

        if (!success) {
          if (_isLmsTrackEnabled) {
            _lmsTrackDao.insertEvent(event.content);
          }
          return false;
        }

        if (_isLmsTrackEnabled) {
          try {
            final lmsSuccess = await _sendToRemote(lmsTrackEndpointUrl, data);
            if (!lmsSuccess) {
              _lmsTrackDao.insertEvent(event.content);
            }
          } catch (e) {
            Log.e('Sharpsell - LMS Track direct send failed. Error - $e');
            _lmsTrackDao.insertEvent(event.content);
          }
        }

        return true;
      } catch (e) {
        Log.e('Sharpsell - Sharpsell analytics dispatch failed. Error - $e');
        Log.w(
          'Sharpsell - Sharpsell analytics first Payload in _dispatchPayloads ${event.toJsonString()}',
        );
        return false;
      }
    } else {
      return false;
    }
  }

  Future<bool> _sendToAllRemotes(List<Event> payloads) async {
    await _deviceData.getDeviceInfo();
    bool success = false;
    final List<Map> data = [];
    for (final payload in payloads) {
      final Map<String, dynamic> eventsJson = jsonDecode(payload.content) as Map<String, dynamic>;
      data.add(eventsJson);
    }
    final List<String> analyticsUploadEndpoints =
        SharpsellPreference().getSharpsellAnalyticsDestinations();
    Log.d("Sharpsell - In house analytics endpoint - $analyticsUploadEndpoints");
    for (final destination in analyticsUploadEndpoints) {
      final res = await _sendToRemote(destination, data);
      if (!res) _failedDestinations.add(destination);
      success = success || res;
    }

    if (success) {
      for (final payload in payloads) {
        _dao.markAsUploaded(target: payload.content);
      }
    }

    return success;
  }

  Future<bool> _sendToRemote(
    String destination,
    List<Map> payloads,
  ) async {
    if (_userId == null) {
      final loginData = SharpsellPreference().getLoginNewData();
      if (loginData != null) {
        setUserId(id: loginData.user.id);
      } else {
        throw Exception("User ID is null in login response");
      }
    }
    for (final payload in payloads) {
      payload.update(
        'core_user_id',
        (value) => value == null || value.toString().trim().isEmpty ? _userId : value,
        ifAbsent: () => _userId,
      );
    }

    http.StreamedResponse? response;
    bool success = false;
    try {
      final request = http.MultipartRequest('POST', Uri.parse(destination));
      final String? accessToken = SharpsellPreference().getAccessToken();
      if (accessToken != null) {
        request.fields.addAll({
          'access_token': accessToken,
          'events': AESUtil().encrypt(jsonEncode(payloads), useSubdomainKey: true),
        });
        response = await request.send();
        final respBody = jsonDecode(await response.stream.bytesToString());
        if (response.statusCode == 200 && respBody['success'] as bool) {
          Log.d("Sharpsell - API call successful for $destination\nAPI Response for: $respBody");
          success = true;
        } else {
          Log.d("Sharpsell - API call unsuccessful for $destination\nAPI Response: $respBody");
          final errorMessage = respBody['message'];
          throw Exception(errorMessage);
        }
        return success;
      } else {
        Log.e("Sharpsell - Token is null on sharpsell analytics network call");
      }
    } catch (e) {
      Log.e(
        'Sharpsell - Pushing Sharpsell analytics event to remote failed for destination - $destination\n and payload - $payloads \n error - $e\nresponse - ${jsonDecode(
          await response?.stream.bytesToString() ?? "",
        )}',
      );
    }
    return success;
  }

  /// Use this method to set user properties that will be sent
  /// in the `user_properties` paramter of the payload as key-value pairs.
  void setUserProperty({required String name, required String property}) {
    _userProperties[name] = property;
  }

  void setClientDataToUserProperty() {
    const clientMetaData = 'client_meta_data';
    try {
      _userProperties[clientMetaData] = jsonEncode(SharpsellPreference().getClientDataJson() ?? {});
    } catch (e) {
      Log.e('Sharpsell - Failed to encode client_data in user Properties on analytics');
      _userProperties[clientMetaData] = '';
    }
  }

  /// User this method to set the `user id` that will be sent as
  /// the `user_id` parameter of the payload
  void setUserId({required String id}) {
    _userId = id;
    Log.d('Sharpsell - Sharpsell analytics setting user id -> $_userId');
  }

  /// logEvent() to be called to send the data [name,parameters]
  /// [Listeners] recieves this data event
  void logEvent(String name, Map<String, dynamic> parameters) {
    _deviceData.getDeviceInfo();
    setClientDataToUserProperty();
    final event = _Event(name: name, parameters: parameters);
    final payload = _Payload(
      timestamp: DateTime.now().toLocal().toString(),
      event: event,
      // appId: const String.fromEnvironment('appId'),
      userId: _userId ?? "",
      userProperties: _userProperties,
      os: _deviceData.os,
      device: _deviceData.device,
      platform: _deviceData.platform,
    );
    AnalyticsDao(OpenAnalyticsDb.db).insertEvent(jsonEncode(payload.asMap));
  }

  Future<void> sendEvent(String name, Map<String, dynamic> parameters) async {
    _deviceData.getDeviceInfo();
    setClientDataToUserProperty();
    final event = _Event(name: name, parameters: parameters);
    final payload = _Payload(
      timestamp: DateTime.now().toLocal().toString(),
      event: event,
      // appId: const String.fromEnvironment('appId'),
      userId: _userId ?? "",
      userProperties: _userProperties,
      os: _deviceData.os,
      device: _deviceData.device,
      platform: _deviceData.platform,
    );

    bool success = await uploadDirectAnalyticsDataToServer(
        Event(id: 0, content: jsonEncode(payload.asMap), isUploaded: false));
    if (!success) {
      AnalyticsDao(OpenAnalyticsDb.db).insertEvent(jsonEncode(payload.asMap));
    }
  }
}

class _Payload {
  String timestamp;
  Map<String, String>? userProperties;
  String? os;
  String? platform;
  String? device;
  String userId;

  // String? appId;
  _Event? event;

  _Payload({
    required this.timestamp,
    required this.userId,
    // this.appId,
    this.userProperties,
    this.os,
    this.platform,
    this.device,
    this.event,
  });

  Map<String, dynamic> get asMap {
    return <String, dynamic>{
      'triggered_at': timestamp,
      'platform': platform,
      'device': device,
      'os': os,
      'name': event?.name,
      'data': event?.parameters,
      'user_details': userProperties,
      'core_user_id': userId,
    };
  }
}

class _Event {
  String? name;
  Map<String, dynamic>? parameters;

  _Event({required this.name, required this.parameters});

  Map<String, dynamic> get asMap {
    return <String, dynamic>{
      'name': name,
      'property': parameters,
    };
  }
}
