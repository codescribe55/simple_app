import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_bloc.dart';
import 'package:simple/data/leaderboard_repository.dart';
import 'package:simple/firebase_options.dart';
import 'package:simple/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:simple/presentation/screens/splash_screen.dart';
import 'data/auth_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseAuth.instance.setSettings(forceRecaptchaFlow: true);

  final authRepo = AuthRepository();

  runApp(MyApp(
    authRepository: authRepo,
  ));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  const MyApp({
    super.key,
    required this.authRepository,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932), // base size, adjust if needed
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AuthBloc(authRepository)),
            BlocProvider(create: (_) => LeaderboardBloc(LeaderboardRepository(), repository: LeaderboardRepository())),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: FutureBuilder<bool>(
              future: authRepository.isLoggedIn(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }
                // If logged in, go to Message screen; otherwise Splash/Login
                if (snapshot.data == true) {
                  return const DashboardScreen();
                } else {
                  return const SplashScreenUI();
                  // return const DashboardScreen();
                }
              },
            ),
          ),
        );
      },
    );
  }
}
