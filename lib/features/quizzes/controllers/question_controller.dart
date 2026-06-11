import 'package:flutter/material.dart';
import 'package:studdy_buddy/data/respositories/app_database.dart';

class QuestionController extends ChangeNotifier {
  int _questionNo = 0;

  AppDatabase db = AppDatabase.instance;

  int get questionNo => _questionNo;

  void gotoQuestion(int i) {
    _questionNo = i;
    notifyListeners();
  }

  void nextQuestion() {
    _questionNo += 1;
    notifyListeners();
  }

  void prevQuestion() {
    _questionNo -= 1;
    notifyListeners();
  }
}
