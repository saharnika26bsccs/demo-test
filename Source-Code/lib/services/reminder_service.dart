import 'package:shared_preferences/shared_preferences.dart';

class ReminderSettings {
  const ReminderSettings({
    required this.enabled,
    required this.hour,
    required this.minute,
    required this.message,
  });

  final bool enabled;
  final int hour;
  final int minute;
  final String message;

  String get formattedTime {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final displayMin = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMin $period';
  }
}

class ReminderService {
  static const _enabledKey = 'laughlub_reminder_enabled';
  static const _hourKey = 'laughlub_reminder_hour';
  static const _minuteKey = 'laughlub_reminder_minute';
  static const _messageKey = 'laughlub_reminder_message';

  static const sampleMessages = <String>[
    'Time for a quick laugh break! Your daily dose of joy is waiting.',
    'Smile check! Open LaughLub for today’s fresh joke.',
    'You’ve worked hard—take 2 minutes for a cheerful humour break!',
    'Good vibes incoming! Tap to read a funny story or mini comic.',
  ];

  static Future<ReminderSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    return ReminderSettings(
      enabled: prefs.getBool(_enabledKey) ?? true,
      hour: prefs.getInt(_hourKey) ?? 10,
      minute: prefs.getInt(_minuteKey) ?? 0,
      message: prefs.getString(_messageKey) ?? sampleMessages.first,
    );
  }

  static Future<void> save(ReminderSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, settings.enabled);
    await prefs.setInt(_hourKey, settings.hour);
    await prefs.setInt(_minuteKey, settings.minute);
    await prefs.setString(_messageKey, settings.message);
  }
}
