import 'package:material_ui/material_ui.dart';

import '../services/content_filter_service.dart';
import '../theme/app_theme.dart';

class _CommunityPost {
  _CommunityPost({
    required this.id,
    required this.author,
    required this.kind,
    required this.text,
    required this.paletteIndex,
    required this.cheers,
    this.cheered = false,
  });

  final String id;
  final String author;
  final String kind;
  final String text;
  final int paletteIndex;
  int cheers;
  bool cheered;
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({
    super.key,
    required this.userName,
    required this.onBack,
  });

  final String userName;
  final VoidCallback onBack;

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  static const _palettes = <List<Color>>[
    [AppTheme.coralPink, Color(0xFFFF9F68)],
    [AppTheme.mintTeal, AppTheme.skyBlue],
    [AppTheme.berryPurple, Color(0xFFFF6B8B)],
    [AppTheme.sunnyYellow, Color(0xFFFF9F1C)],
  ];

  final List<_CommunityPost> _posts = [
    _CommunityPost(
      id: 'p1',
      author: 'SunnySmile',
      kind: 'Funny Card',
      text: 'I told my suitcase there will be no vacation this year. Now I am dealing with emotional baggage!',
      paletteIndex: 0,
      cheers: 24,
    ),
    _CommunityPost(
      id: 'p2',
      author: 'Anonymous',
      kind: 'Positive Note',
      text: 'Drink some water, stretch your shoulders, and remember you made someone smile today.',
      paletteIndex: 1,
      cheers: 38,
    ),
    _CommunityPost(
      id: 'p3',
      author: 'HappyDuck',
      kind: 'Quote',
      text: 'Laughter is the shortest distance between two friends.',
      paletteIndex: 2,
      cheers: 19,
    ),
  ];

  void _openShareSheet() {
    final textController = TextEditingController();
    var shareAnonymously = true;
    var kind = 'Funny Card';
    var paletteIndex = 0;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
            decoration: const BoxDecoration(
              color: AppTheme.warmCream,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Share Positive Humour',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.deepNavy,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Posts are checked by our Clean Content Filter.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF5C6078)),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: ['Funny Card', 'Positive Note', 'Quote'].map((k) {
                    final selected = kind == k;
                    return ChoiceChip(
                      label: Text(k),
                      selected: selected,
                      onSelected: (_) => setModalState(() => kind = k),
                      selectedColor: AppTheme.coralPink,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: selected ? Colors.white : AppTheme.deepNavy,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: textController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Share a clean joke or uplifting thought...',
                  ),
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Share anonymously',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    shareAnonymously
                        ? 'Your name stays private'
                        : 'Posting as ${widget.userName}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  value: shareAnonymously,
                  activeThumbColor: AppTheme.mintTeal,
                  onChanged: (v) => setModalState(() => shareAnonymously = v),
                ),
                const SizedBox(height: 8),
                Row(
                  children: List.generate(_palettes.length, (i) {
                    final selected = paletteIndex == i;
                    return GestureDetector(
                      onTap: () => setModalState(() => paletteIndex = i),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        width: selected ? 34 : 28,
                        height: selected ? 34 : 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(colors: _palettes[i]),
                          border: selected
                              ? Border.all(color: AppTheme.deepNavy, width: 2.5)
                              : null,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final text = textController.text.trim();
                      if (text.isEmpty) return;
                      if (!ContentFilterService.isClean(text)) {
                        ScaffoldMessenger.of(this.context).showSnackBar(
                          const SnackBar(
                            behavior: SnackBarBehavior.floating,
                            content: Text(
                              'Please keep posts positive and family-friendly!',
                            ),
                          ),
                        );
                        return;
                      }
                      setState(() {
                        _posts.insert(
                          0,
                          _CommunityPost(
                            id: DateTime.now().microsecondsSinceEpoch.toString(),
                            author: shareAnonymously ? 'Anonymous' : widget.userName,
                            kind: kind,
                            text: text,
                            paletteIndex: paletteIndex,
                            cheers: 1,
                            cheered: true,
                          ),
                        );
                      });
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.send_rounded),
                    label: const Text('Post Safely'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _reportPost(String id) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Thanks for helping keep LaughLub safe. Post hidden.'),
      ),
    );
    setState(() {
      _posts.removeWhere((p) => p.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openShareSheet,
        backgroundColor: AppTheme.coralPink,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Share', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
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
                        'Community',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.deepNavy,
                        ),
                      ),
                      Text(
                        'Safe, kind & funny moments',
                        style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 96),
                itemCount: _posts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final post = _posts[index];
                  final colors = _palettes[post.paletteIndex % _palettes.length];
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: colors,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: colors.first.withValues(alpha: 0.28),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.24),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                '${post.kind} • ${post.author}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              tooltip: 'Report / hide',
                              onPressed: () => _reportPost(post.id),
                              icon: const Icon(Icons.flag_outlined, color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          post.text,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            setState(() {
                              post.cheered = !post.cheered;
                              post.cheers += post.cheered ? 1 : -1;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.24),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  post.cheered
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '${post.cheers} cheers',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
