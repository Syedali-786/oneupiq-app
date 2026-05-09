import "package:oneupiq/models/activity_model.dart";
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/screens/curious_learner_screen.dart';
import "package:oneupiq/widgets/app_progressbar.dart";
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/models/milestone_no_name_data.dart";

class MilestoneItem extends StatelessWidget {
  final MilestoneData milestone;
  const MilestoneItem({required this.milestone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          // ── Category + Progress ──
          Row(
            children: [
              // Category chip
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF3FF),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  milestone.category,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF2F6EAA),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const Spacer(),

              AppProgressBar(
                value: milestone.progress,
                width: 75.w,
                height: 5.h,
                backgroundColor: Colors.grey.shade200,
                color: const Color(0xFF2F6EAA),
                borderRadius: 10.r,
              ),

              SizedBox(width: 8.w),

              // Count
              Text(
                '${milestone.completed}/${milestone.total}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF747474),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // ── Badge ──
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CuriousLearnerScreen(
                    badgeTitle: milestone.badgeTitle,
                    activities: [
                      ActivityData(
                        childName: 'Adrian',
                        childImage: 'assets/images/adrian.png',
                        category: 'Reasoning',
                        title: 'Social & Emotional',
                        difficulty: 'Medium',
                        duration: '10 Minutes',
                        status: ActivityStatus.completed,
                        timer: '10:00',
                      ),
                    ],
                  ),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36.w,
                        height: 36.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.emoji_events,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        milestone.badgeTitle,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.check,
                    color: const Color(0xFF4CAF50),
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
