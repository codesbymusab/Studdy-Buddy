import 'package:flutter/material.dart';
import 'package:studdy_buddy/features/analytics/models/card_analytics.dart';
import 'package:studdy_buddy/features/analytics/widgets/analytics_card.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class FlashcardAnalytics extends StatelessWidget {
  const FlashcardAnalytics({super.key, required this.cardAnalytics});

  final CardAnalytics cardAnalytics;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AnalyticsCard(
          color: Colors.amber,
          title: Text(
            cardAnalytics.revealedCount.toString(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),
          content: Text(
            'Revealed',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(fontSizeDelta: -1),
          ),
          icon: Icon(Icons.remove_red_eye, size: 30),
        ),
        AnalyticsCard(
          color: incorrrectColor(context),
          title: Text(
            cardAnalytics.haredestCount.toString(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),
          content: Text(
            'Hardest',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          button: TextButton(
            onPressed: () {},
            child: Text(
              'Revise',
              style: Theme.of(context).textTheme.headlineSmall!.apply(
                decoration: TextDecoration.overline,
              ),
            ),
          ),
          icon: Icon(Icons.hourglass_full_rounded),
        ),
        AnalyticsCard(
          color: correctColor(context),
          title: Text(
            cardAnalytics.masteredCount.toString(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: Colors.white),
          ),
          content: Text(
            'Mastered',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(fontSizeDelta: -1),
          ),
          icon: Icon(Icons.done_all_rounded, size: 30),
        ),
      ],
    );
  }
}
