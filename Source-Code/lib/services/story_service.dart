import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FunnyStory {
  const FunnyStory({
    required this.title,
    required this.category,
    required this.readTime,
    required this.preview,
    required this.body,
    required this.color,
    required this.icon,
  });

  final String title;
  final String category;
  final String readTime;
  final String preview;
  final String body;
  final Color color;
  final IconData icon;
}

class StoryService {
  static const categories = <String>[
    'All',
    'Everyday Life',
    'Animals',
    'School & Work',
    'Travel',
  ];

  static const stories = <FunnyStory>[
    FunnyStory(
      title: 'The Great Laundry Sock Mystery',
      category: 'Everyday Life',
      readTime: '1 min',
      preview: 'I put ten matching socks in the washer and got back a puzzle.',
      body:
          'Every Sunday I put five pairs of matching socks into the washing machine. '
          'Every Sunday the machine returns nine socks and one mysterious sock I have '
          'never seen before in my life.\n\n'
          'I am now convinced my washing machine is running an underground sock-trading '
          'network with the neighbor across the street. Yesterday I knocked on their door '
          'wearing two different stripes. We both looked down, nodded silently, and agreed '
          'never to speak of it again.',
      color: AppTheme.coralPink,
      icon: Icons.checkroom_rounded,
    ),
    FunnyStory(
      title: 'The Microwave That Judged Me',
      category: 'Everyday Life',
      readTime: '1 min',
      preview: 'I tried to quietly heat up a midnight snack. The microwave had other plans.',
      body:
          'At 11:58 PM I tiptoed to the kitchen to warm up one slice of pizza. '
          'I opened the door like a ninja, pressed the buttons softly, and watched the timer '
          'like a bomb technician.\n\n'
          'I hit cancel at 0:01—only to realize I had accidentally bumped the start button '
          'again. Three deafening beeps echoed through the silent house. Even the dog woke '
          'up and gave me a disappointed look.',
      color: AppTheme.sunnyYellow,
      icon: Icons.kitchen_rounded,
    ),
    FunnyStory(
      title: 'The Cat Who Joined a Video Call',
      category: 'Animals',
      readTime: '1 min',
      preview: 'My serious presentation was instantly upgraded by a very fluffy guest.',
      body:
          'I was halfway through explaining quarterly plans on a video call when my cat, '
          'Biscuit, decided the keyboard was the warmest spot in the house.\n\n'
          'She sat right on the screen share button, swished her tail across the camera, '
          'and meowed loudly into the microphone. My manager applauded and said it was '
          'the best closing slide of the month.',
      color: AppTheme.mintTeal,
      icon: Icons.pets_rounded,
    ),
    FunnyStory(
      title: 'The Overconfident Squirrel',
      category: 'Animals',
      readTime: '1 min',
      preview: 'He planned a daring heist on the bird feeder. Physics disagreed.',
      body:
          'We spent an afternoon watching a squirrel carefully study our squirrel-proof '
          'bird feeder. He paced left, paced right, measured the distance with his eyes, '
          'and launched into a heroic leap.\n\n'
          'He landed right on the spinning perch, rode it like a tiny carnival merry-go-round '
          'for three full turns, gently slid into a bush, popped his head out, and immediately '
          'started planning attempt number two.',
      color: AppTheme.skyBlue,
      icon: Icons.forest_rounded,
    ),
    FunnyStory(
      title: 'Reply-All Regret',
      category: 'School & Work',
      readTime: '1 min',
      preview: 'One tiny button turned a quiet thank-you into a company-wide festival.',
      body:
          'Someone sent an email about free donuts in the break room to the entire office. '
          'I meant to tell my friend, "Save me the sprinkled one!"\n\n'
          'Instead, I hit Reply All. Within four minutes, 120 people were debating which '
          'donut was superior, a spreadsheet poll appeared, and by lunchtime I was crowned '
          'the unofficial Chief Donut Officer.',
      color: AppTheme.berryPurple,
      icon: Icons.mail_rounded,
    ),
    FunnyStory(
      title: 'The Wrong Gate Adventure',
      category: 'Travel',
      readTime: '1 min',
      preview: 'I walked so confidently to Gate 12B—until I noticed the flight was to Rome.',
      body:
          'To look like a seasoned traveler, I strode briskly through the airport with '
          'headphones on and coffee in hand. I scanned my ticket at the desk and smiled.\n\n'
          'The attendant smiled back and said, "Love the enthusiasm, but your flight to '
          'Chicago is two terminals over—and boarding in ten minutes." I broke a personal '
          'sprint record while holding an iced latte without spilling a drop.',
      color: Color(0xFFFF85A1),
      icon: Icons.flight_takeoff_rounded,
    ),
  ];

  static List<FunnyStory> byCategory(String category) {
    if (category == 'All') return stories;
    return stories.where((s) => s.category == category).toList();
  }
}
