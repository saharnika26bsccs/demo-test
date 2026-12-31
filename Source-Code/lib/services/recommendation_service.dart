import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'clip_service.dart';
import 'comic_service.dart';
import 'joke_service.dart';
import 'story_service.dart';

enum RecommendationType { joke, story, comic, clip }

class RecommendedItem {
  const RecommendedItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.reason,
    required this.color,
    required this.icon,
    required this.score,
  });

  final RecommendationType type;
  final String title;
  final String subtitle;
  final String reason;
  final Color color;
  final IconData icon;
  final int score;
}

class RecommendationService {
  static List<RecommendedItem> generate({
    required List<String> selectedInterests,
    int limit = 12,
  }) {
    final prefs = selectedInterests.toSet();
    final items = <RecommendedItem>[];

    // Jokes & Puns
    final wantsJokes = prefs.contains('jokes') || prefs.contains('puns');
    for (var i = 0; i < 3; i++) {
      final joke = JokeService.jokes[(JokeService.indexForToday() + i) % JokeService.jokes.length];
      final isPun = joke.category.toLowerCase() == 'pun';
      final score = (prefs.contains('jokes') ? 2 : 0) + (isPun && prefs.contains('puns') ? 2 : 0);
      items.add(
        RecommendedItem(
          type: RecommendationType.joke,
          title: joke.setup,
          subtitle: joke.punchline,
          reason: wantsJokes
              ? (isPun && prefs.contains('puns') ? 'Matches Puns & Wordplay' : 'Matches Jokes')
              : 'Popular Joke',
          color: AppTheme.sunnyYellow,
          icon: Icons.emoji_emotions_rounded,
          score: score,
        ),
      );
    }

    // Funny Stories
    final wantsStories = prefs.contains('funny_stories') || prefs.contains('wholesome');
    for (final story in StoryService.stories.take(3)) {
      final score = (prefs.contains('funny_stories') ? 3 : 0) +
          (prefs.contains('wholesome') && story.category == 'Animals' ? 1 : 0);
      items.add(
        RecommendedItem(
          type: RecommendationType.story,
          title: story.title,
          subtitle: story.preview,
          reason: wantsStories ? 'Matches Funny Stories' : 'Trending Story',
          color: AppTheme.skyBlue,
          icon: Icons.menu_book_rounded,
          score: score,
        ),
      );
    }

    // Comics
    final wantsComics = prefs.contains('comics');
    for (final strip in ComicService.strips.take(3)) {
      items.add(
        RecommendedItem(
          type: RecommendationType.comic,
          title: strip.title,
          subtitle: '${strip.series} • ${strip.panels.length} panels',
          reason: wantsComics ? 'Matches Comics' : 'Featured Comic',
          color: AppTheme.berryPurple,
          icon: Icons.auto_stories_rounded,
          score: wantsComics ? 3 : 0,
        ),
      );
    }

    // Comedy Clips
    final wantsClips = prefs.contains('comedy_clips') || prefs.contains('wholesome');
    for (final clip in ClipService.clips.take(3)) {
      final score = (prefs.contains('comedy_clips') ? 3 : 0) +
          (prefs.contains('wholesome') && clip.category == 'Animals' ? 1 : 0);
      items.add(
        RecommendedItem(
          type: RecommendationType.clip,
          title: clip.title,
          subtitle: '${clip.creator} • ${clip.duration}',
          reason: wantsClips ? 'Matches Comedy Clips' : 'Popular Clip',
          color: AppTheme.mintTeal,
          icon: Icons.play_circle_fill_rounded,
          score: score,
        ),
      );
    }

    items.sort((a, b) => b.score.compareTo(a.score));
    return items.take(limit).toList();
  }
}
