import 'package:flutter/material.dart';
import 'package:studdy_buddy/features/analytics/widgets/analytics_card.dart';
import 'package:studdy_buddy/features/analytics/widgets/quiz_score_chart.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class QuizAnalytics extends StatelessWidget {
  final int score;
  const QuizAnalytics({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        AnalyticsCard(
          width: 130,
          color: secondaryColor(context),
          title: Text(
            score.toString(),
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(color: Colors.black),
          ),
          content: Text(
            textAlign: TextAlign.center,
            'Average\nScore',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(color: Colors.white),
          ),
          icon: Icon(Icons.percent_rounded, size: 20, color: Colors.black),
        ),
        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: secondaryColor(context),
              borderRadius: BorderRadius.circular(12),
              border: BoxBorder.all(color: Colors.white, width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: QuizScoreChart(),
            ),
          ),
        ),
      ],
    );
  }
}
