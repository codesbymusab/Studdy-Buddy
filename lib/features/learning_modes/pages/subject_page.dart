import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/back_button.dart';
import 'package:studdy_buddy/features/learning_modes/widgets/subject_tile.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class SubjectPage extends StatefulWidget {
  const SubjectPage({super.key});

  @override
  State<SubjectPage> createState() => _SubjectPageState();
}

class _SubjectPageState extends State<SubjectPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor(context),
      body: Container(
        margin: EdgeInsets.only(bottom: 20),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: mainGradinet(context),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Row(
                spacing: 20,
                children: [
                  AppBackButton(),
                  Text(
                    'Start Learning',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  SvgPicture.asset(
                    'assets/icons/peace.svg',
                    width: 50,
                    height: 40,
                    colorFilter: ColorFilter.mode(
                      DeviceUtils.isDarkMode(context)
                          ? Colors.white
                          : Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                  Text(
                    'Hello Friend',
                    style: Theme.of(context).textTheme.headlineSmall!.apply(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              Text(
                'What do you want to learn today?',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: primaryContainerColor(context),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  padding: EdgeInsets.all(20),
                  child: FutureBuilder(
                    future: context.read<StudyBuddyServices>().fetchSubjects(),
                    builder: (context, asyncSnapshot) {
                      if (asyncSnapshot.hasData) {
                        return ListView.builder(
                          itemCount: asyncSnapshot.data!.length,
                          itemBuilder: (context, index) =>
                              SubjectTile(subject: asyncSnapshot.data![index]),
                        );
                      } else {
                        return CircularProgressIndicator();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
