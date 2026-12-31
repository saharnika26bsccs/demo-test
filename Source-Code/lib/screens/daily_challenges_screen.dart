import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

enum ChallengeTarget { dailyJoke, funnyStories, yoga, shareCards }

class _ChallengeItem {
  const _ChallengeItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.points,
    required this.target,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String subtitle;
  final int points;
  final ChallengeTarget target;
  final IconData icon;
  final Color color;
}

class DailyChallengesScreen extends StatefulWidget {
  const DailyChallengesScreen({
    super.key,
    required this.onOpenTarget,
    required this.onBack,
  });

  final ValueChanged<ChallengeTarget> onOpenTarget;
  final VoidCallback onBack;

  @override
  State<DailyChallengesScreen> createState() => _DailyChallengesScreenState();
}

class _DailyChallengesScreenState extends State<DailyChallengesScreen> {
  static const _items = <_ChallengeItem>[
    _ChallengeItem(
      id: 'read_joke',
      title: "Read Today's Joke",
      subtitle: 'Reveal the punchline & enjoy a smile',
      points: 10,
      target: ChallengeTarget.dailyJoke,
      icon: Icons.emoji_emotions_rounded,
      color: AppTheme.sunnyYellow,
    ),
    _ChallengeItem(
      id: 'read_story',
      title: 'Enjoy a Funny Story',
      subtitle: 'Take 1 minute for a lighthearted read',
      points: 15,
      target: ChallengeTarget.funnyStories,
      icon: Icons.menu_book_rounded,
      color: AppTheme.skyBlue,
    ),
    _ChallengeItem(
      id: 'do_yoga',
      title: 'Short Laughter Yoga',
      subtitle: 'Complete a breathing or giggle session',
      points: 20,
      target: ChallengeTarget.yoga,
      icon: Icons.self_improvement_rounded,
      color: AppTheme.mintTeal,
    ),
    _ChallengeItem(
      id: 'share_smile',
      title: 'Share a Smile',
      subtitle: 'Create or copy a joke card for a friend',
      points: 15,
      target: ChallengeTarget.shareCards,
      icon: Icons.share_rounded,
      color: AppTheme.coralPink,
    ),
  ];

  final Set<String> _completed = {};
  bool _loading = true;

  String get _todayKey {
    final now = DateTime.now();
    return 'laughlub_challenges_${now.year}-${now.month}-${now.day}';
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_todayKey) ?? [];
    if (!mounted) return;
    setState(() {
      _completed
        ..clear()
        ..addAll(saved);
      _loading = false;
    });
  }

  Future<void> _toggle(String id) async {
    setState(() {
      if (_completed.contains(id)) {
        _completed.remove(id);
      } else {
        _completed.add(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_todayKey, _completed.toList());

    if (!mounted) return;
    if (_completed.length == _items.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Woohoo! You completed all daily laughter challenges!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final doneCount = _completed.length;
    final progress = doneCount / _items.length;
    final points = _items
        .where((i) => _completed.contains(i.id))
        .fold<int>(0, (sum, i) => sum + i.points);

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
                              'Daily Challenges',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            Text(
                              'Small joyful goals every day',
                              style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Progress Hero Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.berryPurple, AppTheme.coralPink],
                        ),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.emoji_events_rounded,
                                  color: AppTheme.sunnyYellow, size: 32),
                              const SizedBox(width: 12),
                              Text(
                                '$doneCount / ${_items.length} Completed',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  '$points pts',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              backgroundColor: Colors.white24,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppTheme.sunnyYellow,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    ..._items.map((item) {
                      final done = _completed.contains(item.id);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: done ? item.color : Colors.transparent,
                              width: 1.8,
                            ),
                          ),
                          child: Row(
                            children: [
                              Checkbox(
                                value: done,
                                activeColor: item.color,
                                onChanged: (_) => _toggle(item.id),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: item.color.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(item.icon, color: item.color, size: 24),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: InkWell(
                                  onTap: () => widget.onOpenTarget(item.target),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w800,
                                          color: AppTheme.deepNavy,
                                          decoration:
                                              done ? TextDecoration.lineThrough : null,
                                        ),
                                      ),
                                      Text(
                                        item.subtitle,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF5C6078),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                '+${item.points}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: item.color,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
      ),
    );
  }
}
