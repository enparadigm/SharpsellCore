import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/analytics_dashboard/models/metric.dart';
import 'package:sharpsell/smartsell/features/analytics_dashboard/ui/metric_card.dart';

class PerformanceSnapshotCard extends StatefulWidget {
  const PerformanceSnapshotCard({
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
    required this.orgId,
    Key? key,
  }) : super(key: key);

  final String accessToken;
  final String refreshToken;
  final String userId;
  final String orgId;

  @override
  _PerformanceSnapshotCardState createState() =>
      _PerformanceSnapshotCardState();
}

class _PerformanceSnapshotCardState extends State<PerformanceSnapshotCard> {
  bool didRequestComplete = false;
  List<Metric>? metrics;

  @override
  void initState() {
    init();

    super.initState();
  }

  Future<void> init() async {
    //todo: Add Https URL
    metrics = await fetchMetrics(
        accessToken: widget.accessToken,
        refreshToken: widget.refreshToken,
        userId: widget.userId,
        orgId: widget.orgId,);
    setState(() {
      didRequestComplete = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return !didRequestComplete
        ? buildSnapShot(context, _getDummyMetrics(), isLoading: true)
        : metrics != null
            ? buildSnapShot(context, metrics!, isLoading: false)
            : const Text('Something went wrong. please login again');
  }
}

Widget buildSnapShot(
  BuildContext context,
  List<Metric> metrics, {
  required bool isLoading,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < metrics.length; i = i + 2)
        metrics.length == i + 1
            ? MetricCard(
                currentValue: metrics[i].currentValue,
                previousValue: metrics[i].previousValue,
                metricName: metrics[i].name,
                metricType: metrics[i].type,
                isLoading: isLoading,
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: MetricCard(
                      currentValue: metrics[i].currentValue,
                      previousValue: metrics[i].previousValue,
                      metricName: metrics[i].name,
                      metricType: metrics[i].type,
                      isLoading: isLoading,
                    ),
                  ),
                  Expanded(
                    child: MetricCard(
                      currentValue: metrics[i + 1].currentValue,
                      previousValue: metrics[i + 1].previousValue,
                      metricName: metrics[i + 1].name,
                      metricType: metrics[i + 1].type,
                      isLoading: isLoading,
                    ),
                  ),
                ],
              ),
    ],
  );
}

List<Metric> _getDummyMetrics() {
  return [
    Metric(
      name: "Presentations Shared",
      currentValue: 1000,
      previousValue: 500,
      type: MetricType.number,
    ),
    Metric(
      name: "Posters Shared",
      currentValue: 1000,
      previousValue: 500,
      type: MetricType.number,
    ),
    Metric(
      name: "Premiums Proposed",
      currentValue: 100000,
      previousValue: 50000,
      type: MetricType.currency,
    ),
  ];
}
