import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_bloc.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_event.dart';
import 'package:simple/bloc/leaderboard_bloc/leaderboard_state.dart';
import 'package:simple/services/app_colour.dart';
import '../../../services/strings.dart';
import '../../widgets/custom_infocard.dart';
import '../../widgets/custom_leaderboard_tile.dart';
import '../../widgets/custom_text_widget.dart';

class GoalScreen extends StatefulWidget {
  final VoidCallback onNavigateToChant;

  const GoalScreen({
    super.key,
    required this.onNavigateToChant,
  });

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}


class _GoalScreenState extends State<GoalScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LeaderboardBloc>().add(FetchLeaderboardAndSummaryEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const CustomTextWidget(
          Strings.iskonUdaipur,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColour.hkmUdaipur,
        elevation: 0,
      ),
      body: BlocBuilder<LeaderboardBloc, LeaderboardState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildGoalCard(state),
                SizedBox(height: 16.h),
                _buildInfoCards(state),
                SizedBox(height: 24.h),

                const CustomTextWidget(
                  Strings.leaderboard,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 12.h),

                if (state.error != null)
                  Center(
                    child: Text(
                      state.error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                Column(
                  children: state.leaderboard.map((user) {
                    return LeaderboardTile(
                      name: user['full_name'] ?? "Unknown",
                      total: (int.tryParse(user['total_beads'].toString()) ?? 0)
                          .toString(),
                      malasDone:
                          int.tryParse(user['total_rounds'].toString()) ?? 0,
                      streakDays:
                          int.tryParse(user['current_streak'].toString()) ?? 0,
                      isMale: true,
                    );
                  }).toList(),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  // -----------------------------
  // Goal Progress Card
  // -----------------------------
  Widget _buildGoalCard( LeaderboardState state) {
    final totalMalas = state.totalMalas;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextWidget(
            Strings.sankalpaGoal,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8.h),
          CustomTextWidget(
            "$totalMalas / 500 Rounds",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: const LinearProgressIndicator(
              value: 0.6695,
              backgroundColor: Color(0xFFE0E0E0),
              color: AppColour.hkmUdaipur,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  // -----------------------------
  // Info Cards (today + streak)
  // -----------------------------
  Widget _buildInfoCards(LeaderboardState state) {
    return Row(
      children: [
        Expanded(
          child: InfoCard(
            title: Strings.todaysTotal,
            value: (state.todaysTotal).toString(),
            icon: Icons.local_drink,
            color: Colors.orange.shade50,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: InfoCard(
            title: Strings.avgStreak,
            value: "${state.currentStreak} days",
            icon: Icons.local_fire_department,
            color: Colors.red.shade50,
          ),
        ),
      ],
    );
  }
}
