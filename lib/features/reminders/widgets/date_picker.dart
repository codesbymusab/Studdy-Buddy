import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class DatePicker extends StatelessWidget {
  const DatePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        fixedSize: Size(220, 50),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      onPressed: () async {
        DateTime dt =
            await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime(2030),
            ) ??
            DateTime.now();
        context.read<RemindersController>().setSelectedDate(dt);
      },
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              Icons.calendar_month_rounded,
              size: 25,
              color: secondaryColor(context),
            ),
            Text(
              DateFormat(
                DateFormat.YEAR_ABBR_MONTH_WEEKDAY_DAY,
              ).format(context.watch<RemindersController>().selectedDate),
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.apply(color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
