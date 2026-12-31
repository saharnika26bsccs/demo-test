import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

enum _AppStage { welcome, login, register, home }

class LaughLubApp extends StatefulWidget {
  const LaughLubApp({super.key});

  @override
  State<LaughLubApp> createState() => _LaughLubAppState();
}

class _LaughLubAppState extends State<LaughLubApp> {
  _AppStage _stage = _AppStage.welcome;
  String _userName = 'Friend';

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final user = await AuthService.getCurrentUser();
    if (!mounted || user == null) return;
    setState(() {
      _userName = user.name;
      _stage = _AppStage.home;
    });
  }

  void _goToLogin() => setState(() => _stage = _AppStage.login);

  void _goToRegister() => setState(() => _stage = _AppStage.register);

  void _goToHome(String name) {
    setState(() {
      _userName = name;
      _stage = _AppStage.home;
    });
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    setState(() {
      _userName = 'Friend';
      _stage = _AppStage.welcome;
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
          onGoToRegister: _goToRegister,
          onBack: _goToWelcome,
        );
      case _AppStage.register:
        body = RegisterScreen(
          onRegisterSuccess: _goToHome,
          onGoToLogin: _goToLogin,
        );
      case _AppStage.home:
        body = HomeScreen(
          userName: _userName,
          onLogout: _logout,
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
