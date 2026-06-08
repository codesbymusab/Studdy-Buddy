import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class TimePicker extends StatelessWidget {
  const TimePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        fixedSize: Size(135, 50),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      onPressed: () async {
        TimeOfDay tod =
            await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            ) ??
            TimeOfDay.now();
        context.read<RemindersController>().setTimeOfDay(tod);
      },
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.timer, size: 25, color: secondaryColor(context)),
            Text(
              context.watch<RemindersController>().tod.format(context),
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
