import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/features/reminders/models/reminder_model.dart';

class RemindersController extends ChangeNotifier {
  List<Reminder>? _reminders;
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _tod = TimeOfDay.now();
  int _duration = 0;

  TimeOfDay get tod => _tod;
  DateTime get selectedDate => _selectedDate;
  int get duration => _duration;

  void setTimeOfDay(TimeOfDay tod) {
    _tod = tod;
    notifyListeners();
  }

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setDuration(int dur) {
    _duration += dur;
    notifyListeners();
  }

  void reset() {
    _duration = 0;
    _tod = TimeOfDay.now();
    _selectedDate = DateTime.now();
  }

  List<DateTime> getweekDates() {
    List<DateTime> dates = [];
    for (int i = 0; i < 7; i++) {
      dates.add(DateTime.now().add(Duration(days: i)));
    }
    return dates;
  }

  Future<bool> initializeReminders(BuildContext context, DateTime date) async {
    _reminders = await context.read<StudyBuddyServices>().fetchReminders(date);
    return true;
  }

  List<Reminder> get getReminders =>
      List.unmodifiable(_reminders?.toList() ?? []);

  Future<void> addReminder(BuildContext context, Reminder reminder) async {
    await context.read<StudyBuddyServices>().addReminder(reminder);
    _reminders!.add(reminder);
    notifyListeners();
  }

  Future<void> deleteReminder(BuildContext context, String id) async {
    await context.read<StudyBuddyServices>().removeReminder(id);
    _reminders!.removeWhere((reminder) => reminder.id == id);
    notifyListeners();
  }

  String getDay(int dayNo) {
    switch (dayNo) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      case _:
        return 'Mon';
    }
  }
}
