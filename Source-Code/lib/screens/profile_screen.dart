import 'package:material_ui/material_ui.dart';

import '../services/favourites_service.dart';
import '../services/streak_service.dart';
import '../theme/app_theme.dart';
import 'interests_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.userName,
    required this.selectedInterests,
    required this.onEditInterests,
    required this.onOpenFavourites,
    required this.onOpenStreak,
    required this.onLogout,
    required this.onBack,
  });

  final String userName;
  final List<String> selectedInterests;
  final VoidCallback onEditInterests;
  final VoidCallback onOpenFavourites;
  final VoidCallback onOpenStreak;
  final VoidCallback onLogout;
  final VoidCallback onBack;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  StreakData _streak = const StreakData(
    currentStreak: 1,
    bestStreak: 1,
    totalLaughs: 1,
    lastActiveDate: null,
  );
  List<FavouriteCard> _favourites = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final streak = await StreakService.load();
    final favs = await FavouritesService.load();
    if (!mounted) return;
    setState(() {
      _streak = streak;
      _favourites = favs;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final initial = widget.userName.isNotEmpty ? widget.userName[0].toUpperCase() : 'L';
    final interestCats = InterestsScreen.categories
        .where((c) => widget.selectedInterests.contains(c.id))
        .toList();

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
                        const Text(
                          'My Profile',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Sign out',
                          onPressed: widget.onLogout,
                          icon: const Icon(Icons.logout_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppTheme.coralPink,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Profile Hero Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppTheme.coralPink, Color(0xFFFF9F68)],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.coralPink.withValues(alpha: 0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 38,
                            backgroundColor: Colors.white,
                            child: Text(
                              initial,
                              style: const TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.coralPink,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.userName,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          const Text(
                            'LaughLub Joy Explorer',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Laughter Streak Progress
                    InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: widget.onOpenStreak,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppTheme.sunnyYellow.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.local_fire_department_rounded,
                                color: Color(0xFFE85D04),
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Laughter Streak',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.deepNavy,
                                    ),
                                  ),
                                  Text(
                                    '${_streak.currentStreak}d current • ${_streak.bestStreak}d best • ${_streak.totalLaughs} laughs',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF5C6078),
                                    ),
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

                    // Selected Interests
                    Row(
                      children: [
                        const Text(
                          'Selected Interests',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: widget.onEditInterests,
                          child: const Text('Edit'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    if (interestCats.isEmpty)
                      const Text(
                        'No interests selected yet.',
                        style: TextStyle(fontSize: 13, color: Color(0xFF7B7F94)),
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: interestCats
                            .map(
                              (cat) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                                decoration: BoxDecoration(
                                  color: cat.color.withValues(alpha: 0.2),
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
                    const SizedBox(height: 22),

                    // Favourite Content
                    Row(
                      children: [
                        Text(
                          'Favourite Content (${_favourites.length})',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: widget.onOpenFavourites,
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    if (_favourites.isEmpty)
                      const Text(
                        'No saved favourites yet.',
                        style: TextStyle(fontSize: 13, color: Color(0xFF7B7F94)),
                      )
                    else
                      ..._favourites.take(3).map(
                        (card) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.favorite_rounded,
                                    color: AppTheme.coralPink, size: 20),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        card.kind,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          color: AppTheme.coralPink,
                                        ),
                                      ),
                                      Text(
                                        card.text,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: AppTheme.deepNavy,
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
                  ],
                ),
              ),
      ),
    );
  }
}
