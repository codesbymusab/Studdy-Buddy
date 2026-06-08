import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/back_button.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/loading_indicator.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/features/reminders/models/reminder_model.dart';
import 'package:studdy_buddy/features/reminders/pages/add_reminder_page.dart';
import 'package:studdy_buddy/features/reminders/widgets/calendar_view_card.dart';
import 'package:studdy_buddy/features/reminders/widgets/reminder_tile.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<DateTime> weekDates = context
        .read<RemindersController>()
        .getweekDates();

    DateTime selectedDate = context.watch<RemindersController>().selectedDate;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        foregroundColor: DeviceUtils.isDarkMode(context)
            ? secondaryColor(context)
            : Colors.white,
        backgroundColor: elevationColor(context),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddReminderPage()),
          );
        },
        child: Icon(Icons.add, size: 40),
      ),
      appBar: CustomAppBar(
        leading: AppBackButton(),
        title: Text(
          'Reminders',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.apply(color: Colors.white),
        ),
        showActionIcon: false,
      ),
      backgroundColor: primaryColor(context),
      body: Background(
        padding: EdgeInsets.all(12),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              spacing: 6,
              children: [
                for (int i = 0; i < weekDates.length; i++)
                  CalendarviewCard(
                    date: weekDates[i],
                    isSelected: weekDates[i].day == selectedDate.day,
                  ),
              ],
            ),
            SizedBox(height: 30),
            Expanded(
              child: FutureBuilder(
                future: context.read<RemindersController>().initializeReminders(
                  context,
                  selectedDate,
                ),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.hasData) {
                    List<Reminder> reminders = context
                        .watch<RemindersController>()
                        .getReminders;
                    return reminders.isEmpty
                        ? Center(
                            child: Text(
                              'No Reminders Scheduled',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          )
                        : ListView.builder(
                            itemCount: reminders.length,
                            itemBuilder: (context, index) {
                              return ReminderTile(reminder: reminders[index]);
                            },
                          );
                  } else {
                    return LoadingIndicator();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
