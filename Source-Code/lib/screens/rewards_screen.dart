import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/favourites_service.dart';
import '../services/streak_service.dart';
import '../theme/app_theme.dart';

class _BadgeItem {
  const _BadgeItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.color,
    required this.current,
    required this.goal,
  });

  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final Color color;
  final int current;
  final int goal;

  bool get unlocked => current >= goal;
  double get progress => (current / goal).clamp(0.0, 1.0);
}

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  int _bestStreak = 1;
  int _totalLaughs = 1;
  int _challengesDone = 0;
  int _favouritesCount = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final streak = await StreakService.load();
    final favs = await FavouritesService.load();
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final todayKey = 'laughlub_challenges_${now.year}-${now.month}-${now.day}';
    final doneToday = prefs.getStringList(todayKey) ?? [];

    if (!mounted) return;
    setState(() {
      _bestStreak = streak.bestStreak;
      _totalLaughs = streak.totalLaughs;
      _challengesDone = doneToday.length;
      _favouritesCount = favs.length;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final badges = <_BadgeItem>[
      _BadgeItem(
        title: 'First Giggle',
        subtitle: 'Log your first daily laugh',
        category: 'Daily Activity',
        icon: Icons.sentiment_satisfied_alt_rounded,
        color: AppTheme.mintTeal,
        current: _totalLaughs,
        goal: 1,
      ),
      _BadgeItem(
        title: 'Challenge Starter',
        subtitle: 'Complete 1 daily challenge today',
        category: 'Daily Activity',
        icon: Icons.check_circle_rounded,
        color: AppTheme.skyBlue,
        current: _challengesDone,
        goal: 1,
      ),
      _BadgeItem(
        title: 'Daily Superstar',
        subtitle: 'Finish all 4 daily challenges',
        category: 'Daily Activity',
        icon: Icons.auto_awesome_rounded,
        color: AppTheme.sunnyYellow,
        current: _challengesDone,
        goal: 4,
      ),
      _BadgeItem(
        title: 'Smile Collector',
        subtitle: 'Save 3 favourites to your collection',
        category: 'Daily Activity',
        icon: Icons.favorite_rounded,
        color: AppTheme.coralPink,
        current: _favouritesCount,
        goal: 3,
      ),
      _BadgeItem(
        title: 'Happy Spark',
        subtitle: 'Maintain a 3-day laughter streak',
        category: 'Streak',
        icon: Icons.local_fire_department_rounded,
        color: const Color(0xFFFF9F1C),
        current: _bestStreak,
        goal: 3,
      ),
      _BadgeItem(
        title: 'Smile Champion',
        subtitle: 'Maintain a 7-day laughter streak',
        category: 'Streak',
        icon: Icons.emoji_events_rounded,
        color: AppTheme.coralPink,
        current: _bestStreak,
        goal: 7,
      ),
      _BadgeItem(
        title: 'Joy Legend',
        subtitle: 'Maintain a 14-day laughter streak',
        category: 'Streak',
        icon: Icons.workspace_premium_rounded,
        color: AppTheme.skyBlue,
        current: _bestStreak,
        goal: 14,
      ),
      _BadgeItem(
        title: 'Comedy Royalty',
        subtitle: 'Maintain a 30-day laughter streak',
        category: 'Streak',
        icon: Icons.military_tech_rounded,
        color: AppTheme.berryPurple,
        current: _bestStreak,
        goal: 30,
      ),
    ];

    final unlockedCount = badges.where((b) => b.unlocked).length;

    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rewards & Badges',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            Text(
                              'Celebrate every laugh & milestone',
                              style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Hero summary
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.sunnyYellow, AppTheme.coralPink],
                        ),
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.coralPink.withValues(alpha: 0.25),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.28),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.emoji_events_rounded,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$unlockedCount / ${badges.length} Badges Unlocked',
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Keep completing daily activities & streaks!',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: badges.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.88,
                      ),
                      itemBuilder: (context, index) {
                        final badge = badges[index];
                        return Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: badge.unlocked ? badge.color : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: badge.unlocked
                                      ? badge.color.withValues(alpha: 0.2)
                                      : const Color(0xFFF1EFF5),
                                ),
                                child: Icon(
                                  badge.icon,
                                  size: 32,
                                  color: badge.unlocked
                                      ? badge.color
                                      : const Color(0xFFB5B8C8),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                badge.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.deepNavy,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                badge.subtitle,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF5C6078),
                                ),
                              ),
                              const Spacer(),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: badge.progress,
                                  minHeight: 6,
                                  backgroundColor: const Color(0xFFF0EDE8),
                                  valueColor: AlwaysStoppedAnimation<Color>(badge.color),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                badge.unlocked
                                    ? 'Unlocked!'
                                    : '${badge.current} / ${badge.goal}',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: badge.unlocked
                                      ? badge.color
                                      : const Color(0xFF9FA3B8),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
