import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_event.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_state.dart';
import '../../services/strings.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_card_widget.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  bool isPhoneNotEmpty = false;

  @override
  void initState() {
    super.initState();
    phoneController.addListener(() {
      setState(() {
        isPhoneNotEmpty = phoneController.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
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
            if (state is OtpSent) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => OtpScreen()),
              );
            } else if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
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
                        Strings.loginWithPhone,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 40),
                      CommonCardComponent(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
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
                              keyboardType: TextInputType.phone,
                              controller: phoneController,
                              decoration: InputDecoration(
                                hintText: "+91 XXXXXXXXXX",
                                prefixIcon: const Icon(Icons.phone),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: AppColour.hkmUdaipur,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                            CustomButton(
                              label: Strings.getOtp,
                              isLoading: state is AuthLoading,
                              isEnabled: isPhoneNotEmpty,
                              onPressed: () {
                                context.read<AuthBloc>().add(
                                      SendOtpEvent(phoneController.text.trim()),
                                    );
                              },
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
