import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/dashed_circle.dart";
import "package:oneupiq/widgets/status_container.dart";
import "package:oneupiq/widgets/app_progressbar.dart";
import 'package:oneupiq/models/milestone_child_data.dart';

class MilestoneCard extends StatelessWidget {
  final MilestoneChildData child;
  final VoidCallback? onTap; // 👈 NEW

  const MilestoneCard({super.key, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // needed for ripple
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundImage: AssetImage(child.imagePath),
                      ),
                      SizedBox(width: 10.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            child.name,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            child.age,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: const Color(0xFF747474),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    '${child.completedMilestones}/${child.totalMilestones}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF747474),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 14.h),

              Row(
                children: [
                  CategoryChip(
                    label: child.category,
                    backgroundColor: Color(0xFF2F6EAA).withOpacity(0.13),
                    textColor: Color(0xFF2F6EAA),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),

                  Spacer(),

                  AppProgressBar(
                    width: 75.w,
                    height: 6.h,
                    value: child.categoryProgress / child.categoryTotal,
                    backgroundColor: Color(0xFF5994F4).withOpacity(0.15),
                    color: const Color(0xFF5994F4),
                  ),

                  SizedBox(width: 8.w),

                  Text(
                    '${child.categoryProgress}/${child.categoryTotal}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF747474),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 14.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF4CD964).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/milestone_image.png',
                          width: 50.w,
                          height: 50.h,
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          child.badgeTitle,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF4CD964),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      width: 32.w,
                      height: 32.h,
                      child: CustomPaint(painter: DashedCirclePainter()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
