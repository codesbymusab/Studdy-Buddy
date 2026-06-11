import 'package:flutter/material.dart';
import 'package:studdy_buddy/features/reminders/pages/add_reminder_page.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class FloatingActionButton extends StatelessWidget {
  const FloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        iconColor: primaryContainerColor(context),
        backgroundColor: elevationColor(context),
        padding: EdgeInsets.all(12),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddReminderPage()),
        );
      },
      child: Icon(Icons.add, size: 40),
    );
  }
}
