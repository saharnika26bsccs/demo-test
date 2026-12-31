import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum AppCategoryTarget {
  dailyJoke,
  comedyClips,
  shareCards,
  funnyStories,
  comics,
  favourites,
  yoga,
  reminder,
  streak,
}

class _CategoryEntry {
  const _CategoryEntry({
    required this.target,
    required this.title,
    required this.subtitle,
    required this.group,
    required this.icon,
    required this.color,
  });

  final AppCategoryTarget target;
  final String title;
  final String subtitle;
  final String group;
  final IconData icon;
  final Color color;
}

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    super.key,
    required this.onSelect,
    required this.onBack,
  });

  final ValueChanged<AppCategoryTarget> onSelect;
  final VoidCallback onBack;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String _selectedGroup = 'All';

  static const _groups = [
    'All',
    'Clean Jokes',
    'Stories',
    'Relaxing Activities',
  ];

  static const _entries = <_CategoryEntry>[
    _CategoryEntry(
      target: AppCategoryTarget.dailyJoke,
      title: 'Daily Joke',
      subtitle: 'Fresh, clean & family-friendly jokes',
      group: 'Clean Jokes',
      icon: Icons.emoji_emotions_rounded,
      color: AppTheme.sunnyYellow,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.comedyClips,
      title: 'Comedy Clips',
      subtitle: 'Short, entertaining humour videos',
      group: 'Clean Jokes',
      icon: Icons.play_circle_fill_rounded,
      color: AppTheme.mintTeal,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.shareCards,
      title: 'Shareable Cards',
      subtitle: 'Create & share joke and quote cards',
      group: 'Clean Jokes',
      icon: Icons.style_rounded,
      color: AppTheme.coralPink,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.funnyStories,
      title: 'Funny Stories',
      subtitle: 'Short relatable humorous reads',
      group: 'Stories',
      icon: Icons.menu_book_rounded,
      color: AppTheme.skyBlue,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.comics,
      title: 'Comics Corner',
      subtitle: 'Colorful 3-panel mini comic strips',
      group: 'Stories',
      icon: Icons.auto_stories_rounded,
      color: AppTheme.berryPurple,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.favourites,
      title: 'Favourites Collection',
      subtitle: 'Saved jokes, comics, videos & quotes',
      group: 'Stories',
      icon: Icons.favorite_rounded,
      color: Color(0xFFFF85A1),
    ),
    _CategoryEntry(
      target: AppCategoryTarget.yoga,
      title: 'Laughter Yoga',
      subtitle: 'Breathing, guided laughs & relaxation',
      group: 'Relaxing Activities',
      icon: Icons.self_improvement_rounded,
      color: AppTheme.mintTeal,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.reminder,
      title: 'Daily Reminder',
      subtitle: 'Schedule a joyful humour break',
      group: 'Relaxing Activities',
      icon: Icons.notifications_active_rounded,
      color: AppTheme.skyBlue,
    ),
    _CategoryEntry(
      target: AppCategoryTarget.streak,
      title: 'Laughter Streak',
      subtitle: 'Track consecutive days & badges',
      group: 'Relaxing Activities',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFFF9F1C),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final visible = _selectedGroup == 'All'
        ? _entries
        : _entries.where((e) => e.group == _selectedGroup).toList();

    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Row(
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
                        'Categories',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.deepNavy,
                        ),
                      ),
                      Text(
                        'Browse LaughLub by mood & topic',
                        style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _groups.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final group = _groups[index];
                  final selected = group == _selectedGroup;
                  return ChoiceChip(
                    label: Text(group),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedGroup = group),
                    selectedColor: AppTheme.berryPurple,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : AppTheme.deepNavy,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide.none,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                itemCount: visible.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final entry = visible[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () => widget.onSelect(entry.target),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: entry.color.withValues(alpha: 0.14),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: entry.color.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(entry.icon, color: entry.color, size: 26),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.group,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: entry.color,
                                  ),
                                ),
                                Text(
                                  entry.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.deepNavy,
                                  ),
                                ),
                                Text(
                                  entry.subtitle,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF5C6078),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xFF9FA3B8),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
