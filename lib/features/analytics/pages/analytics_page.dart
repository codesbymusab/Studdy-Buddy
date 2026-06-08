import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/loading_indicator.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/features/analytics/controllers/analytics_controller.dart';
import 'package:studdy_buddy/features/analytics/models/card_analytics.dart';
import 'package:studdy_buddy/features/analytics/models/streaks_analytics.dart';
import 'package:studdy_buddy/features/analytics/models/study_session_model.dart';
import 'package:studdy_buddy/features/analytics/widgets/card_analytics_chart.dart';
import 'package:studdy_buddy/features/analytics/widgets/flashcard_analytics.dart';
import 'package:studdy_buddy/features/analytics/widgets/quiz_analytics.dart';
import 'package:studdy_buddy/features/analytics/widgets/streak_analytics.dart';
import 'package:studdy_buddy/features/analytics/widgets/weekly_analytics.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Color> cardColors = notesColor(context);
    RoundedRectangleBorder cardBorder = RoundedRectangleBorder(
      side: BorderSide(color: Colors.white, width: 1.5),
      borderRadius: BorderRadiusGeometry.circular(12),
    );
    return Scaffold(
      backgroundColor: secondaryColor(context),
      appBar: CustomAppBar(
        title: Text(
          'Analytics',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.apply(color: Colors.white),
        ),
        showActionIcon: false,
      ),
      body: Background(
        body: SingleChildScrollView(
          child: Column(
            spacing: 5,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FutureBuilder(
                future: context.read<StudyBuddyServices>().fetchStudySessions(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.hasData) {
                    List<StudySession> sessions = asyncSnapshot.data!;

                    sessions.sort(
                      (a, b) => a.startTime.day.compareTo(b.startTime.day),
                    );
                    StreaksAnalytics streaks = context
                        .read<AnalyticsController>()
                        .calculateStreaks(sessions);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        StreakAnalytics(
                          cardColors: cardColors,
                          streaks: streaks,
                        ),

                        Text(
                          'Weekly Activity',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        SizedBox(
                          height: 150,
                          child: WeeklyAnalytics(
                            cardColors: cardColors,
                            cardBorder: cardBorder,
                            sessions: sessions,
                          ),
                        ),
                      ],
                    );
                  } else {
                    return Center(child: LoadingIndicator());
                  }
                },
              ),

              Text(
                'Quizzes',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(
                height: 150,
                child: FutureBuilder(
                  future: context.read<AnalyticsController>().quizAverage(),
                  builder: (context, asyncSnapshot) {
                    if (asyncSnapshot.hasData) {
                      return QuizAnalytics(score: asyncSnapshot.data!);
                    } else {
                      return Center(child: LoadingIndicator());
                    }
                  },
                ),
              ),
              Text(
                'FlashCards',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              FutureBuilder(
                future: context.read<AnalyticsController>().getCardAnalytics(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.hasData) {
                    CardAnalytics cardAnalytics = asyncSnapshot.data!;
                    return Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FlashcardAnalytics(cardAnalytics: cardAnalytics),
                        CardAnalyticsChart(
                          cardAnalytics: cardAnalytics,
                          cardColors: cardColors,
                        ),
                      ],
                    );
                  } else {
                    return Center(child: LoadingIndicator());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
