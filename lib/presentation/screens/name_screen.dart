import 'package:flutter/material.dart';
import 'package:simple/presentation/widgets/custom_button.dart';
import 'package:simple/presentation/widgets/custom_card_widget.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';

import '../widgets/custom_title_option.dart';

class NameScreen extends StatefulWidget {
  const NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  final TextEditingController nameController = TextEditingController();
  String? selectedTitle;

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
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CustomTextWidget(
                  "Welcome!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const CustomTextWidget(
                  "Enter your name and select Prabhu or Mata",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                CommonCardComponent(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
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
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: AppColour.hkmUdaipur,
                              width: 2,
                            ),
                          ),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 20),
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
                            options: const ["Prabhu ji", "Mata ji"],
                            selectedOption: selectedTitle,
                            onSelected: (title) {
                              setState(() {
                                selectedTitle = title;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      CustomButton(
                        label: "Continue",
                        isLoading: false,
                        isEnabled: nameController.text.trim().isNotEmpty &&
                            selectedTitle != null,
                        onPressed: () {
                          final fullName =
                              "${nameController.text.trim()} ${selectedTitle!}";
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Your name: $fullName")),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
