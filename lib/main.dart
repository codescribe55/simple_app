import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:simple/firebase_options.dart';
import 'package:simple/presentation/login_screen.dart';
import 'package:simple/presentation/splash_screen.dart';
import 'bloc/message_bloc/message_bloc.dart';
import 'data/message_repository.dart';
import 'data/auth_repository.dart';
import 'presentation/message_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseAuth.instance.setSettings(forceRecaptchaFlow: true);


  final messageRepo = MessageRepository();
  final authRepo = AuthRepository();

  runApp(MyApp(
    messageRepository: messageRepo,
    authRepository: authRepo,
  ));
}

class MyApp extends StatelessWidget {
  final MessageRepository messageRepository;
  final AuthRepository authRepository;

  const MyApp({
    super.key,
    required this.messageRepository,
    required this.authRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MessageBloc(messageRepository)),
        BlocProvider(create: (_) => AuthBloc(authRepository)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Message App + OTP Login',
        home: FutureBuilder<bool>(
          future: authRepository.isLoggedIn(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            // If logged in, go to Message screen; otherwise Login screen
            if (snapshot.data == true) {
              return MessageScreen();
            } else {
              return const SplashScreenUI();
            }
          },
        ),
      ),
    );
  }
}
