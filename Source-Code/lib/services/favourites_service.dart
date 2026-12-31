import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class FavouriteCard {
  const FavouriteCard({
    required this.id,
    required this.kind,
    required this.text,
    required this.author,
    required this.colorIndex,
  });

  final String id;
  final String kind; // 'Joke' or 'Quote'
  final String text;
  final String author;
  final int colorIndex;

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind,
        'text': text,
        'author': author,
        'colorIndex': colorIndex,
      };

  factory FavouriteCard.fromJson(Map<String, dynamic> json) => FavouriteCard(
        id: json['id'] as String? ?? '',
        kind: json['kind'] as String? ?? 'Joke',
        text: json['text'] as String? ?? '',
        author: json['author'] as String? ?? 'LaughLub',
        colorIndex: json['colorIndex'] as int? ?? 0,
      );
}

class FavouritesService {
  static const _key = 'laughlub_favourites';

  static Future<List<FavouriteCard>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) {
      return const [
        FavouriteCard(
          id: 'seed_1',
          kind: 'Quote',
          text: 'A good laugh is sunshine in the house.',
          author: 'LaughLub',
          colorIndex: 0,
        ),
        FavouriteCard(
          id: 'seed_2',
          kind: 'Joke',
          text: 'What do you call a bear with no teeth?\nA gummy bear!',
          author: 'LaughLub',
          colorIndex: 1,
        ),
      ];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => FavouriteCard.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> save(List<FavouriteCard> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(items.map((e) => e.toJson()).toList()));
  }
}
