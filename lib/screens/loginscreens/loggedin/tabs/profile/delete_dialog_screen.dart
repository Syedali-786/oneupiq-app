import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';

class DeleteDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onDelete;
  final VoidCallback? onCancel;

  const DeleteDialog({
    super.key,
    this.title = 'Delete',
    this.message = 'Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem',
    required this.onDelete,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 29.h, horizontal: 23.w),
        child: SizedBox(
          width: 389.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Title ──
              Text(
                title,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A2E),
                ),
              ),

              SizedBox(height: 12.h),

              // ── Message ──
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: const Color(0xFF747474),
                  height: 1.5,
                ),
              ),

              SizedBox(height: 24.h),

              // ── Buttons ──
              Row(
                children: [
                  // ── Cancel ──
                  Expanded(
                    child: PrimaryButton(
                      text: 'Cancel',
                      height: 48.h,
                      borderRadius: 50,
                      backgroundColor: Colors.white,
                      textColor: const Color(0xFF1A1A2E),
                      borderColor: Colors.grey.shade300,
                      onPressed: () {
                        Navigator.pop(context);
                        onCancel?.call();
                      },
                    ),
                  ),

                  SizedBox(width: 18.w),

                  // ── Delete ──
                  Expanded(
                    child: PrimaryButton(
                      text: 'Delete',
                      height: 48.h,
                      borderRadius: 50,
                      backgroundColor: Color(0xFFFF4545),
                      textColor: Colors.white,
                      borderColor: Color(0xFFFF4545),
                      onPressed: () {
                        Navigator.pop(context);
                        onDelete();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
