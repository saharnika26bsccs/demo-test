import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.onOpenReminder,
    required this.onOpenInterests,
    required this.onOpenContentFilter,
    required this.onLogout,
    required this.onBack,
  });

  final VoidCallback onOpenReminder;
  final VoidCallback onOpenInterests;
  final VoidCallback onOpenContentFilter;
  final VoidCallback onLogout;
  final VoidCallback onBack;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const _soundsKey = 'laughlub_pref_sounds';
  static const _autoPlayKey = 'laughlub_pref_autoplay';
  static const _anonDefaultKey = 'laughlub_privacy_anonymous';
  static const _analyticsKey = 'laughlub_privacy_analytics';

  bool _soundsEnabled = true;
  bool _autoPlayClips = false;
  bool _anonymousByDefault = true;
  bool _shareUsageData = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _soundsEnabled = prefs.getBool(_soundsKey) ?? true;
      _autoPlayClips = prefs.getBool(_autoPlayKey) ?? false;
      _anonymousByDefault = prefs.getBool(_anonDefaultKey) ?? true;
      _shareUsageData = prefs.getBool(_analyticsKey) ?? false;
      _loading = false;
    });
  }

  Future<void> _saveBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.warmCream,
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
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
                              'Settings',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.deepNavy,
                              ),
                            ),
                            Text(
                              'Preferences, notifications & privacy',
                              style: TextStyle(fontSize: 13, color: Color(0xFF5C6078)),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    const _SectionLabel('Personalization & Alerts'),
                    _LinkTile(
                      icon: Icons.notifications_active_rounded,
                      color: AppTheme.skyBlue,
                      title: 'Daily Notifications',
                      subtitle: 'Manage laugh break reminder time & message',
                      onTap: widget.onOpenReminder,
                    ),
                    const SizedBox(height: 10),
                    _LinkTile(
                      icon: Icons.tune_rounded,
                      color: AppTheme.coralPink,
                      title: 'Update Humour Interests',
                      subtitle: 'Choose jokes, stories, comics & clips',
                      onTap: widget.onOpenInterests,
                    ),
                    const SizedBox(height: 20),

                    const _SectionLabel('App Preferences'),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        children: [
                          SwitchListTile(
                            title: const Text(
                              'Cheerful Sound Effects',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: const Text(
                              'Play soft chimes on streaks & badges',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: _soundsEnabled,
                            activeThumbColor: AppTheme.mintTeal,
                            onChanged: (v) {
                              setState(() => _soundsEnabled = v);
                              _saveBool(_soundsKey, v);
                            },
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          SwitchListTile(
                            title: const Text(
                              'Auto-play Comedy Clips',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: const Text(
                              'Start clip captions automatically',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: _autoPlayClips,
                            activeThumbColor: AppTheme.mintTeal,
                            onChanged: (v) {
                              setState(() => _autoPlayClips = v);
                              _saveBool(_autoPlayKey, v);
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    const _SectionLabel('Privacy & Safety'),
                    _LinkTile(
                      icon: Icons.verified_user_rounded,
                      color: AppTheme.mintTeal,
                      title: 'Clean Content Filter',
                      subtitle: 'Family-friendly & extra-gentle protection',
                      onTap: widget.onOpenContentFilter,
                    ),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        children: [
                          SwitchListTile(
                            title: const Text(
                              'Anonymous Posting Default',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: const Text(
                              'Hide your name in community sharing',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: _anonymousByDefault,
                            activeThumbColor: AppTheme.berryPurple,
                            onChanged: (v) {
                              setState(() => _anonymousByDefault = v);
                              _saveBool(_anonDefaultKey, v);
                            },
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          SwitchListTile(
                            title: const Text(
                              'Anonymous Usage Stats',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: const Text(
                              'Help us improve LaughLub offline',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: _shareUsageData,
                            activeThumbColor: AppTheme.berryPurple,
                            onChanged: (v) {
                              setState(() => _shareUsageData = v);
                              _saveBool(_analyticsKey, v);
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: widget.onLogout,
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Sign Out'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.coralPink,
                          side: const BorderSide(color: AppTheme.coralPink, width: 1.5),
                          padding: const EdgeInsets.symmetric(vertical: 16),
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
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: AppTheme.deepNavy,
        ),
      ),
    );
  }
}

class _LinkTile extends StatelessWidget {
  const _LinkTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.deepNavy,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF5C6078)),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF9FA3B8)),
          ],
        ),
      ),
    );
  }
}
