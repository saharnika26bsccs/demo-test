import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ComedyClip {
  const ComedyClip({
    required this.id,
    required this.title,
    required this.creator,
    required this.category,
    required this.duration,
    required this.durationSeconds,
    required this.likes,
    required this.color,
    required this.icon,
    required this.captions,
  });

  final String id;
  final String title;
  final String creator;
  final String category;
  final String duration;
  final int durationSeconds;
  final int likes;
  final Color color;
  final IconData icon;
  final List<String> captions;
}

class ClipService {
  static const categories = <String>[
    'All',
    'Animals',
    'Everyday',
    'Clean Pranks',
    'Stand-up',
  ];

  static const clips = <ComedyClip>[
    ComedyClip(
      id: 'dog_zoomies',
      title: 'Puppy Discovers His Own Shadow',
      creator: '@PawsAndGiggles',
      category: 'Animals',
      duration: '0:24',
      durationSeconds: 24,
      likes: 1240,
      color: AppTheme.coralPink,
      icon: Icons.pets_rounded,
      captions: [
        'Who is this dark puppy copying my every move?',
        'Wait... he jumped when I jumped!',
        'I will bark at him until he becomes my friend.',
      ],
    ),
    ComedyClip(
      id: 'alarm_snooze',
      title: 'Me vs. The 7:00 AM Alarm',
      creator: '@SunnyMornings',
      category: 'Everyday',
      duration: '0:30',
      durationSeconds: 30,
      likes: 980,
      color: AppTheme.sunnyYellow,
      icon: Icons.alarm_rounded,
      captions: [
        '7:00 AM: Today I will be a morning person.',
        '7:01 AM: Five more minutes of negotiation.',
        '7:45 AM: Breaking Olympic sprinting records to breakfast.',
      ],
    ),
    ComedyClip(
      id: 'googly_eyes',
      title: 'Putting Googly Eyes on the Fridge',
      creator: '@WholesomePranks',
      category: 'Clean Pranks',
      duration: '0:20',
      durationSeconds: 20,
      likes: 1520,
      color: AppTheme.mintTeal,
      icon: Icons.visibility_rounded,
      captions: [
        'Step 1: Add two tiny googly eyes to the milk carton.',
        'Step 2: Wait patiently for someone to open the fridge.',
        'Step 3: Instant uncontrollable giggles from the whole kitchen!',
      ],
    ),
    ComedyClip(
      id: 'grocery_bag',
      title: 'The One-Trip Grocery Challenge',
      creator: '@DadJokesLive',
      category: 'Stand-up',
      duration: '0:35',
      durationSeconds: 35,
      likes: 860,
      color: AppTheme.skyBlue,
      icon: Icons.shopping_bag_rounded,
      captions: [
        'Nobody makes two trips from the car. It is an unwritten rule.',
        'Five bags per finger, cereal box under the chin.',
        'Victory dance in the kitchen—even though my fingers are purple!',
      ],
    ),
    ComedyClip(
      id: 'duck_march',
      title: 'Tiny Duckling Traffic Jam',
      creator: '@HappyPond',
      category: 'Animals',
      duration: '0:18',
      durationSeconds: 18,
      likes: 2110,
      color: AppTheme.berryPurple,
      icon: Icons.nature_rounded,
      captions: [
        'Six cars politely stopped for the VIP parade.',
        'One tiny duckling forgot which way the pond was.',
        'Best traffic delay anyone ever had!',
      ],
    ),
  ];

  static List<ComedyClip> byCategory(String category) {
    if (category == 'All') return clips;
    return clips.where((c) => c.category == category).toList();
  }
}
