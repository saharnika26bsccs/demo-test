import 'package:material_ui/material_ui.dart';

import '../services/comic_service.dart';
import '../theme/app_theme.dart';

class ComicsScreen extends StatefulWidget {
  const ComicsScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<ComicsScreen> createState() => _ComicsScreenState();
}

class _ComicsScreenState extends State<ComicsScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final strip = ComicService.strips[_selectedIndex];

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
                        'Comics Corner',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.deepNavy,
                        ),
                      ),
                      Text(
                        'Colorful mini comic strips',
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
                itemCount: ComicService.strips.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final item = ComicService.strips[index];
                  final selected = index == _selectedIndex;
                  return ChoiceChip(
                    label: Text(item.series),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedIndex = index),
                    selectedColor: item.themeColor,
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
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      decoration: BoxDecoration(
                        color: strip.themeColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.auto_stories_rounded, color: Colors.white),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              strip.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Text(
                            '${_selectedIndex + 1}/${ComicService.strips.length}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(strip.panels.length, (i) {
                      final panel = strip.panels[i];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _ComicPanelCard(panelNumber: i + 1, panel: panel),
                      );
                    }),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _selectedIndex > 0
                                ? () => setState(() => _selectedIndex--)
                                : null,
                            icon: const Icon(Icons.chevron_left_rounded),
                            label: const Text('Previous'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppTheme.deepNavy,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                _selectedIndex =
                                    (_selectedIndex + 1) % ComicService.strips.length;
                              });
                            },
                            icon: const Icon(Icons.chevron_right_rounded),
                            label: const Text('Next Strip'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ComicPanelCard extends StatelessWidget {
  const _ComicPanelCard({
    required this.panelNumber,
    required this.panel,
  });

  final int panelNumber;
  final ComicPanel panel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: panel.bgColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.deepNavy, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F1A1F36),
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Cartoon character avatar
          Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: panel.accentColor,
                  border: Border.all(color: AppTheme.deepNavy, width: 2.5),
                ),
                child: Icon(panel.icon, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 6),
              Text(
                panel.character,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.deepNavy,
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          // Speech bubble + SFX
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppTheme.deepNavy,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'PANEL $panelNumber',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Transform.rotate(
                      angle: 0.08,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.sunnyYellow,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppTheme.deepNavy, width: 1.8),
                        ),
                        child: Text(
                          panel.sfx,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.deepNavy,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppTheme.deepNavy, width: 1.8),
                  ),
                  child: Text(
                    panel.dialogue,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.deepNavy,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
