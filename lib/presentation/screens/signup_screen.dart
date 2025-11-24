import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/presentation/screens/login_screen.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_card_widget.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_event.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_state.dart';
import '../widgets/custom_title_option.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController mpinController = TextEditingController();
  final TextEditingController confirmMpinController = TextEditingController();

  String? selectedTitle;
  bool isFormValid = false;

  @override
  void initState() {
    super.initState();
    nameController.addListener(_validate);
    phoneController.addListener(_validate);
    mpinController.addListener(_validate);
    confirmMpinController.addListener(_validate);
  }

  void _validate() {
    setState(() {
      isFormValid = nameController.text.trim().isNotEmpty &&
          selectedTitle != null &&
          phoneController.text.trim().isNotEmpty &&
          mpinController.text.length == 4 &&
          mpinController.text == confirmMpinController.text;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    mpinController.dispose();
    confirmMpinController.dispose();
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
            if (state is AuthSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Account created. Please login.")),
              );

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            } else if (state is AuthError) {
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
                        "Create Account",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 40),
                      CommonCardComponent(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // NAME
                            const CustomTextWidget(
                              "Your Name",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColour.textColor,
                              ),
                            ),
                            const SizedBox(height: 10),

                            TextField(
                              controller: nameController,
                              decoration: InputDecoration(
                                hintText: "Enter your name",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // TITLE
                            const CustomTextWidget(
                              "Select Title",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColour.textColor,
                              ),
                            ),
                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                CustomTitleOption(
                                  options: const ["Prabhu Ji", "Mata Ji"],
                                  selectedOption: selectedTitle,
                                  onSelected: (title) {
                                    setState(() {
                                      selectedTitle = title;
                                    });
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // PHONE
                            const CustomTextWidget(
                              "Phone Number",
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

                            // MPIN
                            const CustomTextWidget(
                              "Create mPIN",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColour.textColor,
                              ),
                            ),
                            const SizedBox(height: 10),

                            TextField(
                              controller: mpinController,
                              obscureText: true,
                              maxLength: 4,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "Enter 4-digit mPIN",
                                prefixIcon: const Icon(Icons.lock),
                                counterText: "",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // CONFIRM MPIN
                            const CustomTextWidget(
                              "Confirm mPIN",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColour.textColor,
                              ),
                            ),
                            const SizedBox(height: 10),

                            TextField(
                              controller: confirmMpinController,
                              obscureText: true,
                              keyboardType: TextInputType.number,
                              maxLength: 4,
                              decoration: InputDecoration(
                                hintText: "Re-enter mPIN",
                                prefixIcon: const Icon(Icons.lock),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            CustomButton(
                              label: "Register",
                              isEnabled: isFormValid,
                              isLoading: state is AuthLoading,
                              onPressed: () {
                                final fullName =
                                    "${nameController.text.trim()} ${selectedTitle!}";

                                context.read<AuthBloc>().add(
                                      SignUpEvent(
                                        fullName,
                                        phone: phoneController.text.trim(),
                                        mpin: mpinController.text.trim(), // NEW
                                      ),
                                    );
                              },
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const LoginScreen()));
                        },
                        child: const Text(
                          "Already have an account? Login",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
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
