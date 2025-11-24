import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text_widget.dart';

class LeaderboardTile extends StatelessWidget {
  final String name;
  final String total; 
  final int malasDone; 
  final int streakDays;
  final bool isMale;

  const LeaderboardTile({
    super.key,
    required this.name,
    required this.total,
    required this.malasDone,
    required this.streakDays,
    required this.isMale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: AssetImage(
              isMale
                  ? 'assets/images/prabhu ji.png'
                  : 'assets/images/mata ji.png',
            ),
          ),
          SizedBox(width: 12.w),

          // 🧾 Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15.sp,
                  ),
                ),
                SizedBox(height: 4.h),

                CustomTextWidget(
                  "Total: $total chants",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 8.h),


                Row(
                  children: [
                    _statPill(
                      value: malasDone.toString(),
                      label: "Rounds done",
                      color: Colors.green.shade100,
                      textColor: Colors.green.shade700,
                      icon: Icons.check_circle,
                    ),
                    SizedBox(width: 10.w),
                    _statPill(
                      value: streakDays.toString(),
                      label: "day streak",
                      color: Colors.orange.shade100,
                      textColor: Colors.deepOrange,
                      icon: Icons.local_fire_department,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _statPill({
    required String value,
    required String label,
    required Color color,
    required Color textColor,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor, size: 14),
          SizedBox(width: 4.w),
          CustomTextWidget(
            "$value ",
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w700,
              fontSize: 13.sp,
            ),
          ),
          CustomTextWidget(
            label,
            style: TextStyle(
              color: textColor.withOpacity(0.8),
              fontWeight: FontWeight.w500,
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }
}
