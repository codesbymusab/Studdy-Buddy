import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/loading_indicator.dart';
import 'package:studdy_buddy/features/analytics/controllers/analytics_controller.dart';
import 'package:studdy_buddy/features/analytics/models/day_Activity.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class WeeklyActivityChart extends StatelessWidget {
  const WeeklyActivityChart({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context.read<AnalyticsController>().calculateWeeklyActivity(),

      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasData) {
          List<DayActivity> durations = asyncSnapshot.data!;
          double maxDur = getMax(durations);
          return BarChart(
            BarChartData(
              minY: 0,

              gridData: FlGridData(show: false),
              barGroups: durations
                  .map(
                    (act) => groupData(context, x: act.dayNo, y: act.duration),
                  )
                  .toList(),

              borderData: borderData(context),
              titlesData: titlesData(),
              barTouchData: touchData(),
            ),
          );
        } else {
          return LoadingIndicator();
        }
      },
    );
  }

  BarChartGroupData groupData(
    BuildContext context, {
    required int x,
    required double y,
  }) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [primaryColor(context), primaryLightColor(context)],
          ),
          toY: y,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            fromY: 0,
            color: Colors.white54,
            toY: 45,
          ),
        ),
      ],
    );
  }

  BarTouchData touchData() {
    return BarTouchData(
      enabled: true,

      touchTooltipData: BarTouchTooltipData(
        getTooltipColor: (group) => Colors.white,
        tooltipMargin: 2,
      ),
    );
  }

  FlTitlesData titlesData() {
    return FlTitlesData(
      show: true,
      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(
        axisNameSize: 20,
        axisNameWidget: Text(
          'Daily Activity (mins)',
          style: TextStyle(color: Colors.black),
        ),
        sideTitles: SideTitles(showTitles: true, getTitlesWidget: getTitles),
      ),
    );
  }

  FlBorderData borderData(BuildContext context) {
    return FlBorderData(
      show: false,
      border: Border.all(color: elevationColor(context), width: 1.5),
    );
  }
}

Widget getTitles(double value, TitleMeta meta) {
  final style = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontSize: 10,
  );
  String text = switch (value.toInt()) {
    1 => 'Mon',
    2 => 'Tue',
    3 => 'Wed',
    4 => 'Thu',
    5 => 'Fri',
    6 => 'Sat',
    7 => 'Sun',
    _ => '',
  };
  return SideTitleWidget(
    meta: meta,
    space: 4,
    child: Text(text, style: style),
  );
}

double getMax(List<DayActivity> durations) {
  double maxDur = 0;
  for (var duration in durations) {
    maxDur = max(maxDur, duration.duration);
  }
  return maxDur;
}
