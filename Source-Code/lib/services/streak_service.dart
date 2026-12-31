import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class StreakReward {
  const StreakReward({
    required this.daysRequired,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final int daysRequired;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class StreakData {
  const StreakData({
    required this.currentStreak,
    required this.bestStreak,
    required this.totalLaughs,
    required this.lastActiveDate,
  });

  final int currentStreak;
  final int bestStreak;
  final int totalLaughs;
  final String? lastActiveDate;
}

class StreakService {
  static const _currentKey = 'laughlub_streak_current';
  static const _bestKey = 'laughlub_streak_best';
  static const _totalKey = 'laughlub_streak_total';
  static const _lastDateKey = 'laughlub_streak_last_date';

  static const rewards = <StreakReward>[
    StreakReward(
      daysRequired: 1,
      title: 'First Giggle',
      subtitle: 'Enjoyed humour on day 1',
      icon: Icons.sentiment_satisfied_alt_rounded,
      color: AppTheme.mintTeal,
    ),
    StreakReward(
      daysRequired: 3,
      title: 'Happy Spark',
      subtitle: '3 consecutive days of smiles',
      icon: Icons.auto_awesome_rounded,
      color: AppTheme.sunnyYellow,
    ),
    StreakReward(
      daysRequired: 7,
      title: 'Smile Champion',
      subtitle: 'A full week of daily laughter',
      icon: Icons.emoji_events_rounded,
      color: AppTheme.coralPink,
    ),
    StreakReward(
      daysRequired: 14,
      title: 'Joy Legend',
      subtitle: '2 weeks of positive vibes',
      icon: Icons.workspace_premium_rounded,
      color: AppTheme.skyBlue,
    ),
    StreakReward(
      daysRequired: 30,
      title: 'Comedy Royalty',
      subtitle: '30-day unstoppable streak',
      icon: Icons.military_tech_rounded,
      color: AppTheme.berryPurple,
    ),
  ];

  static String _dateKey(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  static Future<StreakData> load() async {
    final prefs = await SharedPreferences.getInstance();
    return StreakData(
      currentStreak: prefs.getInt(_currentKey) ?? 1,
      bestStreak: prefs.getInt(_bestKey) ?? 1,
      totalLaughs: prefs.getInt(_totalKey) ?? 1,
      lastActiveDate: prefs.getString(_lastDateKey),
    );
  }

  static Future<StreakData> recordLaugh() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final today = _dateKey(now);
    final yesterday = _dateKey(now.subtract(const Duration(days: 1)));

    var current = prefs.getInt(_currentKey) ?? 0;
    var best = prefs.getInt(_bestKey) ?? 0;
    var total = (prefs.getInt(_totalKey) ?? 0) + 1;
    final last = prefs.getString(_lastDateKey);

    if (last == today) {
      if (current == 0) current = 1;
    } else if (last == yesterday) {
      current += 1;
    } else {
      current = 1;
    }

    if (current > best) best = current;

    await prefs.setInt(_currentKey, current);
    await prefs.setInt(_bestKey, best);
    await prefs.setInt(_totalKey, total);
    await prefs.setString(_lastDateKey, today);

    return StreakData(
      currentStreak: current,
      bestStreak: best,
      totalLaughs: total,
      lastActiveDate: today,
    );
  }
}
