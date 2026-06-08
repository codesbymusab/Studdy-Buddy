import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/outline_text.dart';
import 'package:studdy_buddy/features/analytics/pages/analytics_page.dart';
import 'package:studdy_buddy/features/home/widgets/home_appbar.dart';
import 'package:studdy_buddy/features/home/widgets/home_card.dart';
import 'package:studdy_buddy/features/learning_modes/pages/subject_page.dart';
import 'package:studdy_buddy/features/reminders/pages/reminders_page.dart';
import 'package:studdy_buddy/utils/constants/image_strings.dart';
import 'package:studdy_buddy/utils/device/darkmode_utils.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';
import 'package:studdy_buddy/utils/device/notification_utils.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        width: 250,
        backgroundColor: primaryColor(context),
        child: Align(
          alignment: AlignmentGeometry.topLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 50),
            child: ListTile(
              leading: Icon(Icons.light_mode_rounded, size: 30),
              trailing: Switch(
                value: context.read<DarkmodeUtils>().isDarkMode(context),
                onChanged: (value) {
                  context.read<DarkmodeUtils>().toggleDarkMode();
                },
              ),

              title: Text(
                'Dark Mode',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
        ),
      ),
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
        child: Center(
          child: SafeArea(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeAppbar(),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      children: [
                        Image.asset(
                          ImageStrings.splashScreenLogo,
                          height: 140,
                          width: 140,
                          fit: BoxFit.fill,
                        ),
                        ShaderMask(
                          shaderCallback: (bounds) {
                            return RadialGradient(
                              center: Alignment.topLeft,
                              radius: 10,
                              colors: [
                                Colors.white,
                                DeviceUtils.isDarkMode(context)
                                    ? primaryColor(context)
                                    : Colors.cyanAccent,
                              ],
                            ).createShader(bounds);
                          },
                          child: OutlineText(
                            Text(
                              'Studdy Buddy',
                              style: Theme.of(context).textTheme.headlineLarge!
                                  .apply(
                                    fontStyle: FontStyle.italic,
                                    color: Colors.white,
                                  ),
                            ),
                            strokeWidth: 4,
                            strokeColor: primaryColor(context),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        Text(
                          'Learn smarter, study better',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                  ),
                ),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      HomePageCard(
                        icon: Icon(Icons.trending_up_rounded, size: 40),
                        text: 'Analytics',
                        color: primaryHomecardColor(context),
                        elevationColor: elevationColor(context),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AnalyticsPage(),
                            ),
                          );
                        },
                      ),
                      HomePageCard(
                        icon: Icon(Icons.menu_book_rounded, size: 40),
                        color: secondaryHomecardColor(context),
                        elevationColor: primaryColor(context),
                        text: 'Start\nLearning',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SubjectPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      HomePageCard(
                        icon: Icon(Icons.trending_up_rounded, size: 40),
                        text: 'Analytics',
                        color: secondaryHomecardColor(context),
                        elevationColor: primaryColor(context),
                        onTap: () async {
                          await NotificationUtils.showInstantNotification(
                            id: 1,
                            title: 'Hello',
                            body: 'Sample',
                          );
                        },
                      ),
                      HomePageCard(
                        icon: Icon(
                          Icons.notifications_active_rounded,
                          size: 40,
                        ),
                        text: 'Reminders',
                        color: primaryHomecardColor(context),
                        elevationColor: elevationColor(context),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RemindersPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
