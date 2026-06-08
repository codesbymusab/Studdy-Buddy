import 'package:studdy_buddy/data/respositories/app_database.dart';

class SubjectController {
  static Future<int> getTopicCount(String subjectID) async {
    AppDatabase db = AppDatabase.instance;
    return await db.getTopicCount(subjectID);
  }
}
