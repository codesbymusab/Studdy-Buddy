import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/loading_indicator.dart';
import 'package:studdy_buddy/features/analytics/controllers/analytics_controller.dart';
import 'package:studdy_buddy/features/analytics/models/subject_score.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class QuizScoreChart extends StatelessWidget {
  const QuizScoreChart({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context.read<AnalyticsController>().calculateSubjectScores(),

      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasData) {
          List<SubjectScore> scores = asyncSnapshot.data!;
          return BarChart(
            BarChartData(
              minY: 0,

              gridData: FlGridData(show: false),
              barGroups: scores
                  .map(
                    (scr) => groupData(
                      context,
                      x: scr.no,
                      y: ((scr.score / scr.total) * 100).ceilToDouble(),
                    ),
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
            colors: [primaryColor(context), Colors.white],
          ),
          toY: y,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            fromY: 0,
            color: Colors.white38,
            toY: 100,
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
        axisNameWidget: Text('% Scores', style: TextStyle(color: Colors.black)),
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
    0 => 'Math',
    1 => 'Phy',
    2 => 'Chem',
    3 => 'Bio',
    _ => '',
  };
  return SideTitleWidget(
    meta: meta,
    space: 4,
    child: Text(text, style: style),
  );
}

double getMax(List<SubjectScore> scores) {
  int maxScr = 0;
  for (var score in scores) {
    maxScr = max(maxScr, score.score);
  }
  return maxScr.toDouble();
}
