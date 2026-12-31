import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/favourites_service.dart';
import '../theme/app_theme.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  List<FavouriteCard> _items = [];
  bool _loading = true;

  static const _palettes = <List<Color>>[
    [AppTheme.coralPink, Color(0xFFFF9F68)],
    [AppTheme.mintTeal, AppTheme.skyBlue],
    [AppTheme.berryPurple, Color(0xFFFF6B8B)],
    [AppTheme.sunnyYellow, Color(0xFFFF9F1C)],
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await FavouritesService.load();
    if (!mounted) return;
    setState(() {
      _items = loaded;
      _loading = false;
    });
  }

  Future<void> _share(FavouriteCard card) async {
    await Clipboard.setData(
      ClipboardData(text: '${card.text}\n— ${card.author} (${card.kind})'),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Copied! Ready to share with friends.'),
      ),
    );
  }

  Future<void> _remove(String id) async {
    final updated = _items.where((c) => c.id != id).toList();
    setState(() => _items = updated);
    await FavouritesService.save(updated);
  }

  void _openAddSheet() {
    final textController = TextEditingController();
    var kind = 'Joke';
    var colorIndex = 0;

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
                  'Add Favourite Card',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.deepNavy,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: ['Joke', 'Quote'].map((k) {
                    final selected = kind == k;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(k),
                        selected: selected,
                        onSelected: (_) => setModalState(() => kind = k),
                        selectedColor: AppTheme.coralPink,
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : AppTheme.deepNavy,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: textController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Write a favourite joke or quote...',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: List.generate(_palettes.length, (i) {
                    final selected = colorIndex == i;
                    return GestureDetector(
                      onTap: () => setModalState(() => colorIndex = i),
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
                  child: ElevatedButton(
                    onPressed: () async {
                      final text = textController.text.trim();
                      if (text.isEmpty) return;
                      final next = [
                        FavouriteCard(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          kind: kind,
                          text: text,
                          author: 'Me',
                          colorIndex: colorIndex,
                        ),
                        ..._items,
                      ];
                      setState(() => _items = next);
                      await FavouritesService.save(next);
                      if (context.mounted) Navigator.of(context).pop();
                    },
                    child: const Text('Save to Favourites'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddSheet,
        backgroundColor: AppTheme.coralPink,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Card', style: TextStyle(fontWeight: FontWeight.w800)),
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
                        'Favourites',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.deepNavy,
                        ),
                      ),
                      Text(
                        'Your saved joke & quote cards',
                        style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _items.isEmpty
                      ? const Center(
                          child: Text(
                            'No favourites yet.\nTap "New Card" to save one!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: Color(0xFF5C6078),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 6, 20, 96),
                          itemCount: _items.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final card = _items[index];
                            final colors = _palettes[card.colorIndex % _palettes.length];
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
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(alpha: 0.24),
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Text(
                                          card.kind,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        onPressed: () => _share(card),
                                        icon: const Icon(Icons.share_rounded, color: Colors.white),
                                        tooltip: 'Share',
                                      ),
                                      IconButton(
                                        onPressed: () => _remove(card.id),
                                        icon: const Icon(Icons.delete_outline_rounded,
                                            color: Colors.white),
                                        tooltip: 'Remove',
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    card.text,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    '— ${card.author}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w700,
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
