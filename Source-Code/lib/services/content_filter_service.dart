import 'package:shared_preferences/shared_preferences.dart';

class ContentFilterSettings {
  const ContentFilterSettings({
    required this.enabled,
    required this.strictMode,
  });

  final bool enabled;
  final bool strictMode;
}

class ContentFilterService {
  static const _enabledKey = 'laughlub_filter_enabled';
  static const _strictKey = 'laughlub_filter_strict';

  static const _blockedTerms = <String>{
    'hate',
    'stupid',
    'idiot',
    'ugly',
    'violent',
    'violence',
    'cruel',
    'mean',
    'bully',
    'offensive',
    'curse',
    'swear',
    'profanity',
    'nsfw',
    'kill',
    'hurt',
  };

  static const _strictExtraTerms = <String>{
    'dumb',
    'annoying',
    'angry',
    'awful',
    'worst',
    'sad',
  };

  static Future<ContentFilterSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    return ContentFilterSettings(
      enabled: prefs.getBool(_enabledKey) ?? true,
      strictMode: prefs.getBool(_strictKey) ?? false,
    );
  }

  static Future<void> save(ContentFilterSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, settings.enabled);
    await prefs.setBool(_strictKey, settings.strictMode);
  }

  /// Returns true when [text] is appropriate, positive, and family friendly.
  static bool isClean(String text, {bool strictMode = false}) {
    final lower = text.toLowerCase();
    for (final term in _blockedTerms) {
      if (RegExp('\\b$term\\b').hasMatch(lower)) return false;
    }
    if (strictMode) {
      for (final term in _strictExtraTerms) {
        if (RegExp('\\b$term\\b').hasMatch(lower)) return false;
      }
    }
    return true;
  }

  static List<T> filter<T>(
    List<T> items,
    String Function(T item) textOf, {
    bool enabled = true,
    bool strictMode = false,
  }) {
    if (!enabled) return items;
    return items.where((item) => isClean(textOf(item), strictMode: strictMode)).toList();
  }
}
