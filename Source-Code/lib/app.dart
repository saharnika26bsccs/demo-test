import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

enum _AppStage { welcome, login, home }

class LaughLubApp extends StatefulWidget {
  const LaughLubApp({super.key});

  @override
  State<LaughLubApp> createState() => _LaughLubAppState();
}

class _LaughLubAppState extends State<LaughLubApp> {
  _AppStage _stage = _AppStage.welcome;
  String _userName = 'Friend';

  void _goToLogin() => setState(() => _stage = _AppStage.login);

  void _goToHome(String name) {
    setState(() {
      _userName = name;
      _stage = _AppStage.home;
    });
  }

  void _goToWelcome() => setState(() => _stage = _AppStage.welcome);

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (_stage) {
      case _AppStage.welcome:
        body = WelcomeScreen(
          onGetStarted: _goToLogin,
          onExploreAsGuest: () => _goToHome('Guest'),
        );
      case _AppStage.login:
        body = LoginScreen(
          onLoginSuccess: _goToHome,
          onBack: _goToWelcome,
        );
      case _AppStage.home:
        body = HomeScreen(
          userName: _userName,
          onLogout: _goToWelcome,
        );
    }

    return MaterialApp(
      title: 'LaughLub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      home: body,
    );
  }
}
