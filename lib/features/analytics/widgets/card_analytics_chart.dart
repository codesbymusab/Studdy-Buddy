import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:studdy_buddy/features/analytics/models/card_analytics.dart';
import 'package:studdy_buddy/features/analytics/widgets/analytics_card.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class CardAnalyticsChart extends StatelessWidget {
  final CardAnalytics cardAnalytics;
  final List<Color> cardColors;
  const CardAnalyticsChart({
    super.key,
    required this.cardAnalytics,
    required this.cardColors,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Row(
        spacing: 5,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: cardColors[0],
                borderRadius: BorderRadius.circular(12),
                border: BoxBorder.all(color: Colors.white, width: 1.5),
              ),
              child: AspectRatio(
                aspectRatio: 1.3,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 0,
                      centerSpaceRadius: 0,
                      sections: <PieChartSectionData>[
                        PieChartSectionData(
                          radius: 65,
                          showTitle: true,
                          title:
                              '${((cardAnalytics.haredestCount / cardAnalytics.total) * 100).toStringAsFixed(1)}%',

                          color: incorrrectColor(context),
                          value:
                              (cardAnalytics.haredestCount /
                                  cardAnalytics.total) *
                              100,
                        ),
                        PieChartSectionData(
                          radius: 65,
                          showTitle: true,
                          title:
                              '${((cardAnalytics.masteredCount / cardAnalytics.total) * 100).toStringAsFixed(1)}%',
                          color: correctColor(context),
                          value:
                              (cardAnalytics.masteredCount /
                                  cardAnalytics.total) *
                              100,
                        ),
                        PieChartSectionData(
                          radius: 65,
                          showTitle: true,
                          title:
                              '${((cardAnalytics.learnedCount / cardAnalytics.total) * 100).toStringAsFixed(1)}%',
                          color: Colors.amber,
                          value:
                              (cardAnalytics.learnedCount /
                                  cardAnalytics.total) *
                              100,
                        ),
                      ],
                    ),
                    duration: Duration(milliseconds: 150), // Optional
                    curve: Curves.linear, // Optional
                  ),
                ),
              ),
            ),
          ),
          AnalyticsCard(
            width: 130,
            color: cardColors[0],
            title: Text(
              textAlign: TextAlign.center,
              'BookMarked',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.apply(color: Colors.white),
            ),
            content: Text(
              cardAnalytics.bookmarkedCount.toString(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            button: TextButton(
              onPressed: () {},
              child: Text(
                'View',
                style: Theme.of(context).textTheme.headlineSmall!.apply(
                  decoration: TextDecoration.overline,
                ),
              ),
            ),
            icon: Icon(Icons.hourglass_empty_rounded),
          ),
        ],
      ),
    );
  }
}
