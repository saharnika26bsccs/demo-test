import 'dart:math';

class Joke {
  const Joke({
    required this.setup,
    required this.punchline,
    required this.category,
  });

  final String setup;
  final String punchline;
  final String category;
}

class JokeService {
  static final _random = Random();

  static const jokes = <Joke>[
    Joke(
      setup: "Why don't scientists trust atoms?",
      punchline: 'Because they make up everything!',
      category: 'Science',
    ),
    Joke(
      setup: 'What do you call a fake noodle?',
      punchline: 'An impasta!',
      category: 'Food',
    ),
    Joke(
      setup: 'Why did the scarecrow win an award?',
      punchline: 'Because he was outstanding in his field!',
      category: 'Classic',
    ),
    Joke(
      setup: 'What do you call a bear with no teeth?',
      punchline: 'A gummy bear!',
      category: 'Animals',
    ),
    Joke(
      setup: 'Why did the bicycle fall over?',
      punchline: 'Because it was two-tired!',
      category: 'Pun',
    ),
    Joke(
      setup: 'What do you call cheese that is not yours?',
      punchline: 'Nacho cheese!',
      category: 'Food',
    ),
    Joke(
      setup: 'Why could the pony not sing a lullaby?',
      punchline: 'Because she was a little horse!',
      category: 'Animals',
    ),
    Joke(
      setup: 'What do you get when you cross a snowman and a vampire?',
      punchline: 'Frostbite!',
      category: 'Silly',
    ),
    Joke(
      setup: 'Why did the math book look so sad?',
      punchline: 'Because it had too many problems!',
      category: 'School',
    ),
    Joke(
      setup: 'How do you organize a space party?',
      punchline: 'You planet!',
      category: 'Space',
    ),
    Joke(
      setup: 'Why did the tomato turn red?',
      punchline: 'Because it saw the salad dressing!',
      category: 'Food',
    ),
    Joke(
      setup: 'What kind of tree fits in your hand?',
      punchline: 'A palm tree!',
      category: 'Nature',
    ),
    Joke(
      setup: 'What do you call a sleeping bull?',
      punchline: 'A bulldozer!',
      category: 'Animals',
    ),
    Joke(
      setup: 'Why did the golfer bring two pairs of pants?',
      punchline: 'In case he got a hole in one!',
      category: 'Sports',
    ),
    Joke(
      setup: 'What do clouds wear under their raincoats?',
      punchline: 'Thunderwear!',
      category: 'Weather',
    ),
    Joke(
      setup: 'What did the ocean say to the beach?',
      punchline: 'Nothing, it just waved!',
      category: 'Nature',
    ),
    Joke(
      setup: 'Why did the cookie go to the doctor?',
      punchline: 'Because it was feeling crummy!',
      category: 'Food',
    ),
    Joke(
      setup: 'What has ears but cannot hear?',
      punchline: 'A cornfield!',
      category: 'Riddle',
    ),
    Joke(
      setup: 'Why are frogs so happy?',
      punchline: 'They eat whatever bugs them!',
      category: 'Animals',
    ),
    Joke(
      setup: 'What did one wall say to the other wall?',
      punchline: "I'll meet you at the corner!",
      category: 'Classic',
    ),
  ];

  /// Returns a deterministic index for today's date so every day features a
  /// fresh joke automatically.
  static int indexForToday() {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    return dayOfYear % jokes.length;
  }

  /// Picks a different joke index than [currentIndex].
  static int randomNextIndex(int currentIndex) {
    if (jokes.length <= 1) return 0;
    var next = _random.nextInt(jokes.length);
    while (next == currentIndex) {
      next = _random.nextInt(jokes.length);
    }
    return next;
  }
}
