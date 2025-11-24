// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:simple/presentation/screens/name_screen.dart';
// import 'package:simple/presentation/widgets/custom_text_widget.dart';
// import 'package:simple/services/app_colour.dart';
// import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
// import 'package:simple/bloc/auth_bloc/bloc/auth_event.dart';
// import 'package:simple/bloc/auth_bloc/bloc/auth_state.dart';
// import 'package:simple/services/strings.dart';
// import '../widgets/custom_button.dart';
// import '../widgets/custom_card_widget.dart';

// class OtpScreen extends StatefulWidget {
//   const OtpScreen({super.key});

//   @override
//   State<OtpScreen> createState() => _OtpScreenState();
// }

// class _OtpScreenState extends State<OtpScreen> {
//   final TextEditingController otpController = TextEditingController();
//   bool isOtpValid = false;

//   @override
//   void initState() {
//     super.initState();
//     otpController.addListener(() {
//       setState(() {
//         isOtpValid = otpController.text.trim().length == 6;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     otpController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [AppColour.hkmUdaipur, AppColour.hkmUdaipur],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: BlocConsumer<AuthBloc, AuthState>(
//           listener: (context, state) {
//             if (state is Authenticated) {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const NameScreen()),
//                 (_) => false,
//               );
//             } else if (state is AuthError) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.message)),
//               );
//             }
//           },
//           builder: (context, state) {
//             return Center(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // Lock icon
//                     CircleAvatar(
//                       radius: 50,
//                       backgroundColor: Colors.white.withOpacity(0.2),
//                       child: const Icon(
//                         Icons.lock_outline,
//                         size: 50,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 30),

//                     const CustomTextWidget(
//                       Strings.verifyOtp,
//                       style: TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     const CustomTextWidget(
//                       Strings.enterOtpSent,
//                       style: TextStyle(
//                         fontSize: 16,
//                         color: Colors.white70,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(height: 40),

//                     CommonCardComponent(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 20, vertical: 30),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           const CustomTextWidget(
//                             Strings.enterOtp,
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: AppColour.textColor,
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           TextField(
//                             controller: otpController,
//                             keyboardType: TextInputType.number,
//                             textAlign: TextAlign.center,
//                             maxLength: 6,
//                             decoration: InputDecoration(
//                               counterText: "",
//                               hintText: Strings.enterOtpHint,
//                               prefixIcon: const Icon(Icons.lock),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(
//                                   color: AppColour.hkmUdaipur,
//                                   width: 2,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 25),
//                           CustomButton(
//                             label: Strings.verify,
//                             isLoading: state is AuthLoading,
//                             isEnabled: isOtpValid,
//                             onPressed: () {
//                               context.read<AuthBloc>().add(
//                                     VerifyOtpEvent(otpController.text.trim()),
//                                   );
//                             },
//                           ),
//                           const SizedBox(height: 10),


//                           TextButton(
//                             onPressed: () {
//                             },
//                             child: const CustomTextWidget(
//                               Strings.resendOtp,
//                               style: TextStyle(
//                                 color: AppColour.hkmUdaipur,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
