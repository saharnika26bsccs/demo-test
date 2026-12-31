import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class YogaSession {
  const YogaSession({
    required this.title,
    required this.category,
    required this.durationSeconds,
    required this.durationLabel,
    required this.summary,
    required this.steps,
    required this.color,
    required this.icon,
  });

  final String title;
  final String category;
  final int durationSeconds;
  final String durationLabel;
  final String summary;
  final List<String> steps;
  final Color color;
  final IconData icon;
}

class YogaService {
  static const categories = <String>[
    'All',
    'Breathing',
    'Laughter',
    'Relaxation',
  ];

  static const sessions = <YogaSession>[
    YogaSession(
      title: '4-4-4 Calm Breath',
      category: 'Breathing',
      durationSeconds: 60,
      durationLabel: '1 min',
      summary: 'A gentle breathing rhythm to relax your mind and shoulders.',
      steps: [
        'Inhale slowly through your nose for 4 seconds.',
        'Hold gently for 4 seconds with a soft smile.',
        'Exhale smoothly through your mouth for 4 seconds.',
        'Repeat calmly and let your shoulders drop.',
      ],
      color: AppTheme.skyBlue,
      icon: Icons.air_rounded,
    ),
    YogaSession(
      title: 'Belly Laugh Breath',
      category: 'Breathing',
      durationSeconds: 45,
      durationLabel: '45 sec',
      summary: 'Deep diaphragm breaths paired with playful giggles.',
      steps: [
        'Place one hand on your belly and sit comfortably.',
        'Take a deep breath in so your belly rises.',
        'Exhale with a gentle "ha-ha-ha" chuckle.',
        'Notice how light your chest feels after 3 rounds.',
      ],
      color: AppTheme.mintTeal,
      icon: Icons.self_improvement_rounded,
    ),
    YogaSession(
      title: 'Milkshake Laugh',
      category: 'Laughter',
      durationSeconds: 60,
      durationLabel: '1 min',
      summary: 'Pretend to pour a giant milkshake, then laugh it off!',
      steps: [
        'Hold two imaginary glasses in your hands.',
        'Pour back and forth while humming happily.',
        'Pretend to take a big sip and burst into a joyful laugh!',
        'Clap twice and say: "Very good, very good, yay!"',
      ],
      color: AppTheme.sunnyYellow,
      icon: Icons.local_drink_rounded,
    ),
    YogaSession(
      title: 'Silent Giggle',
      category: 'Laughter',
      durationSeconds: 45,
      durationLabel: '45 sec',
      summary: 'Perfect anywhere—laugh silently with expressive eyes.',
      steps: [
        'Keep your lips closed and open your eyes wide.',
        'Let your shoulders bounce with a silent chuckle.',
        'Wiggle your eyebrows like you heard a secret joke.',
        'Finish with a deep breath and a big relaxed smile.',
      ],
      color: AppTheme.coralPink,
      icon: Icons.sentiment_very_satisfied_rounded,
    ),
    YogaSession(
      title: 'Shoulder Drop Reset',
      category: 'Relaxation',
      durationSeconds: 60,
      durationLabel: '1 min',
      summary: 'Release tension quickly between study or work breaks.',
      steps: [
        'Lift both shoulders up toward your ears.',
        'Hold for 3 seconds while breathing in.',
        'Drop them completely on a long, happy sigh.',
        'Close your eyes and think of one thing you appreciate.',
      ],
      color: AppTheme.berryPurple,
      icon: Icons.spa_rounded,
    ),
    YogaSession(
      title: 'Gratitude Smile',
      category: 'Relaxation',
      durationSeconds: 60,
      durationLabel: '1 min',
      summary: 'End your session with warmth, calm, and a gentle smile.',
      steps: [
        'Sit tall and soften your jaw and forehead.',
        'Recall one small moment that made you smile today.',
        'Breathe in warmth and exhale any remaining stress.',
        'Give yourself a quiet thank-you for taking this break.',
      ],
      color: Color(0xFFFF85A1),
      icon: Icons.favorite_rounded,
    ),
  ];

  static List<YogaSession> byCategory(String category) {
    if (category == 'All') return sessions;
    return sessions.where((s) => s.category == category).toList();
  }
}
