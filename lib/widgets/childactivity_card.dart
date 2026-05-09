import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/tagchip.dart";
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/widgets/image_selection.dart";
import 'package:oneupiq/models/activity_model.dart';
import 'package:oneupiq/models/statusbadge.dart';

class ActivityCard extends StatefulWidget {
  final ActivityData activity;
  final VoidCallback? onTap;
  final String childname;
  final String imagePath;

  const ActivityCard({
    required this.activity,
    required this.childname,
    required this.imagePath,
    this.onTap,
    super.key,
  });

  @override
  State<ActivityCard> createState() => _ActivityCardState();
}

class _ActivityCardState extends State<ActivityCard> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final a = widget.activity;
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppImage(widget.imagePath, height: 32.h, width: 32.w),
                SizedBox(width: 8.w),
                Text(
                  widget.childname,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF1C1F1E),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Expanded(child: SizedBox()),
                Text(
                  a.category,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: const Color(0xFF2F6EAA),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            // ── Title + Status Badge ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  a.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (a.status != ActivityStatus.todo)
                  StatusBadge(status: a.status),
              ],
            ),

            SizedBox(height: 4.h),

            // ── Cognitive Area + Category ──
            SizedBox(height: 10.h),

            // ── Tags ──
            Row(
              children: [
                TagChip(
                  imagePath: "assets/images/speedometer.png",
                  label: a.difficulty,
                ),
                SizedBox(width: 8.w),
                TagChip(
                  imagePath: "assets/images/clock.png",
                  label: a.duration,
                ),
              ],
            ),

            // ── Timer + Controls (inProgress only) ──
            if (a.status == ActivityStatus.inProgress) ...[
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    a.timer ?? '00:00',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2F6EAA),
                    ),
                  ),
                  Row(
                    children: [
                      // ── Check Button ──
                      PrimaryButton(
                        width: 60.w,
                        height: 34.h,
                        borderRadius: 50,
                        backgroundColor: Colors.white,
                        borderColor: Colors.grey.shade300,
                        borderWidth: 1.5,
                        onPressed: () {},
                        child: Image.asset(
                          'assets/images/tick.png',
                          width: 18.w,
                          height: 18.h,
                        ),
                      ),

                      SizedBox(width: 10.w),

                      // ── Play/Pause Button ──
                      PrimaryButton(
                        width: 60.w,
                        height: 34.h,
                        borderRadius: 50,
                        backgroundColor: const Color(0xFF2F6EAA),
                        borderColor: const Color(0xFF2F6EAA),
                        onPressed: () =>
                            setState(() => _isPlaying = !_isPlaying),
                        child: Image.asset(
                          _isPlaying
                              ? 'assets/images/play.png'
                              : 'assets/images/play.png',
                          width: 18.w,
                          height: 18.h,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],

            // ── Timer (completed only) ──
            if (a.status == ActivityStatus.completed) ...[
              SizedBox(height: 10.h),
              Text(
                a.timer ?? '00:00',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF4CAF50),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
