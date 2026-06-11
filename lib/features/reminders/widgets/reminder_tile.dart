import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/features/reminders/models/reminder_model.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class ReminderTile extends StatelessWidget {
  final Reminder reminder;
  const ReminderTile({super.key, required this.reminder});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          isThreeLine: true,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: elevationColor(context)),
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          tileColor: primaryTileColor(context),
          title: Text(
            reminder.message,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          subtitle: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0),
            child: Wrap(
              spacing: 5,
              children: [
                Icon(Icons.book, size: 20),

                Text(
                  reminder.subject,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(width: 10),
                Icon(Icons.timer, size: 20),

                Text(
                  reminder.duration.toString(),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(width: 10),
                Row(
                  spacing: 8,
                  children: [
                    Icon(Icons.calendar_month_rounded, size: 20),
                    Text(
                      DateFormat(
                        DateFormat.YEAR_ABBR_MONTH_DAY,
                      ).format(reminder.scheduledTime),
                      style: Theme.of(context).textTheme.headlineSmall!,
                    ),
                    Icon(Icons.notifications_active_rounded, size: 20),

                    Text(
                      TimeOfDay.fromDateTime(
                        reminder.scheduledTime,
                      ).format(context),
                      style: Theme.of(context).textTheme.headlineSmall!,
                    ),
                  ],
                ),
              ],
            ),
          ),
          trailing: IconButton(
            style: IconButton.styleFrom(
              fixedSize: Size.square(50),
              backgroundColor: DeviceUtils.isDarkMode(context)
                  ? Colors.white
                  : Colors.black12,
              overlayColor: Colors.red,
            ),
            onPressed: () {
              context.read<RemindersController>().deleteReminder(
                context,
                reminder.id,
              );
            },
            icon: Icon(Icons.delete, size: 30, color: Colors.red),
          ),
        ),
      ),
    );
  }
}
