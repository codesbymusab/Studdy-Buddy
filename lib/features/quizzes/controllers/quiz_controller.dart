import 'package:flutter/material.dart';
import 'package:studdy_buddy/features/quizzes/models/quiz_answer_model.dart';

class QuizController extends ChangeNotifier {
  int _duration = 0;

  void setDuration(d) {
    _duration = d;
  }

  void incDuration() {
    _duration += 1;
  }

  int get duration => _duration;

  String getCorrectAnswer(List<QuizAnswer> answers) {
    String id = '';
    for (int i = 0; i < answers.length; i++) {
      if (answers[i].isCorrect) {
        id = answers[i].id;
        break;
      }
    }
    return id;
  }

  ({int score, String description}) evaluateQuizAnswers(
    List<String> selectedAnswers,
    List<String> correctAnswers,
  ) {
    int score = 0;
    String description = '';
    for (int i = 0; i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] == correctAnswers[i]) {
        score++;
      }
    }
    if (score < 5) {
      description = 'Try harder next time';
    } else if (score <= 7) {
      description = 'Great Effort';
    } else {
      description = 'Congratulations';
    }
    return (score: score, description: description);
  }
}
