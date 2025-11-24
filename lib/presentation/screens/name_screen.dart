import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:simple/presentation/widgets/custom_button.dart';
import 'package:simple/presentation/widgets/custom_card_widget.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';
import '../../bloc/name_bloc/bloc/name_bloc.dart';
import '../../data/name_repository.dart';
import '../../services/strings.dart';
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
    return BlocProvider(
      create: (_) => NameBloc(repository: NameRepository()),
      child: BlocConsumer<NameBloc, NameState>(
        listener: (context, state) {
          if (state is NameSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("🎉 Name saved successfully!")),
            );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const DashboardScreen()),
              (route) => false,
            );
            // Navigate to next screen if needed
          } else if (state is NameFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ ${state.error}")),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is NameLoading;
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
                        Strings.welcomeHKM,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const CustomTextWidget(
                        Strings.enterNameAndSelectTitle,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      CommonCardComponent(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const CustomTextWidget(
                              Strings.yourName,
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
                                hintText: Strings.enterYourName,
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
                              Strings.selectTitle,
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
                                  options: const [Strings.prabhuJi, Strings.mataJi],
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
                              label: Strings.continueLabel,
                              isLoading: isLoading,
                              isEnabled: nameController.text.trim().isNotEmpty &&
                                  selectedTitle != null &&
                                  !isLoading,
                              onPressed: () {
                                final fullName =
                                    "${nameController.text.trim()} ${selectedTitle!}";
                                context
                                    .read<NameBloc>()
                                    .add(SubmitNameEvent(fullName));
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
        },
      ),
    );
  }
}
