import 'package:flutter/material.dart';
import 'package:studdy_buddy/data/respositories/app_database.dart';
import 'package:studdy_buddy/features/flashcards/models/flashcard_model.dart';

class FlashcardController extends ChangeNotifier {
  AppDatabase db = AppDatabase.instance;

  int _cardNo = 0;

  int get cardNo => _cardNo;

  void gotoCard(int i) {
    _cardNo = i;
    notifyListeners();
  }

  void nextCard() {
    _cardNo += 1;
    notifyListeners();
  }

  void prevCard() {
    _cardNo -= 1;
    notifyListeners();
  }

  Future<void> bookmarkCard(Flashcard card) async {
    await db.setCardBookMark(card);
  }

  Future<void> updateCardLastReviewDate(Flashcard card) async {
    await db.updateCardReviewDate(card);
  }
}
