import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';

enum MetricType { number, currency, percentage }

extension MetricTypeHelpers on MetricType {
  String? get ref => name;

  static final Map<String, MetricType> _lookupRefs = {
    for (var metricType in MetricType.values)
      metricType.ref!.toLowerCase(): metricType,
  };

  static MetricType? fromRef(String ref) {
    return _lookupRefs[ref.toLowerCase()];
  }
}

class Metric {
  Metric({
    required this.name,
    required this.currentValue,
    required this.previousValue,
    required this.type,
  });

  String name;
  double currentValue;
  double previousValue;

  double get percentageChange => (currentValue - previousValue) / previousValue;
  MetricType? type;
}

Future<List<Metric>?>? fetchMetrics({
  required String accessToken,
  required String refreshToken,
  required String userId,
  required String orgId,
}) async {
  try {
    // const url = 'https://enp-analytics-api.herokuapp.com/fetchMetricsByManager';
    const url = 'http://13.233.215.27/fetchMetricsByManager';

    final headers = {
      'access_token': accessToken,
      'refresh_token': refreshToken,
    };

    final body = {
      'org_slug': orgId,
      'manager_id': userId,
      'start_date':
          DateTime.now().subtract(const Duration(days: 7)).toIso8601String(),
      'end_date': DateTime.now().toIso8601String(),
      'timestamp': DateTime.now().toUtc().toString(),
    };

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );

    if (response.statusCode == 200) {
      final metricsList =
          json.decode(response.body)['aggregates'] as List<dynamic>;

      // Log.d(json.decode(response.body));

      final metrics = <Metric>[];
      for (final e in metricsList) {
        if(e['name'] == 'Premiums Proposed')
          {
            e['name'] = 'Proposal Value';
          }
        final metric = Metric(
          name: e['name'] as String,
          currentValue: (e['current_window_value'] as int).toDouble(),
          previousValue: (e['previous_window_value'] as int).toDouble(),
          type: MetricTypeHelpers.fromRef(e['type'] as String),
        );
        metrics.add(metric);
      }
      return metrics;
    } else {
      return null;
    }
  } catch (exception) {
    Log.d('something went wrong while fetching analytics metrics $exception');
  }
  return null;
}
