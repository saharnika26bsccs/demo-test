import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'interests_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.userName,
    required this.selectedInterests,
    required this.onEditInterests,
    required this.onOpenDailyJoke,
    required this.onOpenFunnyStories,
    required this.onOpenComics,
    required this.onOpenComedyClips,
    required this.onOpenForYou,
    required this.onOpenReminder,
    required this.onOpenStreak,
    required this.onOpenYoga,
    required this.onOpenShareCards,
    required this.onOpenFavourites,
    required this.onOpenSearch,
    required this.onOpenCategories,
    required this.onOpenProfile,
    required this.onOpenChallenges,
    required this.onOpenRewards,
    required this.onOpenFeedback,
    required this.onOpenContentFilter,
    required this.onOpenCommunity,
    required this.onOpenSettings,
    required this.onOpenDashboard,
    required this.onLogout,
  });

  final String userName;
  final List<String> selectedInterests;
  final VoidCallback onEditInterests;
  final VoidCallback onOpenDailyJoke;
  final VoidCallback onOpenFunnyStories;
  final VoidCallback onOpenComics;
  final VoidCallback onOpenComedyClips;
  final VoidCallback onOpenForYou;
  final VoidCallback onOpenReminder;
  final VoidCallback onOpenStreak;
  final VoidCallback onOpenYoga;
  final VoidCallback onOpenShareCards;
  final VoidCallback onOpenFavourites;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenCategories;
  final VoidCallback onOpenProfile;
  final VoidCallback onOpenChallenges;
  final VoidCallback onOpenRewards;
  final VoidCallback onOpenFeedback;
  final VoidCallback onOpenContentFilter;
  final VoidCallback onOpenCommunity;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenDashboard;
  final VoidCallback onLogout;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedMood = 1;
  int _jokeIndex = 0;

  static const _moods = [
    (label: 'Awesome', icon: Icons.sentiment_very_satisfied_rounded, color: AppTheme.sunnyYellow),
    (label: 'Happy', icon: Icons.sentiment_satisfied_alt_rounded, color: AppTheme.mintTeal),
    (label: 'Calm', icon: Icons.spa_rounded, color: AppTheme.skyBlue),
    (label: 'Meh', icon: Icons.sentiment_neutral_rounded, color: Color(0xFFB5A8D5)),
    (label: 'Stressed', icon: Icons.sentiment_dissatisfied_rounded, color: AppTheme.coralPink),
  ];

  static const _jokes = [
    "Why don't scientists trust atoms? Because they make up everything!",
    "What do you call a fake noodle? An impasta!",
    "Why did the scarecrow win an award? Because he was outstanding in his field!",
    "You're doing better than you think. Take a breath and smile today!",
  ];

  static const _moodSuggestions = [
    (
      message: 'Keep that awesome energy shining!',
      joke: 'Daily Joke: Classic one-liners',
      story: 'Funny Story: Reply-All Regret',
      activity: 'Laughter Yoga: Milkshake Laugh',
    ),
    (
      message: 'Let’s double your happy vibes!',
      joke: 'Daily Joke: Food & animal puns',
      story: 'Funny Story: The Cat Who Joined a Video Call',
      activity: 'Laughter Yoga: Silent Giggle',
    ),
    (
      message: 'Peaceful and light—enjoy a gentle smile.',
      joke: 'Daily Joke: Soft nature riddles',
      story: 'Funny Story: The Overconfident Squirrel',
      activity: 'Laughter Yoga: Gratitude Smile',
    ),
    (
      message: 'A little giggle can turn the whole day around!',
      joke: 'Daily Joke: Quick pick-me-up joke',
      story: 'Funny Story: The Great Laundry Sock Mystery',
      activity: 'Laughter Yoga: Belly Laugh Breath',
    ),
    (
      message: 'Take a deep breath—you’ve got this.',
      joke: 'Daily Joke: Light, stress-free pun',
      story: 'Funny Story: The Wrong Gate Adventure',
      activity: 'Laughter Yoga: 4-4-4 Calm Breath',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi, ${widget.userName}!',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Ready for a dose of good vibes?',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF5C6078),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: widget.onOpenStreak,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.sunnyYellow.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.local_fire_department_rounded,
                              color: Color(0xFFE85D04), size: 18),
                          SizedBox(width: 4),
                          Text(
                            'Streak',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.deepNavy,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Search',
                    onPressed: widget.onOpenSearch,
                    icon: const Icon(Icons.search_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.deepNavy,
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'Daily reminder',
                    onPressed: widget.onOpenReminder,
                    icon: const Icon(Icons.notifications_outlined),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.deepNavy,
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'Profile',
                    onPressed: widget.onOpenProfile,
                    icon: const Icon(Icons.person_outline_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.deepNavy,
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'Settings',
                    onPressed: widget.onOpenSettings,
                    icon: const Icon(Icons.settings_outlined),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.deepNavy,
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'Sign out',
                    onPressed: widget.onLogout,
                    icon: const Icon(Icons.logout_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.deepNavy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenDashboard,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.coralPink, AppTheme.berryPurple],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.dashboard_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'My Dashboard',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Jokes, stories, comics, clips, streak & yoga',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Daily Dose of Joy hero card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.coralPink, Color(0xFFFF9F68)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.coralPink.withValues(alpha: 0.32),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text(
                                'Daily Dose of Joy',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _jokeIndex = (_jokeIndex + 1) % _jokes.length;
                            });
                          },
                          icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                          tooltip: 'Next laugh',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _jokes[_jokeIndex],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Mood check-in
              const Text(
                'How are you feeling?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.deepNavy,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_moods.length, (i) {
                  final mood = _moods[i];
                  final selected = i == _selectedMood;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          setState(() => _selectedMood = i);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Mood logged: ${mood.label}'),
                              behavior: SnackBarBehavior.floating,
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: selected ? mood.color : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: mood.color.withValues(alpha: 0.35),
                                      blurRadius: 12,
                                      offset: const Offset(0, 6),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Column(
                            children: [
                              Icon(
                                mood.icon,
                                size: 30,
                                color: selected ? Colors.white : mood.color,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                mood.label,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: selected ? Colors.white : AppTheme.deepNavy,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 14),
              Builder(
                builder: (context) {
                  final suggestion = _moodSuggestions[_selectedMood];
                  final activeMood = _moods[_selectedMood];
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: activeMood.color.withValues(alpha: 0.45),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          suggestion.message,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ActionChip(
                              avatar: const Icon(Icons.emoji_emotions_rounded,
                                  size: 16, color: AppTheme.sunnyYellow),
                              label: Text(suggestion.joke,
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                              onPressed: widget.onOpenDailyJoke,
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.menu_book_rounded,
                                  size: 16, color: AppTheme.skyBlue),
                              label: Text(suggestion.story,
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                              onPressed: widget.onOpenFunnyStories,
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.self_improvement_rounded,
                                  size: 16, color: AppTheme.mintTeal),
                              label: Text(suggestion.activity,
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                              onPressed: widget.onOpenYoga,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 22),

              // Quick Activities
              Row(
                children: [
                  const Text(
                    'Your Humour Feed',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.deepNavy,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: widget.onOpenForYou,
                    icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                    label: const Text('For You'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.berryPurple,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: widget.onEditInterests,
                    icon: const Icon(Icons.tune_rounded, size: 18),
                    label: const Text('Edit'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.coralPink,
                    ),
                  ),
                ],
              ),
              if (widget.selectedInterests.isNotEmpty) ...[
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: InterestsScreen.categories
                      .where((c) => widget.selectedInterests.contains(c.id))
                      .map(
                        (cat) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: cat.color.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(cat.icon, size: 16, color: cat.color),
                              const SizedBox(width: 6),
                              Text(
                                cat.label,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.deepNavy,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 20),
              ],
              const Text(
                'Well-being Boosters',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.deepNavy,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.15,
                children: [
                  _ActivityCard(
                    title: 'Laugh Break',
                    subtitle: 'Daily jokes',
                    icon: Icons.emoji_emotions_rounded,
                    color: AppTheme.sunnyYellow,
                    onTap: widget.onOpenDailyJoke,
                  ),
                  _ActivityCard(
                    title: 'Funny Stories',
                    subtitle: 'Short reads',
                    icon: Icons.menu_book_rounded,
                    color: AppTheme.skyBlue,
                    onTap: widget.onOpenFunnyStories,
                  ),
                  _ActivityCard(
                    title: 'Comics',
                    subtitle: 'Mini strips',
                    icon: Icons.auto_stories_rounded,
                    color: AppTheme.berryPurple,
                    onTap: widget.onOpenComics,
                  ),
                  _ActivityCard(
                    title: 'Comedy Clips',
                    subtitle: 'Short videos',
                    icon: Icons.play_circle_fill_rounded,
                    color: AppTheme.mintTeal,
                    onTap: widget.onOpenComedyClips,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenYoga,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.mintTeal, AppTheme.skyBlue],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.self_improvement_rounded, color: Colors.white, size: 36),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Laughter Yoga',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Breathing, guided laughs & relaxation',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenShareCards,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.berryPurple, AppTheme.coralPink],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.style_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Shareable Cards',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Create & share joke and quote cards',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenFavourites,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.sunnyYellow, AppTheme.coralPink],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.favorite_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Favourites Collection',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Saved joke & quote cards to share',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenCategories,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.skyBlue, AppTheme.berryPurple],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.grid_view_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Browse Categories',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Clean Jokes, Stories & Relaxing Activities',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenChallenges,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF9F1C), AppTheme.coralPink],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.emoji_events_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Daily Challenges',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Complete fun daily goals & earn points',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenRewards,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.mintTeal, AppTheme.berryPurple],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rewards & Badges',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Unlock achievements from streaks & goals',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenFeedback,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.coralPink, AppTheme.sunnyYellow],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.star_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rate & Feedback',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Rate jokes, stories & clips to tune your feed',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenContentFilter,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.mintTeal, AppTheme.skyBlue],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.verified_user_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Clean Content Filter',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Positive & family-friendly protection',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: widget.onOpenCommunity,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.berryPurple, AppTheme.skyBlue],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.groups_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Community Sharing',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Share positive humour safely & privately',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.16),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.deepNavy,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF7B7F94),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
