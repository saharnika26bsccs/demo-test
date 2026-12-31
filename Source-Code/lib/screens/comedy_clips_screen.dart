import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../services/clip_service.dart';
import '../theme/app_theme.dart';

class ComedyClipsScreen extends StatefulWidget {
  const ComedyClipsScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<ComedyClipsScreen> createState() => _ComedyClipsScreenState();
}

class _ComedyClipsScreenState extends State<ComedyClipsScreen> {
  String _selectedCategory = 'All';
  final Set<String> _likedIds = {};

  void _openPlayer(ComedyClip clip) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ClipPlayerSheet(
        clip: clip,
        initiallyLiked: _likedIds.contains(clip.id),
        onToggleLike: () {
          setState(() {
            if (_likedIds.contains(clip.id)) {
              _likedIds.remove(clip.id);
            } else {
              _likedIds.add(clip.id);
            }
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final clips = ClipService.byCategory(_selectedCategory);

    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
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
                        'Comedy Clips',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.deepNavy,
                        ),
                      ),
                      Text(
                        'Short, clean & funny videos',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF5C6078),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: ClipService.categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = ClipService.categories[index];
                  final selected = cat == _selectedCategory;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: AppTheme.skyBlue,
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
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                itemCount: clips.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final clip = clips[index];
                  final liked = _likedIds.contains(clip.id);
                  return InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => _openPlayer(clip),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: clip.color.withValues(alpha: 0.16),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Colorful video thumbnail
                          Container(
                            height: 150,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  clip.color,
                                  clip.color.withValues(alpha: 0.7),
                                ],
                              ),
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(24),
                              ),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Icon(
                                  clip.icon,
                                  size: 86,
                                  color: Colors.white.withValues(alpha: 0.28),
                                ),
                                Container(
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.play_arrow_rounded,
                                    color: clip.color,
                                    size: 36,
                                  ),
                                ),
                                Positioned(
                                  right: 12,
                                  bottom: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.deepNavy.withValues(alpha: 0.78),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      clip.duration,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        clip.title,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: AppTheme.deepNavy,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${clip.creator} • ${clip.category}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF7B7F94),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (liked) {
                                        _likedIds.remove(clip.id);
                                      } else {
                                        _likedIds.add(clip.id);
                                      }
                                    });
                                  },
                                  icon: Icon(
                                    liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                    color: AppTheme.coralPink,
                                  ),
                                ),
                                Text(
                                  '${clip.likes + (liked ? 1 : 0)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.deepNavy,
                                  ),
                                ),
                              ],
                            ),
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

class _ClipPlayerSheet extends StatefulWidget {
  const _ClipPlayerSheet({
    required this.clip,
    required this.initiallyLiked,
    required this.onToggleLike,
  });

  final ComedyClip clip;
  final bool initiallyLiked;
  final VoidCallback onToggleLike;

  @override
  State<_ClipPlayerSheet> createState() => _ClipPlayerSheetState();
}

class _ClipPlayerSheetState extends State<_ClipPlayerSheet> {
  Timer? _timer;
  bool _isPlaying = true;
  late bool _liked;
  int _elapsed = 0;

  @override
  void initState() {
    super.initState();
    _liked = widget.initiallyLiked;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || !_isPlaying) return;
      setState(() {
        if (_elapsed < widget.clip.durationSeconds) {
          _elapsed++;
        } else {
          _isPlaying = false;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clip = widget.clip;
    final progress = (_elapsed / clip.durationSeconds).clamp(0.0, 1.0);
    final captionIndex =
        ((progress * clip.captions.length).floor()).clamp(0, clip.captions.length - 1);

    return Container(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
      decoration: const BoxDecoration(
        color: AppTheme.deepNavy,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            height: 220,
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [clip.color, clip.color.withValues(alpha: 0.65)],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(clip.icon, size: 64, color: Colors.white),
                const SizedBox(height: 16),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    clip.captions[captionIndex],
                    key: ValueKey(captionIndex),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(clip.color),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      clip.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      clip.creator,
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _liked = !_liked;
                  });
                  widget.onToggleLike();
                },
                icon: Icon(
                  _liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: AppTheme.coralPink,
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    if (_elapsed >= clip.durationSeconds) {
                      _elapsed = 0;
                    }
                    _isPlaying = !_isPlaying;
                  });
                },
                icon: Icon(
                  _isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                  color: Colors.white,
                  size: 38,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
