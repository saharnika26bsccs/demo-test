import 'package:material_ui/material_ui.dart';

import '../services/interests_service.dart';
import '../theme/app_theme.dart';

class InterestCategory {
  const InterestCategory({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({
    super.key,
    required this.userName,
    required this.initialSelection,
    required this.onContinue,
    this.onBack,
  });

  final String userName;
  final List<String> initialSelection;
  final ValueChanged<List<String>> onContinue;
  final VoidCallback? onBack;

  static const categories = <InterestCategory>[
    InterestCategory(
      id: 'jokes',
      label: 'Jokes',
      subtitle: 'Quick one-liners',
      icon: Icons.sentiment_very_satisfied_rounded,
      color: AppTheme.sunnyYellow,
    ),
    InterestCategory(
      id: 'funny_stories',
      label: 'Funny Stories',
      subtitle: 'Short relatable tales',
      icon: Icons.menu_book_rounded,
      color: AppTheme.coralPink,
    ),
    InterestCategory(
      id: 'comics',
      label: 'Comics',
      subtitle: 'Lighthearted strips',
      icon: Icons.auto_stories_rounded,
      color: AppTheme.berryPurple,
    ),
    InterestCategory(
      id: 'comedy_clips',
      label: 'Comedy Clips',
      subtitle: 'Bite-sized laughs',
      icon: Icons.play_circle_fill_rounded,
      color: AppTheme.skyBlue,
    ),
    InterestCategory(
      id: 'puns',
      label: 'Puns & Wordplay',
      subtitle: 'Clever groans',
      icon: Icons.lightbulb_rounded,
      color: AppTheme.mintTeal,
    ),
    InterestCategory(
      id: 'wholesome',
      label: 'Wholesome',
      subtitle: 'Feel-good moments',
      icon: Icons.favorite_rounded,
      color: Color(0xFFFF85A1),
    ),
  ];

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  late final Set<String> _selected;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialSelection.toSet();
  }

  void _toggle(String id) {
    setState(() {
      if (_selected.contains(id)) {
        _selected.remove(id);
      } else {
        _selected.add(id);
      }
    });
  }

  Future<void> _saveAndContinue() async {
    if (_selected.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pick at least one humour category to continue!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);
    final chosen = _selected.toList();
    await InterestsService.save(widget.userName, chosen);
    if (!mounted) return;
    setState(() => _isSaving = false);
    widget.onContinue(chosen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFF4E0),
              Color(0xFFFFE5EE),
              Color(0xFFE4FAF3),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (widget.onBack != null)
                      IconButton(
                        onPressed: widget.onBack,
                        icon: const Icon(Icons.arrow_back_rounded),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.deepNavy,
                        ),
                      ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_selected.length} selected',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppTheme.coralPink,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'What makes you laugh?',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.deepNavy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose your favourite humour categories to personalize your LaughLub feed.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF5C6078),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    itemCount: InterestsScreen.categories.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 1.05,
                    ),
                    itemBuilder: (context, index) {
                      final cat = InterestsScreen.categories[index];
                      final selected = _selected.contains(cat.id);
                      return InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () => _toggle(cat.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: selected ? cat.color : Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: selected ? cat.color : Colors.transparent,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: cat.color.withValues(alpha: selected ? 0.35 : 0.14),
                                blurRadius: selected ? 18 : 12,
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
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? Colors.white.withValues(alpha: 0.28)
                                          : cat.color.withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Icon(
                                      cat.icon,
                                      size: 26,
                                      color: selected ? Colors.white : cat.color,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (selected)
                                    const Icon(
                                      Icons.check_circle_rounded,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                cat.label,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: selected ? Colors.white : AppTheme.deepNavy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                cat.subtitle,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: selected
                                      ? Colors.white.withValues(alpha: 0.9)
                                      : const Color(0xFF7B7F94),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isSaving ? null : _saveAndContinue,
                    icon: _isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
                          )
                        : const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Save & Continue'),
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
