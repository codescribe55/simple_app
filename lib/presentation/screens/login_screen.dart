import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:simple/presentation/screens/signup_screen.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';
import '../../services/strings.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_card_widget.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_event.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController mpinController = TextEditingController();

  bool isInputValid = false;

  @override
  void initState() {
    super.initState();
    phoneController.addListener(_validate);
    mpinController.addListener(_validate);
  }

  void _validate() {
    setState(() {
      isInputValid =
          phoneController.text.trim().isNotEmpty &&
          mpinController.text.trim().length == 4;
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
    mpinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColour.hkmUdaipur, AppColour.hkmUdaipur],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            /// 🔥 NAVIGATION LOGIC HERE
            if (state is AuthAuthenticated) {
              Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (_) => const DashboardScreen()),
  (route) => false, 
);

            }

            /// ❌ SHOW ERROR
            if (state is AuthError) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },

          builder: (context, state) {
            return Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// IMAGE
                      CircleAvatar(
                        radius: 90,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: Image.asset(
                          "assets/images/main_image.png",
                          height: 300,
                          width: 300,
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// WELCOME
                      const CustomTextWidget(
                        Strings.welcomeHKM,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const CustomTextWidget(
                        "Login with Phone & MPIN",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// CARD UI
                      CommonCardComponent(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 30,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            /// PHONE
                            const CustomTextWidget(
                              Strings.phoneNumber,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColour.textColor,
                              ),
                            ),

                            const SizedBox(height: 10),

                            TextField(
                              controller: phoneController,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              decoration: InputDecoration(
                                hintText: "+91 XXXXXXXXXX",
                                prefixIcon: const Icon(Icons.phone),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// MPIN
                            TextField(
                              controller: mpinController,
                              obscureText: true,
                              maxLength: 4,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "Enter 4-digit MPIN",
                                prefixIcon: const Icon(Icons.lock),
                                counterText: "",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 25),

                            /// LOGIN BUTTON
                            CustomButton(
                              label: "Login",
                              isEnabled: isInputValid,
                              isLoading: state is AuthLoading,
                              onPressed: () {
                                /// IMPORTANT: NO NAVIGATION HERE
                                context.read<AuthBloc>().add(
                                  LoginWithMpinEvent(
                                    phone: phoneController.text.trim(),
                                    mpin: mpinController.text.trim(),
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 10),

                            /// SIGNUP OPTION
                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SignupScreen(),
                                  ),
                                );
                              },
                              child: const Center(
                                child: Text(
                                  "Don't have an account? Sign up",
                                  style: TextStyle(
                                    color: AppColour.hkmUdaipur,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
