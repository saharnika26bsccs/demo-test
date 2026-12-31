import 'package:material_ui/material_ui.dart';

import '../services/clip_service.dart';
import '../services/comic_service.dart';
import '../services/content_filter_service.dart';
import '../services/joke_service.dart';
import '../services/story_service.dart';
import '../theme/app_theme.dart';

class ContentFilterScreen extends StatefulWidget {
  const ContentFilterScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<ContentFilterScreen> createState() => _ContentFilterScreenState();
}

class _ContentFilterScreenState extends State<ContentFilterScreen> {
  ContentFilterSettings _settings = const ContentFilterSettings(
    enabled: true,
    strictMode: false,
  );
  bool _loading = true;
  final _testController = TextEditingController();
  bool? _testResult;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _testController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final loaded = await ContentFilterService.load();
    if (!mounted) return;
    setState(() {
      _settings = loaded;
      _loading = false;
    });
  }

  Future<void> _update(ContentFilterSettings next) async {
    setState(() => _settings = next);
    await ContentFilterService.save(next);
  }

  void _checkPhrase() {
    final text = _testController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _testResult = ContentFilterService.isClean(
        text,
        strictMode: _settings.strictMode,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final cleanJokes = ContentFilterService.filter(
      JokeService.jokes,
      (j) => '${j.setup} ${j.punchline}',
      enabled: _settings.enabled,
      strictMode: _settings.strictMode,
    ).length;
    final cleanStories = ContentFilterService.filter(
      StoryService.stories,
      (s) => '${s.title} ${s.body}',
      enabled: _settings.enabled,
      strictMode: _settings.strictMode,
    ).length;
    final cleanComics = ContentFilterService.filter(
      ComicService.strips,
      (c) => '${c.title} ${c.panels.map((p) => p.dialogue).join(' ')}',
      enabled: _settings.enabled,
      strictMode: _settings.strictMode,
    ).length;
    final cleanClips = ContentFilterService.filter(
      ClipService.clips,
      (c) => '${c.title} ${c.captions.join(' ')}',
      enabled: _settings.enabled,
      strictMode: _settings.strictMode,
    ).length;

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
                              'Clean Content Filter',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            Text(
                              'Positive & family-friendly guarantee',
                              style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Shield Status Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _settings.enabled
                              ? const [AppTheme.mintTeal, AppTheme.skyBlue]
                              : [Colors.grey.shade400, Colors.grey.shade500],
                        ),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.25),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.verified_user_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _settings.enabled ? 'Filter Active' : 'Filter Paused',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  _settings.strictMode
                                      ? 'Extra-gentle mode for all ages'
                                      : 'Standard family-friendly shield',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _settings.enabled,
                            activeThumbColor: Colors.white,
                            onChanged: (v) => _update(
                              ContentFilterSettings(
                                enabled: v,
                                strictMode: _settings.strictMode,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Strict Mode Card
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Extra-Gentle Mode',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                        subtitle: const Text(
                          'Also filters out mildly negative words',
                          style: TextStyle(fontSize: 12, color: Color(0xFF5C6078)),
                        ),
                        value: _settings.strictMode,
                        activeThumbColor: AppTheme.mintTeal,
                        onChanged: (v) => _update(
                          ContentFilterSettings(
                            enabled: _settings.enabled,
                            strictMode: v,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Verified counts
                    const Text(
                      'Verified Clean Library',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.deepNavy,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.8,
                      children: [
                        _CountCard(
                          label: 'Jokes',
                          count: '$cleanJokes / ${JokeService.jokes.length}',
                          color: AppTheme.sunnyYellow,
                        ),
                        _CountCard(
                          label: 'Stories',
                          count: '$cleanStories / ${StoryService.stories.length}',
                          color: AppTheme.skyBlue,
                        ),
                        _CountCard(
                          label: 'Comics',
                          count: '$cleanComics / ${ComicService.strips.length}',
                          color: AppTheme.berryPurple,
                        ),
                        _CountCard(
                          label: 'Videos',
                          count: '$cleanClips / ${ClipService.clips.length}',
                          color: AppTheme.mintTeal,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Phrase tester
                    const Text(
                      'Test a Phrase',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.deepNavy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _testController,
                      decoration: const InputDecoration(
                        hintText: 'Type a joke or message to check...',
                        prefixIcon: Icon(Icons.check_circle_outline_rounded,
                            color: AppTheme.mintTeal),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _checkPhrase,
                        icon: const Icon(Icons.verified_rounded),
                        label: const Text('Check Content'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.mintTeal,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    if (_testResult != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: (_testResult! ? AppTheme.mintTeal : AppTheme.coralPink)
                              .withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _testResult!
                              ? 'Approved! This phrase looks positive and family-friendly.'
                              : 'Flagged! This phrase may not fit our clean content guidelines.',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _testResult!
                                ? const Color(0xFF057A5C)
                                : const Color(0xFFB52B4A),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final String count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            count,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppTheme.deepNavy,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF5C6078),
            ),
          ),
        ],
      ),
    );
  }
}
