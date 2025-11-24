import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_bloc.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_state.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/presentation/widgets/custom_card_widget.dart';
import 'package:simple/services/app_colour.dart';

class StreakScreen extends StatefulWidget {
  final VoidCallback onNavigateToChant;
  const StreakScreen({super.key, required this.onNavigateToChant});

  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const CustomTextWidget(
          "Streak Insights",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ------------------------------------------------
            /// 🔵 CURRENT STREAK CARD
            /// ------------------------------------------------
            CommonCardComponent(
              padding: EdgeInsets.symmetric(vertical: 22.h, horizontal: 20.w),
              child: Column(
                children: [
                  Icon(
                    Icons.workspace_premium,
                    size: 40.sp,
                    color: AppColour.hkmUdaipur,
                  ),
                  SizedBox(height: 12.h),
                  const CustomTextWidget(
                    "Longest Chanting Streak",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  BlocBuilder<LeaderboardBloc, LeaderboardState>(
  builder: (context, state) {
    final streak = state.currentStreak;
    final longestStreak = state.longestStreak;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextWidget(
          "$longestStreak Days",
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6.h),
        CustomTextWidget(
          "Current streak: $streak Days",
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      ],
    );
  },
),


                  SizedBox(height: 20.h),

                  /// ADD TODAY'S CHANTS BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: widget.onNavigateToChant,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: const CustomTextWidget(
                        "Add Today's Chants",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 28.h),

            /// ------------------------------------------------
            /// 🔵 MILESTONES TITLE
            /// ------------------------------------------------
            const CustomTextWidget(
              "Your Milestones",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12.h),

            /// ------------------------------------------------
            /// 🔥 MILESTONE CARDS
            /// ------------------------------------------------
            _milestoneCard(
              icon: Icons.star_border,
              title: "First 7-Day Streak",
              description:
                  "Successfully maintained chanting for a full week, establishing a foundational habit.",
              status: "Upcoming",
              achieved: false,
            ),

            _milestoneCard(
              icon: Icons.local_fire_department_outlined,
              title: "21-Day Chanting Habit",
              description:
                  "Solidified the sacred practice of daily chanting, integrating it into your routine.",
              status: "Upcoming",
              achieved: false,
            ),

            _milestoneCard(
              icon: Icons.emoji_events_outlined,
              title: "1000 Rounds Completed",
              description:
                  "A significant milestone in accumulating spiritual merit through dedicated chanting.",
              status: "Upcoming",
              achieved: false,
            ),

            SizedBox(height: 30.h),

            /// ------------------------------------------------
            /// 🔵 INSPIRATION QUOTE
            /// ------------------------------------------------
            const CustomTextWidget(
              "Inspiration for Your Journey",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),

            SizedBox(height: 12.h),

            CommonCardComponent(
              padding: EdgeInsets.symmetric(vertical: 22.h, horizontal: 20.w),
              child: Column(
                children: [
                  Icon(Icons.format_quote,
                      size: 32.sp, color: AppColour.hkmUdaipur),
                  SizedBox(height: 12.h),
                  const CustomTextWidget(
                    "\"If we just chant sincerely, Krishna arranges everything!\"",
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  const CustomTextWidget(
                    "— His Divine Grace A.C. Bhaktivedanta Swami Prabhupada",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ------------------------------------------------
  /// 🔧 REUSABLE MILESTONE CARD
  /// ------------------------------------------------
  Widget _milestoneCard({
    required IconData icon,
    required String title,
    required String description,
    required String status,
    required bool achieved,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: CommonCardComponent(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 26.sp, color: Colors.black87),
                SizedBox(width: 12.w),
                Expanded(
                  child: CustomTextWidget(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 6.h),
            CustomTextWidget(
              description,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.3,
              ),
            ),
            SizedBox(height: 12.h),

            /// Status pill
            Container(
              padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: achieved ? Colors.green.shade50 : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: CustomTextWidget(
                status,
                style: TextStyle(
                  fontSize: 12,
                  color: achieved ? Colors.green : Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
