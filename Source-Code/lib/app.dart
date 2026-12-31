import 'package:material_ui/material_ui.dart';

import 'screens/categories_screen.dart';
import 'screens/comedy_clips_screen.dart';
import 'screens/comics_screen.dart';
import 'screens/community_screen.dart';
import 'screens/content_filter_screen.dart';
import 'screens/daily_challenges_screen.dart';
import 'screens/daily_joke_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/favourites_screen.dart';
import 'screens/feedback_screen.dart';
import 'screens/for_you_screen.dart';
import 'screens/funny_stories_screen.dart';
import 'screens/home_screen.dart';
import 'screens/interests_screen.dart';
import 'screens/laughter_yoga_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/register_screen.dart';
import 'screens/reminder_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/search_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/share_cards_screen.dart';
import 'screens/streak_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/auth_service.dart';
import 'services/interests_service.dart';
import 'services/recommendation_service.dart';
import 'services/search_service.dart';
import 'theme/app_theme.dart';

enum _AppStage {
  welcome,
  login,
  register,
  interests,
  home,
  dailyJoke,
  funnyStories,
  comics,
  comedyClips,
  forYou,
  reminder,
  streak,
  yoga,
  shareCards,
  favourites,
  search,
  categories,
  profile,
  challenges,
  rewards,
  feedback,
  contentFilter,
  community,
  settings,
  dashboard,
}

class LaughLubApp extends StatefulWidget {
  const LaughLubApp({super.key});

  @override
  State<LaughLubApp> createState() => _LaughLubAppState();
}

class _LaughLubAppState extends State<LaughLubApp> {
  _AppStage _stage = _AppStage.welcome;
  String _userName = 'Friend';
  List<String> _interests = [];

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final user = await AuthService.getCurrentUser();
    if (!mounted || user == null) return;
    final saved = await InterestsService.load(user.name);
    if (!mounted) return;
    setState(() {
      _userName = user.name;
      _interests = saved;
      _stage = saved.isEmpty ? _AppStage.interests : _AppStage.home;
    });
  }

  void _goToLogin() => setState(() => _stage = _AppStage.login);

  void _goToRegister() => setState(() => _stage = _AppStage.register);

  Future<void> _handleAuthSuccess(String name, {bool forceInterests = false}) async {
    final saved = await InterestsService.load(name);
    if (!mounted) return;
    setState(() {
      _userName = name;
      _interests = saved;
      _stage = (forceInterests || saved.isEmpty) ? _AppStage.interests : _AppStage.home;
    });
  }

  void _openInterestsEditor() => setState(() => _stage = _AppStage.interests);

  void _onInterestsSaved(List<String> chosen) {
    setState(() {
      _interests = chosen;
      _stage = _AppStage.home;
    });
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    setState(() {
      _userName = 'Friend';
      _interests = [];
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
          onExploreAsGuest: () => _handleAuthSuccess('Guest'),
        );
      case _AppStage.login:
        body = LoginScreen(
          onLoginSuccess: _handleAuthSuccess,
          onGoToRegister: _goToRegister,
          onBack: _goToWelcome,
        );
      case _AppStage.register:
        body = RegisterScreen(
          onRegisterSuccess: (name) => _handleAuthSuccess(name, forceInterests: true),
          onGoToLogin: _goToLogin,
        );
      case _AppStage.interests:
        body = InterestsScreen(
          userName: _userName,
          initialSelection: _interests,
          onContinue: _onInterestsSaved,
          onBack: _interests.isNotEmpty ? () => setState(() => _stage = _AppStage.home) : null,
        );
      case _AppStage.home:
        body = HomeScreen(
          userName: _userName,
          selectedInterests: _interests,
          onEditInterests: _openInterestsEditor,
          onOpenDailyJoke: () => setState(() => _stage = _AppStage.dailyJoke),
          onOpenFunnyStories: () => setState(() => _stage = _AppStage.funnyStories),
          onOpenComics: () => setState(() => _stage = _AppStage.comics),
          onOpenComedyClips: () => setState(() => _stage = _AppStage.comedyClips),
          onOpenForYou: () => setState(() => _stage = _AppStage.forYou),
          onOpenReminder: () => setState(() => _stage = _AppStage.reminder),
          onOpenStreak: () => setState(() => _stage = _AppStage.streak),
          onOpenYoga: () => setState(() => _stage = _AppStage.yoga),
          onOpenShareCards: () => setState(() => _stage = _AppStage.shareCards),
          onOpenFavourites: () => setState(() => _stage = _AppStage.favourites),
          onOpenSearch: () => setState(() => _stage = _AppStage.search),
          onOpenCategories: () => setState(() => _stage = _AppStage.categories),
          onOpenProfile: () => setState(() => _stage = _AppStage.profile),
          onOpenChallenges: () => setState(() => _stage = _AppStage.challenges),
          onOpenRewards: () => setState(() => _stage = _AppStage.rewards),
          onOpenFeedback: () => setState(() => _stage = _AppStage.feedback),
          onOpenContentFilter: () => setState(() => _stage = _AppStage.contentFilter),
          onOpenCommunity: () => setState(() => _stage = _AppStage.community),
          onOpenSettings: () => setState(() => _stage = _AppStage.settings),
          onOpenDashboard: () => setState(() => _stage = _AppStage.dashboard),
          onLogout: _logout,
        );
      case _AppStage.reminder:
        body = ReminderScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.streak:
        body = StreakScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.yoga:
        body = LaughterYogaScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.shareCards:
        body = ShareCardsScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.favourites:
        body = FavouritesScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.search:
        body = SearchScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
          onOpenItem: (type) {
            setState(() {
              switch (type) {
                case SearchItemType.joke:
                  _stage = _AppStage.dailyJoke;
                case SearchItemType.story:
                  _stage = _AppStage.funnyStories;
                case SearchItemType.comic:
                  _stage = _AppStage.comics;
                case SearchItemType.video:
                  _stage = _AppStage.comedyClips;
              }
            });
          },
        );
      case _AppStage.dailyJoke:
        body = DailyJokeScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.funnyStories:
        body = FunnyStoriesScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.comics:
        body = ComicsScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.comedyClips:
        body = ComedyClipsScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.forYou:
        body = ForYouScreen(
          selectedInterests: _interests,
          onEditInterests: _openInterestsEditor,
          onBack: () => setState(() => _stage = _AppStage.home),
          onOpenItem: (type) {
            setState(() {
              switch (type) {
                case RecommendationType.joke:
                  _stage = _AppStage.dailyJoke;
                case RecommendationType.story:
                  _stage = _AppStage.funnyStories;
                case RecommendationType.comic:
                  _stage = _AppStage.comics;
                case RecommendationType.clip:
                  _stage = _AppStage.comedyClips;
              }
            });
          },
        );
      case _AppStage.categories:
        body = CategoriesScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
          onSelect: (target) {
            setState(() {
              switch (target) {
                case AppCategoryTarget.dailyJoke:
                  _stage = _AppStage.dailyJoke;
                case AppCategoryTarget.comedyClips:
                  _stage = _AppStage.comedyClips;
                case AppCategoryTarget.shareCards:
                  _stage = _AppStage.shareCards;
                case AppCategoryTarget.funnyStories:
                  _stage = _AppStage.funnyStories;
                case AppCategoryTarget.comics:
                  _stage = _AppStage.comics;
                case AppCategoryTarget.favourites:
                  _stage = _AppStage.favourites;
                case AppCategoryTarget.yoga:
                  _stage = _AppStage.yoga;
                case AppCategoryTarget.reminder:
                  _stage = _AppStage.reminder;
                case AppCategoryTarget.streak:
                  _stage = _AppStage.streak;
              }
            });
          },
        );
      case _AppStage.profile:
        body = ProfileScreen(
          userName: _userName,
          selectedInterests: _interests,
          onEditInterests: _openInterestsEditor,
          onOpenFavourites: () => setState(() => _stage = _AppStage.favourites),
          onOpenStreak: () => setState(() => _stage = _AppStage.streak),
          onLogout: _logout,
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.challenges:
        body = DailyChallengesScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
          onOpenTarget: (target) {
            setState(() {
              switch (target) {
                case ChallengeTarget.dailyJoke:
                  _stage = _AppStage.dailyJoke;
                case ChallengeTarget.funnyStories:
                  _stage = _AppStage.funnyStories;
                case ChallengeTarget.yoga:
                  _stage = _AppStage.yoga;
                case ChallengeTarget.shareCards:
                  _stage = _AppStage.shareCards;
              }
            });
          },
        );
      case _AppStage.rewards:
        body = RewardsScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.feedback:
        body = FeedbackScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.contentFilter:
        body = ContentFilterScreen(
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.community:
        body = CommunityScreen(
          userName: _userName,
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.settings:
        body = SettingsScreen(
          onOpenReminder: () => setState(() => _stage = _AppStage.reminder),
          onOpenInterests: _openInterestsEditor,
          onOpenContentFilter: () => setState(() => _stage = _AppStage.contentFilter),
          onLogout: _logout,
          onBack: () => setState(() => _stage = _AppStage.home),
        );
      case _AppStage.dashboard:
        body = DashboardScreen(
          userName: _userName,
          onOpenDailyJoke: () => setState(() => _stage = _AppStage.dailyJoke),
          onOpenStories: () => setState(() => _stage = _AppStage.funnyStories),
          onOpenComics: () => setState(() => _stage = _AppStage.comics),
          onOpenClips: () => setState(() => _stage = _AppStage.comedyClips),
          onOpenStreak: () => setState(() => _stage = _AppStage.streak),
          onOpenYoga: () => setState(() => _stage = _AppStage.yoga),
          onBack: () => setState(() => _stage = _AppStage.home),
        );
    }

    final showBottomNav = _stage != _AppStage.welcome &&
        _stage != _AppStage.login &&
        _stage != _AppStage.register &&
        _stage != _AppStage.interests;

    final navIndex = switch (_stage) {
      _AppStage.home => 0,
      _AppStage.dashboard => 1,
      _AppStage.search => 2,
      _AppStage.community => 3,
      _AppStage.profile => 4,
      _ => 0,
    };

    return MaterialApp(
      title: 'LaughLub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      home: showBottomNav
          ? Scaffold(
              body: body,
              bottomNavigationBar: NavigationBar(
                selectedIndex: navIndex,
                backgroundColor: Colors.white,
                indicatorColor: AppTheme.coralPink.withValues(alpha: 0.18),
                onDestinationSelected: (index) {
                  setState(() {
                    switch (index) {
                      case 0:
                        _stage = _AppStage.home;
                      case 1:
                        _stage = _AppStage.dashboard;
                      case 2:
                        _stage = _AppStage.search;
                      case 3:
                        _stage = _AppStage.community;
                      case 4:
                        _stage = _AppStage.profile;
                    }
                  });
                },
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded, color: AppTheme.coralPink),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.dashboard_outlined),
                    selectedIcon: Icon(Icons.dashboard_rounded, color: AppTheme.coralPink),
                    label: 'Dashboard',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.search_rounded),
                    selectedIcon: Icon(Icons.search_rounded, color: AppTheme.coralPink),
                    label: 'Search',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.groups_outlined),
                    selectedIcon: Icon(Icons.groups_rounded, color: AppTheme.coralPink),
                    label: 'Community',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline_rounded),
                    selectedIcon: Icon(Icons.person_rounded, color: AppTheme.coralPink),
                    label: 'Profile',
                  ),
                ],
              ),
            )
          : body,
    );
  }
}
