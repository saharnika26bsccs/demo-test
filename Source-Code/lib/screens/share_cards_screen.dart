import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/joke_service.dart';
import '../theme/app_theme.dart';

class ShareCardsScreen extends StatefulWidget {
  const ShareCardsScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<ShareCardsScreen> createState() => _ShareCardsScreenState();
}

class _ShareCardsScreenState extends State<ShareCardsScreen> {
  bool _isQuoteMode = false;
  int _themeIndex = 0;
  int _presetIndex = 0;
  late final TextEditingController _textController;
  final _authorController = TextEditingController(text: 'LaughLub');

  static const _themes = <List<Color>>[
    [AppTheme.coralPink, Color(0xFFFF9F68)],
    [AppTheme.mintTeal, AppTheme.skyBlue],
    [AppTheme.berryPurple, Color(0xFFFF6B8B)],
    [AppTheme.sunnyYellow, Color(0xFFFF9F1C)],
    [Color(0xFF3A86FF), Color(0xFF8338EC)],
  ];

  static const _quotes = <String>[
    'A good laugh is sunshine in the house.',
    'Life is better when you’re laughing.',
    'Today’s forecast: 100% chance of good vibes.',
    'Smile—it confuses everyone who expects Monday blues.',
    'Happiness is a choice, and laughter is its soundtrack.',
  ];

  @override
  void initState() {
    super.initState();
    final joke = JokeService.jokes.first;
    _textController = TextEditingController(
      text: '${joke.setup}\n\n${joke.punchline}',
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  void _loadRandomPreset() {
    setState(() {
      if (_isQuoteMode) {
        _presetIndex = (_presetIndex + 1) % _quotes.length;
        _textController.text = _quotes[_presetIndex];
      } else {
        _presetIndex = (_presetIndex + 1) % JokeService.jokes.length;
        final joke = JokeService.jokes[_presetIndex];
        _textController.text = '${joke.setup}\n\n${joke.punchline}';
      }
    });
  }

  Future<void> _copyCardText() async {
    final content =
        '${_textController.text.trim()}\n— ${_authorController.text.trim().isEmpty ? 'LaughLub' : _authorController.text.trim()}';
    await Clipboard.setData(ClipboardData(text: content));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Card text copied! Paste it anywhere to share.'),
      ),
    );
  }

  void _openShareSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
        decoration: const BoxDecoration(
          color: AppTheme.warmCream,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Share Card with Friends',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppTheme.deepNavy,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppTheme.mintTeal,
                child: Icon(Icons.copy_rounded, color: Colors.white),
              ),
              title: const Text('Copy Card Text', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Ready to paste in WhatsApp, SMS or chat'),
              onTap: () {
                Navigator.of(context).pop();
                _copyCardText();
              },
            ),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppTheme.coralPink,
                child: Icon(Icons.send_rounded, color: Colors.white),
              ),
              title: const Text('Send to Friends', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Quick share text summary'),
              onTap: () {
                Navigator.of(context).pop();
                _copyCardText();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = _themes[_themeIndex];

    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: SingleChildScrollView(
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
                        'Shareable Cards',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.deepNavy,
                        ),
                      ),
                      Text(
                        'Create & share smiles',
                        style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Mode toggle
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Center(child: Text('Joke Card')),
                      selected: !_isQuoteMode,
                      onSelected: (_) {
                        setState(() => _isQuoteMode = false);
                        _loadRandomPreset();
                      },
                      selectedColor: AppTheme.coralPink,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: !_isQuoteMode ? Colors.white : AppTheme.deepNavy,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ChoiceChip(
                      label: const Center(child: Text('Funny Quote')),
                      selected: _isQuoteMode,
                      onSelected: (_) {
                        setState(() => _isQuoteMode = true);
                        _loadRandomPreset();
                      },
                      selectedColor: AppTheme.berryPurple,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _isQuoteMode ? Colors.white : AppTheme.deepNavy,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Live Card Preview
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 220),
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: colors.first.withValues(alpha: 0.35),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isQuoteMode
                          ? Icons.format_quote_rounded
                          : Icons.sentiment_very_satisfied_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _textController.text.trim().isEmpty
                          ? 'Type your joke or quote below!'
                          : _textController.text.trim(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.24),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '— ${_authorController.text.trim().isEmpty ? 'LaughLub' : _authorController.text.trim()}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Theme color dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_themes.length, (i) {
                  final selected = i == _themeIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _themeIndex = i),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      width: selected ? 38 : 30,
                      height: selected ? 38 : 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: _themes[i]),
                        border: selected
                            ? Border.all(color: AppTheme.deepNavy, width: 3)
                            : null,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 18),

              // Editable fields
              TextField(
                controller: _textController,
                maxLines: 3,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: _isQuoteMode ? 'Quote text' : 'Joke text',
                  hintText: 'Write something cheerful...',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _authorController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Signed by',
                  prefixIcon: Icon(Icons.edit_rounded, color: AppTheme.coralPink),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _loadRandomPreset,
                      icon: const Icon(Icons.shuffle_rounded),
                      label: const Text('Random'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.deepNavy,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _openShareSheet,
                      icon: const Icon(Icons.share_rounded),
                      label: const Text('Share Card'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
