import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/custom_app_bar.dart';
import 'package:studdy_buddy/common/widgets/elevated_button.dart';
import 'package:studdy_buddy/common/widgets/text_field.dart';
import 'package:studdy_buddy/common/widgets/page_background.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/features/reminders/models/reminder_model.dart';
import 'package:studdy_buddy/features/reminders/widgets/date_picker.dart';
import 'package:studdy_buddy/features/reminders/widgets/duration_selector.dart';
import 'package:studdy_buddy/features/reminders/widgets/subject_dropdown.dart';
import 'package:studdy_buddy/features/reminders/widgets/time_picker.dart';
import 'package:studdy_buddy/utils/device/notification_utils.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';
import 'package:uuid/uuid.dart';

class AddReminderPage extends StatefulWidget {
  const AddReminderPage({super.key});

  @override
  State<AddReminderPage> createState() => _AddReminderPageState();
}

class _AddReminderPageState extends State<AddReminderPage> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _durationController = TextEditingController(
    text: '0',
  );
  final TextEditingController _subjectController = TextEditingController();

  List<bool> isSelected = List.filled(7, true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor(context),
      appBar: CustomAppBar(
        title: Text(
          'Add Reminder',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.apply(color: Colors.white),
        ),
        showActionIcon: false,
      ),
      body: Background(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            SizedBox(
              height: 180,
              child: AppTextField(
                controller: _descriptionController,
                hintText: 'Enter Description',
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium!.apply(color: Colors.black),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Subject',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SubjectDropdown(subjectController: _subjectController),
                  ],
                ),
                Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Duration (min)',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    DurationSelector(durationController: _durationController),
                  ],
                ),
              ],
            ),
            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Time', style: Theme.of(context).textTheme.headlineMedium),
                TimePicker(),
              ],
            ),

            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Date', style: Theme.of(context).textTheme.headlineMedium),
                DatePicker(),
              ],
            ),
            Spacer(),
            Center(
              child: SizedBox(
                width: 150,
                height: 40,
                child: Expanded(
                  child: AppElevatedButton(
                    labelStyle: Theme.of(context).textTheme.headlineMedium,
                    onPressed: () async {
                      if (_descriptionController.text.isNotEmpty &&
                          _durationController.text.isNotEmpty &&
                          _subjectController.text.isNotEmpty) {
                        var uuid = Uuid().v4();
                        final DateTime dt = context
                            .read<RemindersController>()
                            .selectedDate;
                        final TimeOfDay tod = context
                            .read<RemindersController>()
                            .tod;

                        final DateTime time = DateTime(
                          dt.year,
                          dt.month,
                          dt.day,
                          tod.hour,
                          tod.minute,
                        );
                        Reminder newReminder = Reminder(
                          id: uuid,
                          subject: _subjectController.text,
                          message: _descriptionController.text,
                          duration: context
                              .read<RemindersController>()
                              .duration,
                          scheduledTime: time,
                          isRecurring: 1,
                        );
                        await context.read<RemindersController>().addReminder(
                          context,
                          newReminder,
                        );
                        String hash = uuid
                            .replaceAll('-', '')
                            .substring(0, 6); // take first 6 hex digits

                        await NotificationUtils.scheduleReminder(
                          id: int.parse(hash, radix: 16),
                          title: _descriptionController.text,
                          schedule: time,
                        );

                        setState(() {
                          _descriptionController.clear();
                          _durationController.text = '0';
                          _subjectController.clear();
                        });
                        if (context.mounted) {
                          context.read<RemindersController>().reset();
                        }
                      }
                    },
                    label: 'Save',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
