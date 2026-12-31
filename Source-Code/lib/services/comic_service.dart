import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ComicPanel {
  const ComicPanel({
    required this.character,
    required this.dialogue,
    required this.sfx,
    required this.bgColor,
    required this.accentColor,
    required this.icon,
  });

  final String character;
  final String dialogue;
  final String sfx;
  final Color bgColor;
  final Color accentColor;
  final IconData icon;
}

class ComicStrip {
  const ComicStrip({
    required this.title,
    required this.series,
    required this.themeColor,
    required this.panels,
  });

  final String title;
  final String series;
  final Color themeColor;
  final List<ComicPanel> panels;
}

class ComicService {
  static const strips = <ComicStrip>[
    ComicStrip(
      title: 'Monday Morning Coffee',
      series: 'Beep the Robot',
      themeColor: AppTheme.skyBlue,
      panels: [
        ComicPanel(
          character: 'Beep',
          dialogue: 'Status report: Battery at 3%. Brain at 0%.',
          sfx: 'BEEP...',
          bgColor: Color(0xFFE3F7FF),
          accentColor: AppTheme.skyBlue,
          icon: Icons.smart_toy_rounded,
        ),
        ComicPanel(
          character: 'Beep',
          dialogue: 'Deploying emergency cup of warm cocoa!',
          sfx: 'SLURP!',
          bgColor: Color(0xFFFFF4D6),
          accentColor: AppTheme.sunnyYellow,
          icon: Icons.local_cafe_rounded,
        ),
        ComicPanel(
          character: 'Beep',
          dialogue: 'Power level: 1000%! Ready to conquer Tuesday!',
          sfx: 'ZAP!',
          bgColor: Color(0xFFDFFAF1),
          accentColor: AppTheme.mintTeal,
          icon: Icons.bolt_rounded,
        ),
      ],
    ),
    ComicStrip(
      title: 'The Red Dot Mystery',
      series: 'Biscuit the Cat',
      themeColor: AppTheme.coralPink,
      panels: [
        ComicPanel(
          character: 'Biscuit',
          dialogue: 'A glowing red bug has entered my living room.',
          sfx: 'STARE!',
          bgColor: Color(0xFFFFE6EE),
          accentColor: AppTheme.coralPink,
          icon: Icons.pets_rounded,
        ),
        ComicPanel(
          character: 'Biscuit',
          dialogue: 'Initiating ultra-stealthy pounce maneuver!',
          sfx: 'BOING!',
          bgColor: Color(0xFFFFF3E0),
          accentColor: Color(0xFFFF9F68),
          icon: Icons.flash_on_rounded,
        ),
        ComicPanel(
          character: 'Biscuit',
          dialogue: 'I caught the carpet. Totally meant to do that.',
          sfx: 'THUD!',
          bgColor: Color(0xFFEDE7FF),
          accentColor: AppTheme.berryPurple,
          icon: Icons.sentiment_satisfied_alt_rounded,
        ),
      ],
    ),
    ComicStrip(
      title: 'Cloudy Day Pep Talk',
      series: 'Sunny & Rainy',
      themeColor: AppTheme.sunnyYellow,
      panels: [
        ComicPanel(
          character: 'Rainy',
          dialogue: 'Sorry everyone, I accidentally brought a drizzle.',
          sfx: 'DRIP!',
          bgColor: Color(0xFFE6F2FF),
          accentColor: AppTheme.skyBlue,
          icon: Icons.cloud_rounded,
        ),
        ComicPanel(
          character: 'Sunny',
          dialogue: 'No worries! Team up with me for one second!',
          sfx: 'WHOOSH!',
          bgColor: Color(0xFFFFF6CC),
          accentColor: AppTheme.sunnyYellow,
          icon: Icons.wb_sunny_rounded,
        ),
        ComicPanel(
          character: 'Both',
          dialogue: 'Surprise! We just painted a giant rainbow!',
          sfx: 'TA-DA!',
          bgColor: Color(0xFFE4FAF2),
          accentColor: AppTheme.mintTeal,
          icon: Icons.auto_awesome_rounded,
        ),
      ],
    ),
    ComicStrip(
      title: 'The Big Sing-Along',
      series: 'Puddles the Frog',
      themeColor: AppTheme.mintTeal,
      panels: [
        ComicPanel(
          character: 'Puddles',
          dialogue: 'Testing, testing... is this lily pad mic on?',
          sfx: 'TAP TAP',
          bgColor: Color(0xFFDFFAF1),
          accentColor: AppTheme.mintTeal,
          icon: Icons.mic_rounded,
        ),
        ComicPanel(
          character: 'Puddles',
          dialogue: 'RIBBIT! RIBBIT! (That is the chorus.)',
          sfx: 'RIBBIT!',
          bgColor: Color(0xFFFFF2CC),
          accentColor: AppTheme.sunnyYellow,
          icon: Icons.music_note_rounded,
        ),
        ComicPanel(
          character: 'Pond',
          dialogue: 'Encore! The fireflies gave it five stars!',
          sfx: 'CLAP!',
          bgColor: Color(0xFFFFE5EE),
          accentColor: AppTheme.coralPink,
          icon: Icons.star_rounded,
        ),
      ],
    ),
  ];
}
