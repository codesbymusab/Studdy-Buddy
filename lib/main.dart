import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studdy_buddy/data/respositories/app_database.dart';
import 'package:studdy_buddy/data/services/study_services.dart';
import 'package:studdy_buddy/features/analytics/controllers/analytics_controller.dart';
import 'package:studdy_buddy/features/authentication/controllers/auth_controller.dart';
import 'package:studdy_buddy/features/authentication/pages/login_page.dart';
import 'package:studdy_buddy/features/authentication/pages/signup_page.dart';
import 'package:studdy_buddy/features/flashcards/controllers/flashcard_controller.dart';
import 'package:studdy_buddy/features/home/introduction_page.dart';
import 'package:studdy_buddy/features/home/main_page.dart';
import 'package:studdy_buddy/features/home/splashscreen_page.dart';
import 'package:studdy_buddy/features/notes/controllers/notes_controller.dart';
import 'package:studdy_buddy/features/quizzes/controllers/question_controller.dart';
import 'package:studdy_buddy/features/quizzes/controllers/quiz_controller.dart';
import 'package:studdy_buddy/features/reminders/controllers/reminders_controller.dart';
import 'package:studdy_buddy/utils/device/darkmode_utils.dart';
import 'package:studdy_buddy/utils/device/notification_utils.dart';
import 'package:studdy_buddy/utils/themes/themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDatabase.instance.database;
  await NotificationUtils.init();
  await DarkmodeUtils.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AnalyticsController>(
          create: (context) => AnalyticsController(),
        ),
        ChangeNotifierProvider<QuestionController>(
          create: (context) => QuestionController(),
        ),
        ChangeNotifierProvider<FlashcardController>(
          create: (context) => FlashcardController(),
        ),
        ChangeNotifierProvider<QuizController>(
          create: (context) => QuizController(),
        ),
        ChangeNotifierProvider<NotesController>(
          create: (context) => NotesController(),
        ),
        ChangeNotifierProvider<StudyBuddyServices>(
          create: (context) => StudyBuddyServices(),
        ),
        ChangeNotifierProvider<AuthServices>(
          create: (context) => AuthServices(),
        ),
        ChangeNotifierProvider<RemindersController>(
          create: (context) => RemindersController(),
        ),
        ChangeNotifierProvider<DarkmodeUtils>(
          create: (context) => DarkmodeUtils(),
        ),
      ],
      child: Consumer<DarkmodeUtils>(
        builder: (context, value, child) => MaterialApp(
          themeMode: ThemeMode.system,
          debugShowCheckedModeBanner: false,
          theme: value.isDarkMode(context)
              ? AppThemes.darkTheme
              : AppThemes.lightTheme,
          darkTheme: value.isDarkMode(context)
              ? AppThemes.darkTheme
              : AppThemes.lightTheme,
          initialRoute: '/',
          routes: {
            '/': (context) => const AppSplashScreen(),
            'IntroductionPage': (context) => const AppIntroDuctionPage(),
            'LoginPage': (context) => const LoginPage(),
            'SignupPage': (context) => const SignUpPage(),
            'MainPage': (context) => const MainPage(),
          },
        ),
      ),
    );
  }
}
