import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class CalendarviewCard extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  const CalendarviewCard({
    super.key,
    required this.date,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      children: [
        Text(
          DateFormat(DateFormat.ABBR_WEEKDAY).format(date),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        SizedBox(
          height: 50,
          width: 50,
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: isSelected
                  ? Colors.white
                  : secondaryColor(context),
            ),
            onPressed: () {
              context.read<RemindersController>().setSelectedDate(date);
            },
            child: Text(
              date.day.toString(),
              style: isSelected
                  ? Theme.of(
                      context,
                    ).textTheme.headlineMedium!.apply(color: Colors.black)
                  : Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
      ],
    );
  }
}
