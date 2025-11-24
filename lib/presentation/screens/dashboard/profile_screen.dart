import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:simple/bloc/auth_bloc/bloc/auth_event.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_bloc.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_state.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_event.dart';
import 'package:simple/presentation/screens/login_screen.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/presentation/widgets/custom_card_widget.dart';
import 'package:simple/services/app_colour.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
    final FlutterSecureStorage _storage = const FlutterSecureStorage();

  String fullName = "";
  String phone = "";

  @override
  void initState() {
    super.initState();
    _loadUserDetails();
    context.read<LeaderboardBloc>().add(FetchLeaderboardAndSummaryEvent());
  }

   Future<void> _loadUserDetails() async {
    final name = await _storage.read(key: "full_name") ?? "Unknown User";
    final ph = await _storage.read(key: "phone") ?? "";

    setState(() {
      fullName = name;
      phone = ph;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
  body: SafeArea(
    child: BlocBuilder<LeaderboardBloc, LeaderboardState>(
      builder: (context, state) {
        if (state.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              /// --------------------------------------------
              /// PROFILE IMAGE
              /// --------------------------------------------
              CircleAvatar(
                radius: 50.r,
                backgroundImage: const AssetImage("assets/images/prabhu ji.png"),
              ),

              SizedBox(height: 16.h),

              /// USER NAME (from backend later)
              CustomTextWidget(
                fullName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 4.h),


              /// --------------------------------------------
              /// EDIT PROFILE BUTTON
              /// --------------------------------------------
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit, color: AppColour.hkmUdaipur),
                label: const CustomTextWidget(
                  "Edit Profile",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColour.hkmUdaipur,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  side: const BorderSide(color: AppColour.hkmUdaipur),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),

              SizedBox(height: 30.h),

              /// --------------------------------------------
              /// 2x2 GRID STATS
              /// --------------------------------------------
              Row(
                children: [
                  Expanded(child: _buildStatCard(
                    title: "Total Rounds Chanted",
                    value: (state.todaysTotal).toString(),
                  )),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildStatCard(
                    title: "Daily Average",
                    value: "${(state.todaysTotal).toString()} Rounds",
                  )),
                ],
              ),

              SizedBox(height: 12.h),

              Row(
                children: [
                  Expanded(child: _buildStatCard(
                    title: "Current Streak",
                    value: "${state.currentStreak} Days",
                  )),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildStatCard(
                    title: "Longest Streak",
                    value: "${state.longestStreak} Days",
                  )),
                ],
              ),
            ],
          ),
        );
      },
    ),
  ),
  bottomNavigationBar: Padding(
    padding: EdgeInsets.all(16.h),
    child: SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          context.read<AuthBloc>().add(LogoutEvent());
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColour.hkmUdaipur,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: const CustomTextWidget(
          "Logout",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    ),
  ),
);
  }

  /// --------------------------------------------
  /// REUSABLE STAT CARD
  /// --------------------------------------------
  Widget _buildStatCard({required String title, required String value}) {
    return CommonCardComponent(
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextWidget(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
          SizedBox(height: 8.h),
          CustomTextWidget(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
  
}
