import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/models/activity_model.dart';
import 'package:oneupiq/widgets/detail_row.dart';
import 'package:oneupiq/widgets/status_container.dart';
import 'package:oneupiq/widgets/image_selection.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/home/screens/activity_research.dart';

class ActivityDetailScreenthree extends StatelessWidget {
  final ActivityData activity;

  const ActivityDetailScreenthree({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12.h),

            // ── App Bar ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    'Activity Details',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AppImage(
                    "assets/images/message-question.png",
                    width: 24.w,
                    height: 24.h,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ActivityResearchScreen(activity: activity),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Objective Card ──
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDDE8F5),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Objective:',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF2F6EAA),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            'Improve visual focus, recognition, and bonding.',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xFF2F6EAA),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // ── Details Card ──
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          // ── Child Name ──
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14.r,
                                backgroundImage: AssetImage(
                                  activity.childImage,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                activity.childName,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 14.h),
                          Divider(color: Colors.grey.shade100, height: 1),
                          SizedBox(height: 14.h),

                          // ── Title ──
                          DetailRow(label: 'Title:', value: activity.title),
                          SizedBox(height: 12.h),

                          // ── Duration ──
                          DetailRow(
                            label: 'Duration:',
                            value: activity.duration,
                          ),
                          SizedBox(height: 12.h),

                          // ── Difficulty ──
                          DetailRow(
                            label: 'Difficulty:',
                            value: activity.difficulty,
                          ),
                          SizedBox(height: 12.h),
                          // ── Cognitive Area ──
                          Row(
                            children: [
                              Text(
                                'Status:',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: const Color(0xFF747474),
                                ),
                              ),
                              Spacer(),
                              CategoryChip(
                                label: "Completed",
                                backgroundColor: Color.fromRGBO(
                                  5,
                                  185,
                                  23,
                                  0.15,
                                ),
                                textColor: Color(0xFF05B917),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                radius: 12.r,
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Cognitive Area:',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: const Color(0xFF747474),
                                ),
                              ),
                              CategoryChip(
                                fontSize: 16.sp,
                                label: "Reasoning",
                                textColor: Color(0xFF2F6EAA),
                                backgroundColor: Color(0xFFF3F3F3),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // ── Instructions Card ──
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Instructions:',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            'Sit in front of your baby holding the blanket over your face.\nHide for a few seconds, then say "Peekaboo!" and reveal your face.\nRepeat a few times, changing tone or expressions each time.\nLet your baby try pulling the blanket for fun.',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xFF1A1A2E),
                              height: 1.7,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Detail Row ──
