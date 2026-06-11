import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:studdy_buddy/features/analytics/models/streaks_analytics.dart';
import 'package:studdy_buddy/features/analytics/widgets/analytics_card.dart';
import 'package:studdy_buddy/utils/constants/image_strings.dart';

class StreakAnalytics extends StatelessWidget {
  const StreakAnalytics({
    super.key,
    required this.cardColors,
    required this.streaks,
  });

  final List<Color> cardColors;
  final StreaksAnalytics streaks;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AnalyticsCard(
          color: cardColors[0],
          title: Text(
            streaks.currentStreak.toString(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),
          content: Text(
            'Streak',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          icon: Icon(
            Icons.fireplace_rounded,
            size: 30,
            color: Colors.amber.shade400,
          ),
        ),
        AnalyticsCard(
          color: cardColors[3],
          title: Text(
            streaks.longestStreak.toString(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),
          content: Text(
            'Longest',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          icon: Icon(Icons.hourglass_empty),
          svg: SvgPicture.asset(ImageStrings.trophyIcon, height: 30, width: 30),
        ),
        AnalyticsCard(
          color: cardColors[2],
          title: Text(
            streaks.daysCount.toString(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),
          content: Text(
            'Days',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          icon: Icon(Icons.calendar_month_rounded, size: 30),
        ),
      ],
    );
  }
}
