import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

// ===== Core =====
import 'core/helper_service/ILeaderboardRepository.dart';
import 'core/helper_service/ThemeService.dart';
import 'core/theme/AppColors.dart';
import 'core/theme/AppThemes.dart';

// ===== Splash =====
import 'core/widgets/ReusableBottomNavigation.dart';
import 'features/View/Leaderboard/LeaderboardScreen.dart';
import 'features/View/Profile/profileScreen.dart';
import 'features/View/Verification/verification_2.dart';
import 'features/View/splash/splash_transaction_light_mood.dart';

// ===== Home & Quiz =====
import 'features/View/Home/Home_Screen.dart';
import 'features/View/Questions/QuizPage.dart';
import 'features/View/Questions/ResultPage.dart';
import 'features/View/Questions/WinPage.dart';

// ===== ViewModels =====
import 'features/ViewModel/HomeViewModel.dart';
import 'features/ViewModel/INavigationViewModel.dart';
import 'features/ViewModel/LeaderboardViewModel.dart';
import 'features/ViewModel/QuizViewModel.dart';


// ===== Repositories =====
import 'features/ViewModel/profile_viewmodel.dart';
import 'features/reposittories/HomeRepository.dart';
import 'features/reposittories/HomeRepositoryImpl.dart';
import 'features/reposittories/QuestionRepository.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  runApp(ChangeNotifierProvider(
    create: (_) => ThemeService(),
    child: const MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = context.watch<ThemeService>();

    return MultiProvider(
      providers: [
        // ===== Home =====
        Provider<HomeRepository>(
          create: (_) => HomeRepositoryImpl(),
        ),
        ChangeNotifierProvider<ProfileViewModel>(
          create: (_) => ProfileViewModel(),
        ),
        ChangeNotifierProxyProvider<HomeRepository, HomeViewModel>(
          create: (ctx) => HomeViewModel(ctx.read<HomeRepository>()),
          update: (ctx, repo, vm) => vm!..updateRepository(repo),
        ),


        // ===== Quiz =====
        Provider<QuestionRepository>(
          create: (_) => QuestionRepository(),
        ),
        // نوفر الـ Repository عبر التجريد (يمكن استبدال Mock بـ ApiLeaderboardRepository لاحقًا)
        Provider<ILeaderboardRepository>(
          create: (_) => MockLeaderboardRepository(),
        ),
        // نوفر الـ ViewModel الذي يعتمد على الـ Repository (DI)
        ChangeNotifierProxyProvider<ILeaderboardRepository, LeaderboardViewModel>(
          create: (context) => LeaderboardViewModel(context.read<ILeaderboardRepository>()),
          update: (context, repo, previous) => previous ?? LeaderboardViewModel(repo),
        ),

        ChangeNotifierProvider<QuizViewModel>(
          create: (ctx) => QuizViewModel(ctx.read<QuestionRepository>()),
        ),


        // ===== Bottom Navigation =====
        Provider<BottomNavViewModel>(
          create: (_) => BottomNavViewModel(initialIndex: 2),
          dispose: (_, vm) => vm.dispose(),
        ),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Game App',
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: themeService.themeMode,

        home: const SplashTransactionLightMood(),

        routes: {
          '/home': (_) => const HomeScreen(),
          '/quiz': (_) => const QuizPage(),
          '/main': (_) => const MainShell(), // ⭐ Bottom Nav
        },
      ),
    );
  }
}
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late final BottomNavViewModel _navViewModel;

  final List<Widget> _pages = [
    Profilescreen(),
     LeaderboardScreen(),
     HomeScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _navViewModel = Provider.of<BottomNavViewModel>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder<int>(
        valueListenable: _navViewModel.selectedIndex,
        builder: (context, index, _) {
          return IndexedStack(
            index: index,
            children: _pages,
          );
        },
      ),
      bottomNavigationBar: ReusableBottomNavigation(
        viewModel: _navViewModel,
        selectedItemColor: AppColors.black,
      ),
    );
  }
}
