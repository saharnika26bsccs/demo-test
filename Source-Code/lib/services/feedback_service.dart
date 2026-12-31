import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class FeedbackService {
  static const _key = 'laughlub_feedback_ratings';

  /// Stored map of itemKey -> rating (1..5), where itemKey is e.g. "joke:0".
  static Future<Map<String, int>> loadRatings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
  }

  static Future<void> saveRating(String itemKey, int rating) async {
    final ratings = await loadRatings();
    ratings[itemKey] = rating.clamp(1, 5);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(ratings));
  }

  /// Average rating (0..5) for a content prefix such as "joke", "story", "clip".
  static double averageForType(Map<String, int> ratings, String typePrefix) {
    final values = ratings.entries
        .where((e) => e.key.startsWith('$typePrefix:'))
        .map((e) => e.value)
        .toList();
    if (values.isEmpty) return 0;
    return values.reduce((a, b) => a + b) / values.length;
  }
}
