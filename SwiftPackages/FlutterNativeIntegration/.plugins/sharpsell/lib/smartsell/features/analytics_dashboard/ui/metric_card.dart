import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sharpsell/smartsell/app/common_widgets/shimer_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

import 'package:sharpsell/smartsell/features/analytics_dashboard/models/metric.dart';
import 'package:sharpsell/smartsell/features/analytics_dashboard/ui/widgets.dart';

class MetricCard extends StatelessWidget {
  const MetricCard({
    required this.metricName,
    required this.currentValue,
    required this.previousValue,
    required this.isLoading,
    this.metricType,
    Key? key,
  }) : super(key: key);

  final double currentValue;
  final double previousValue;
  final String metricName;
  final MetricType? metricType;
  final bool isLoading;

  double? get percentageChange => previousValue != 0
      ? (currentValue - previousValue) / previousValue
      : null;

  @override
  Widget build(BuildContext context) {
    return SimpleCard(
        child: Padding(
      padding: EdgeInsets.symmetric(vertical: SmartsellSpacingConstants().l1, horizontal: SmartsellSpacingConstants().m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerWidget(
            isLoading: isLoading,
            child: Text(
              metricName,
              style: context.theme.textTheme.paragraph1Dark,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants().s),
          ShimmerWidget(
            isLoading: isLoading,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  metricType == MetricType.currency
                      ? currentValue.asCurrency
                      : metricType == MetricType.percentage
                          ? currentValue.asPercentage
                          : '${currentValue.toInt()}',
                  style: context.theme.textTheme.heading1Dark,
                ),
                SizedBox(width: SmartsellSpacingConstants().s),
                SvgPicture.asset(
                  'assets/analytics_dashboard/target.svg',
                  color: context.theme.unNamedColor5Deprecated,
                  height: 12,
                  width: 12,
                  package: 'sharpsell',
                ),
                SizedBox(width: SmartsellSpacingConstants().doubleXS),
                Text(
                  metricType == MetricType.currency
                      ? previousValue.asCurrency
                      : metricType == MetricType.percentage
                          ? previousValue.asPercentage
                          : '${previousValue.toInt()}',
                  style: context.theme.textTheme.paragraph2Dark.copyWith(
                    color: context.theme.unNamedColor5Deprecated.withOpacity(0.7),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants().xS),
          ShimmerWidget(
            isLoading: isLoading,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/analytics_dashboard/trend.svg',
                  package: 'sharpsell',
                  color: context.theme.unNamedColor5Deprecated.withOpacity(0.7),
                ),
                SizedBox(width: SmartsellSpacingConstants().xS),
                Text(
                  percentageChange == null
                      ? '∞'
                      : (percentageChange!.abs() * 100).toInt().asPercentage,
                  style: context.theme.textTheme.paragraph2Dark.copyWith(
                    fontSize: percentageChange == null ? 15 : 10,
                    color: percentageChange == null
                        ? context.theme.darkGrey
                        : percentageChange! > 0
                            ? context.theme.unNamedColor6Deprecated
                            : context.theme.unNamedColor7Deprecated,
                  ),
                ),
                if (percentageChange != null)
                  percentageChange! > 0
                      ? Icon(
                          Icons.arrow_drop_up_rounded,
                          color: context.theme.unNamedColor6Deprecated,
                        )
                      : Icon(
                          Icons.arrow_drop_down_rounded,
                          color: context.theme.unNamedColor7Deprecated,
                        ),
              ],
            ),
          ),
        ],
      ),
    ),);
  }
}
