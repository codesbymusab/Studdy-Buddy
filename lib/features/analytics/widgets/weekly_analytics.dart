import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/features/analytics/controllers/analytics_controller.dart';
import 'package:studdy_buddy/features/analytics/models/study_session_model.dart';
import 'package:studdy_buddy/features/analytics/widgets/weekly_activity_chart.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class WeeklyAnalytics extends StatelessWidget {
  const WeeklyAnalytics({
    super.key,
    required this.cardColors,
    required this.cardBorder,
    required this.sessions,
  });

  final List<Color> cardColors;
  final RoundedRectangleBorder cardBorder;
  final List<StudySession> sessions;

  @override
  Widget build(BuildContext context) {
    double timeSpent = context.read<AnalyticsController>().getWeeklyTimeSpent(
      sessions,
    );
    return Row(
      spacing: 5,
      children: [
        SizedBox(
          width: 120,
          child: Card(
            color: cardColors[1],
            shape: cardBorder,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                spacing: 4,
                children: [
                  Text(
                    'Time Spent',
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall!.apply(color: Colors.black),
                  ),
                  Text(
                    timeSpent > 60
                        ? (timeSpent / 60).toStringAsFixed(1)
                        : timeSpent.toStringAsFixed(0),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    timeSpent > 60 ? 'hrs' : 'mins',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),

                  Icon(Icons.timer, size: 30, color: primaryColor(context)),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: cardColors[1],
              borderRadius: BorderRadius.circular(12),
              border: BoxBorder.all(color: Colors.white, width: 1.5),
            ),
            child: WeeklyActivityChart(),
          ),
        ),
      ],
    );
  }
}
