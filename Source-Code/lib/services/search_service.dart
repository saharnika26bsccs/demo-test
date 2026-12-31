import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'clip_service.dart';
import 'comic_service.dart';
import 'joke_service.dart';
import 'story_service.dart';

enum SearchItemType { joke, story, comic, video }

class SearchResultItem {
  const SearchResultItem({
    required this.type,
    required this.categoryLabel,
    required this.title,
    required this.subtitle,
    required this.searchableText,
    required this.color,
    required this.icon,
  });

  final SearchItemType type;
  final String categoryLabel;
  final String title;
  final String subtitle;
  final String searchableText;
  final Color color;
  final IconData icon;
}

class SearchService {
  static const categories = ['All', 'Jokes', 'Stories', 'Comics', 'Videos'];

  static List<SearchResultItem> _allItems() {
    final items = <SearchResultItem>[];

    for (final joke in JokeService.jokes) {
      items.add(
        SearchResultItem(
          type: SearchItemType.joke,
          categoryLabel: 'Jokes',
          title: joke.setup,
          subtitle: joke.punchline,
          searchableText: '${joke.setup} ${joke.punchline} ${joke.category}'.toLowerCase(),
          color: AppTheme.sunnyYellow,
          icon: Icons.emoji_emotions_rounded,
        ),
      );
    }

    for (final story in StoryService.stories) {
      items.add(
        SearchResultItem(
          type: SearchItemType.story,
          categoryLabel: 'Stories',
          title: story.title,
          subtitle: story.preview,
          searchableText: '${story.title} ${story.preview} ${story.body} ${story.category}'.toLowerCase(),
          color: AppTheme.skyBlue,
          icon: Icons.menu_book_rounded,
        ),
      );
    }

    for (final strip in ComicService.strips) {
      final dialogues = strip.panels.map((p) => '${p.character} ${p.dialogue} ${p.sfx}').join(' ');
      items.add(
        SearchResultItem(
          type: SearchItemType.comic,
          categoryLabel: 'Comics',
          title: strip.title,
          subtitle: '${strip.series} • ${strip.panels.length} panels',
          searchableText: '${strip.title} ${strip.series} $dialogues'.toLowerCase(),
          color: AppTheme.berryPurple,
          icon: Icons.auto_stories_rounded,
        ),
      );
    }

    for (final clip in ClipService.clips) {
      items.add(
        SearchResultItem(
          type: SearchItemType.video,
          categoryLabel: 'Videos',
          title: clip.title,
          subtitle: '${clip.creator} • ${clip.duration}',
          searchableText: '${clip.title} ${clip.creator} ${clip.category} ${clip.captions.join(' ')}'.toLowerCase(),
          color: AppTheme.mintTeal,
          icon: Icons.play_circle_fill_rounded,
        ),
      );
    }

    return items;
  }

  static List<SearchResultItem> search({
    required String query,
    required String category,
  }) {
    final q = query.trim().toLowerCase();
    return _allItems().where((item) {
      final matchesCategory = category == 'All' || item.categoryLabel == category;
      final matchesQuery = q.isEmpty || item.searchableText.contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }
}
