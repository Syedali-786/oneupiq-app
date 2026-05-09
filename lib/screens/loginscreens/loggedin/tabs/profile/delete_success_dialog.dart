import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/image_selection.dart';

class SuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onDismiss;

  const SuccessDialog({
    super.key,
    this.title = 'User Deleted',
    this.message = 'Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem',
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(vertical: 29.h, horizontal: 14.w),
      child: SizedBox(
        width: 389.w,
        child: Padding(
          padding: EdgeInsets.all(28.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Success Ring + Check Icon ──
              Center(
                child: AppImage(
                  'assets/images/pass_tick.png',
                  height: 160.h,
                  width: 160.w,
                ),
              ),
              SizedBox(height: 20.h),

              // ── Title ──
              Text(
                title,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A2E),
                ),
              ),

              SizedBox(height: 10.h),

              // ── Message ──
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF747474),
                  height: 1.5,
                ),
              ),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }
}
