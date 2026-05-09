import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/progress_bar.dart';

class StepAppBar extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final bool showSkip;
  final VoidCallback? onSkip;
  final VoidCallback? onBack;
  final int subSteps;
  final int currentSubStep;

  final bool showBackButton; // 👈 NEW

  const StepAppBar({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.showSkip = false,
    this.onSkip,
    this.onBack,
    this.subSteps = 1,
    this.currentSubStep = 0,
    this.showBackButton = true, // 👈 default true
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 20.w),
      child: Row(
        children: [
          // ── Back Button ──
          if (showBackButton)
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              onPressed: onBack ?? () => Navigator.pop(context),
            )
          else
            SizedBox(width: 40.w),
          // ── Progress Bar ──
          Expanded(
            child: SegmentedProgressBar(
              totalSteps: totalSteps,
              currentStep: currentStep,
              subSteps: subSteps,
              currentSubStep: currentSubStep,
              height: 6.h,
              spacing: 6.w,
            ),
          ),

          // ── Skip ──
          if (showSkip) ...[
            SizedBox(width: 10.w),
            GestureDetector(
              onTap: onSkip,
              child: Text(
                "Skip",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF747474),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
