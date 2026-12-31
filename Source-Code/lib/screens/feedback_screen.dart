import 'package:material_ui/material_ui.dart';

import '../services/clip_service.dart';
import '../services/feedback_service.dart';
import '../services/joke_service.dart';
import '../services/story_service.dart';
import '../theme/app_theme.dart';

class _RatableItem {
  const _RatableItem({
    required this.key,
    required this.typeLabel,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  final String key;
  final String typeLabel;
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
}

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  Map<String, int> _ratings = {};
  bool _loading = true;
  String _selectedFilter = 'All';

  static const _filters = ['All', 'Jokes', 'Stories', 'Clips'];

  late final List<_RatableItem> _items = [
    ...List.generate(
      3,
      (i) => _RatableItem(
        key: 'joke:$i',
        typeLabel: 'Jokes',
        title: JokeService.jokes[i].setup,
        subtitle: JokeService.jokes[i].punchline,
        color: AppTheme.sunnyYellow,
        icon: Icons.emoji_emotions_rounded,
      ),
    ),
    ...List.generate(
      3,
      (i) => _RatableItem(
        key: 'story:$i',
        typeLabel: 'Stories',
        title: StoryService.stories[i].title,
        subtitle: StoryService.stories[i].preview,
        color: AppTheme.skyBlue,
        icon: Icons.menu_book_rounded,
      ),
    ),
    ...List.generate(
      3,
      (i) => _RatableItem(
        key: 'clip:$i',
        typeLabel: 'Clips',
        title: ClipService.clips[i].title,
        subtitle: ClipService.clips[i].creator,
        color: AppTheme.mintTeal,
        icon: Icons.play_circle_fill_rounded,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await FeedbackService.loadRatings();
    if (!mounted) return;
    setState(() {
      _ratings = loaded;
      _loading = false;
    });
  }

  Future<void> _rate(String key, int stars) async {
    setState(() => _ratings[key] = stars);
    await FeedbackService.saveRating(key, stars);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
        content: Text('Thanks! Rated $stars/5 — we’ll tune your recommendations.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final jokeAvg = FeedbackService.averageForType(_ratings, 'joke');
    final storyAvg = FeedbackService.averageForType(_ratings, 'story');
    final clipAvg = FeedbackService.averageForType(_ratings, 'clip');

    final visible = _selectedFilter == 'All'
        ? _items
        : _items.where((i) => i.typeLabel == _selectedFilter).toList();

    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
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
                              'Rate & Feedback',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            Text(
                              'Help improve your recommendations',
                              style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        _AvgPill(label: 'Jokes', avg: jokeAvg, color: AppTheme.sunnyYellow),
                        const SizedBox(width: 8),
                        _AvgPill(label: 'Stories', avg: storyAvg, color: AppTheme.skyBlue),
                        const SizedBox(width: 8),
                        _AvgPill(label: 'Clips', avg: clipAvg, color: AppTheme.mintTeal),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _filters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final f = _filters[index];
                        final selected = f == _selectedFilter;
                        return ChoiceChip(
                          label: Text(f),
                          selected: selected,
                          onSelected: (_) => setState(() => _selectedFilter = f),
                          selectedColor: AppTheme.coralPink,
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
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      itemCount: visible.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = visible[index];
                        final currentRating = _ratings[item.key] ?? 0;
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(item.icon, color: item.color, size: 22),
                                  const SizedBox(width: 8),
                                  Text(
                                    item.typeLabel,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: item.color,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.deepNavy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.subtitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF5C6078),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: List.generate(5, (starIndex) {
                                  final star = starIndex + 1;
                                  final filled = star <= currentRating;
                                  return IconButton(
                                    visualDensity: VisualDensity.compact,
                                    onPressed: () => _rate(item.key, star),
                                    icon: Icon(
                                      filled ? Icons.star_rounded : Icons.star_outline_rounded,
                                      color: filled ? AppTheme.sunnyYellow : const Color(0xFFC5C8D8),
                                      size: 28,
                                    ),
                                  );
                                }),
                              ),
                            ],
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

class _AvgPill extends StatelessWidget {
  const _AvgPill({
    required this.label,
    required this.avg,
    required this.color,
  });

  final String label;
  final double avg;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Column(
          children: [
            Text(
              avg > 0 ? '${avg.toStringAsFixed(1)}★' : '—',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: AppTheme.deepNavy,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF5C6078),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
