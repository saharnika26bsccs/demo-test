import 'package:material_ui/material_ui.dart';

import '../services/clip_service.dart';
import '../services/comic_service.dart';
import '../services/joke_service.dart';
import '../services/story_service.dart';
import '../services/streak_service.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.userName,
    required this.onOpenDailyJoke,
    required this.onOpenStories,
    required this.onOpenComics,
    required this.onOpenClips,
    required this.onOpenStreak,
    required this.onOpenYoga,
    required this.onBack,
  });

  final String userName;
  final VoidCallback onOpenDailyJoke;
  final VoidCallback onOpenStories;
  final VoidCallback onOpenComics;
  final VoidCallback onOpenClips;
  final VoidCallback onOpenStreak;
  final VoidCallback onOpenYoga;
  final VoidCallback onBack;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  StreakData _streak = const StreakData(
    currentStreak: 1,
    bestStreak: 1,
    totalLaughs: 1,
    lastActiveDate: null,
  );

  @override
  void initState() {
    super.initState();
    _loadStreak();
  }

  Future<void> _loadStreak() async {
    final loaded = await StreakService.load();
    if (!mounted) return;
    setState(() => _streak = loaded);
  }

  @override
  Widget build(BuildContext context) {
    final todayJoke = JokeService.jokes[JokeService.indexForToday()];

    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  IconButton(
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.deepNavy,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.userName}’s Dashboard',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        const Text(
                          'Your daily hub of joy & laughter',
                          style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Daily Joke Hero Card
              InkWell(
                borderRadius: BorderRadius.circular(26),
                onTap: widget.onOpenDailyJoke,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.coralPink, Color(0xFFFF9F68)],
                    ),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.wb_sunny_rounded, color: AppTheme.sunnyYellow, size: 20),
                          SizedBox(width: 6),
                          Text(
                            'Daily Joke',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        todayJoke.setup,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Tap to reveal the punchline!',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Laughter Streak Summary
              InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: widget.onOpenStreak,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.sunnyYellow.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.local_fire_department_rounded,
                          color: Color(0xFFE85D04),
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_streak.currentStreak}-Day Laughter Streak',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            Text(
                              'Best: ${_streak.bestStreak}d • Total laughs: ${_streak.totalLaughs}',
                              style: const TextStyle(fontSize: 12, color: Color(0xFF5C6078)),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded, color: Color(0xFF9FA3B8)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Recommended Stories
              _SectionHeader(title: 'Recommended Stories', onSeeAll: widget.onOpenStories),
              const SizedBox(height: 10),
              SizedBox(
                height: 122,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: StoryService.stories.take(3).length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, i) {
                    final s = StoryService.stories[i];
                    return InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: widget.onOpenStories,
                      child: Container(
                        width: 210,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: s.color.withValues(alpha: 0.35)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.category,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: s.color,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              s.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${s.readTime} read',
                              style: const TextStyle(fontSize: 11, color: Color(0xFF7B7F94)),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Trending Comics
              _SectionHeader(title: 'Trending Comics', onSeeAll: widget.onOpenComics),
              const SizedBox(height: 10),
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: ComicService.strips.take(3).length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, i) {
                    final c = ComicService.strips[i];
                    return InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: widget.onOpenComics,
                      child: Container(
                        width: 190,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: c.themeColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 22),
                            const Spacer(),
                            Text(
                              c.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              c.series,
                              style: const TextStyle(fontSize: 11, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Comedy Clips
              _SectionHeader(title: 'Comedy Clips', onSeeAll: widget.onOpenClips),
              const SizedBox(height: 10),
              ...ClipService.clips.take(2).map(
                    (clip) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: widget.onOpenClips,
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: clip.color.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(Icons.play_arrow_rounded, color: clip.color, size: 26),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      clip.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: AppTheme.deepNavy,
                                      ),
                                    ),
                                    Text(
                                      '${clip.creator} • ${clip.duration}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF5C6078),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              const SizedBox(height: 10),

              // Yoga Activities Banner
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
                      Icon(Icons.self_improvement_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Laughter Yoga Activities',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Quick breathing & relaxation breaks',
                              style: TextStyle(fontSize: 12, color: Colors.white),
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
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onSeeAll});

  final String title;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: AppTheme.deepNavy,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: onSeeAll,
          child: const Text('See All'),
        ),
      ],
    );
  }
}
