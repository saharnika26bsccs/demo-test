import 'package:shared_preferences/shared_preferences.dart';

class InterestsService {
  static const _keyPrefix = 'laughlub_interests_';

  static String _keyFor(String userName) =>
      '$_keyPrefix${userName.trim().toLowerCase()}';

  static Future<List<String>> load(String userName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyFor(userName)) ?? [];
  }

  static Future<void> save(String userName, List<String> interests) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyFor(userName), interests);
  }
}
