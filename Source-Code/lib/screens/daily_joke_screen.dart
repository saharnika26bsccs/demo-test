import 'package:material_ui/material_ui.dart';

import '../services/joke_service.dart';
import '../theme/app_theme.dart';

class DailyJokeScreen extends StatefulWidget {
  const DailyJokeScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<DailyJokeScreen> createState() => _DailyJokeScreenState();
}

class _DailyJokeScreenState extends State<DailyJokeScreen> {
  late int _currentIndex;
  bool _showPunchline = false;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = JokeService.indexForToday();
  }

  void _nextJoke() {
    setState(() {
      _currentIndex = JokeService.randomNextIndex(_currentIndex);
      _showPunchline = false;
      _isFavorite = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final joke = JokeService.jokes[_currentIndex];
    final isToday = _currentIndex == JokeService.indexForToday();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFF1C1),
              Color(0xFFFFDCE5),
              Color(0xFFD9F7EE),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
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
                      'Daily Joke',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.deepNavy,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        setState(() => _isFavorite = !_isFavorite);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(_isFavorite ? 'Saved to favorites!' : 'Removed from favorites'),
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: Icon(
                        _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: AppTheme.coralPink,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Expanded(
                  child: Center(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.coralPink.withValues(alpha: 0.18),
                            blurRadius: 28,
                            offset: const Offset(0, 14),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Wrap(
                            spacing: 8,
                            children: [
                              if (isToday)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppTheme.sunnyYellow.withValues(alpha: 0.4),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.wb_sunny_rounded, size: 15, color: Color(0xFFE07A00)),
                                      SizedBox(width: 5),
                                      Text(
                                        'Joke of the Day',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: AppTheme.deepNavy,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppTheme.mintTeal.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  joke.category,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF058F6C),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          const Icon(
                            Icons.sentiment_very_satisfied_rounded,
                            size: 56,
                            color: AppTheme.coralPink,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            joke.setup,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.deepNavy,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 24),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: _showPunchline
                                ? Container(
                                    key: const ValueKey('punchline'),
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(18),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [AppTheme.coralPink, Color(0xFFFF9F68)],
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      joke.punchline,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                : OutlinedButton.icon(
                                    key: const ValueKey('reveal'),
                                    onPressed: () => setState(() => _showPunchline = true),
                                    icon: const Icon(Icons.visibility_rounded),
                                    label: const Text('Reveal Punchline'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppTheme.coralPink,
                                      side: const BorderSide(color: AppTheme.coralPink, width: 1.8),
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _nextJoke,
                    icon: const Icon(Icons.shuffle_rounded),
                    label: const Text('View Another Joke'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
