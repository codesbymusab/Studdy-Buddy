import 'dart:math';

import 'package:flutter/material.dart';
import 'package:studdy_buddy/data/respositories/app_database.dart';
import 'package:studdy_buddy/features/analytics/models/card_analytics.dart';
import 'package:studdy_buddy/features/analytics/models/day_Activity.dart';
import 'package:studdy_buddy/features/analytics/models/streaks_analytics.dart';
import 'package:studdy_buddy/features/analytics/models/study_session_model.dart';
import 'package:studdy_buddy/features/analytics/models/subject_score.dart';
import 'package:studdy_buddy/features/learning_modes/models/subject_model.dart';
import 'package:studdy_buddy/features/quizzes/models/quiz_model.dart';

class AnalyticsController extends ChangeNotifier {
  AppDatabase db = AppDatabase.instance;

  StreaksAnalytics calculateStreaks(List<StudySession> sessions) {
    int streak = 1;
    int lStreak = 1;
    Set<DateTime> days = {
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
    };

    for (int i = 0; i < sessions.length - 1; i++) {
      DateTime sDate = sessions[i].startTime;
      days.add(DateTime(sDate.year, sDate.month, sDate.day));
    }
    int j = 0;

    for (j = 0; j < days.length - 1; j++) {
      if (days.elementAt(j).difference(days.elementAt(j + 1)).inDays > 1) {
        break;
      } else {
        streak += 1;
      }
    }
    for (int k = j; k < days.length - 1; k++) {
      if (days.elementAt(k).difference(days.elementAt(k + 1)).inDays > 1) {
        lStreak = 0;
      } else {
        lStreak += 1;
      }
    }
    lStreak = max(streak, lStreak);
    return StreaksAnalytics(
      currentStreak: streak,
      longestStreak: lStreak,
      daysCount: days.length,
    );
  }

  double getWeeklyTimeSpent(List<StudySession> sessions) {
    double total = 0;
    for (var session in sessions) {
      if (DateTime.now().difference(session.startTime).inDays <= 7) {
        total += session.duration;
      }
    }
    return total;
  }

  Future<void> updateCardAccuracyScr(int scr, String id) async {
    await db.updateAccuracyScore(scr, id);
  }

  Future<int> revealedCardsCount() async {
    return await db.revealedCardsCount();
  }

  Future<int> hardestCardsCount() async {
    return await db.hardestCardsCount();
  }

  Future<int> masteredCardsCount() async {
    return await db.masteredCardsCount();
  }

  Future<int> learnedCardsCount() async {
    return await db.learnedCardsCount();
  }

  Future<int> bookMarkCardsCount() async {
    return await db.bookMarkedCardsCount();
  }

  Future<CardAnalytics> getCardAnalytics() async {
    int rCount = await revealedCardsCount();
    int hCount = await hardestCardsCount();
    int mCount = await masteredCardsCount();
    int bCount = await bookMarkCardsCount();
    int lCount = await learnedCardsCount();
    return CardAnalytics(
      revealedCount: rCount,
      haredestCount: hCount,
      masteredCount: mCount,
      bookmarkedCount: bCount,
      learnedCount: lCount,
      total: lCount + mCount + hCount,
    );
  }

  Future<int> quizAverage() async {
    final result = await db.getQuizzes();
    List<Quiz> quizzes = result.map((q) => Quiz.fromJson(q)).toList();
    int totalScore = 0;
    int total = quizzes.length * 10;
    for (var quiz in quizzes) {
      totalScore += quiz.score;
    }
    return ((totalScore / total) * 100).ceil();
  }

  Future<List<DayActivity>> calculateWeeklyActivity() async {
    final result = await db.getStudySessions();
    List<StudySession> sessions = result
        .map((s) => StudySession.fromJson(s))
        .toList();

    // Initialize map for last 7 days
    Map<DateTime, int> durations = {};
    for (int i = 0; i < 7; i++) {
      final date = DateTime.now().subtract(Duration(days: i));
      final normalized = DateTime(date.year, date.month, date.day);
      durations[normalized] = 0;
    }

    // Aggregate durations
    for (var session in sessions) {
      final date = DateTime(
        session.startTime.year,
        session.startTime.month,
        session.startTime.day,
      );
      if (durations.containsKey(date)) {
        durations[date] = durations[date]! + session.duration;
      }
    }

    // Convert to DayActivity list
    List<DayActivity> dAct = durations.entries.map((entry) {
      return DayActivity(
        dayNo: entry.key.weekday,
        duration: entry.value.toDouble(),
      );
    }).toList();

    // Return in chronological order (oldest → newest)
    return dAct.reversed.toList();
  }

  Future<List<SubjectScore>> calculateSubjectScores() async {
    Map<String, (int, int)> subScores = {};

    final result = await db.getQuizzes();
    List<Quiz> quizzes = result.map((q) => Quiz.fromJson(q)).toList();
    final result2 = await db.getSubjects();
    List<Subject> subjects = result2.map((s) => Subject.fromJson(s)).toList();

    for (var subject in subjects) {
      subScores[subject.name] = (0, 1);
    }

    for (var quiz in quizzes) {
      Subject subject = Subject.fromJson(
        await db.getTopicSubject(quiz.topicId),
      );

      subScores[subject.name] = (
        subScores[subject.name]!.$1 + quiz.score,
        subScores[subject.name]!.$2 + 10,
      );
    }

    int no = 0;
    List<SubjectScore> scrs = [];
    subScores.forEach((key, val) {
      scrs.add(
        SubjectScore(no: no, subject: key, score: val.$1, total: val.$2),
      );
      no++;
    });
    return scrs;
  }
}
