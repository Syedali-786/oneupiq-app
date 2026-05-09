// statusbadge.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/models/activity_model.dart'; // ← add this import

class StatusBadge extends StatelessWidget {
  final ActivityStatus status; // ← change TabStatus to ActivityStatus

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isInProgress =
        status == ActivityStatus.inProgress; // ← ActivityStatus
    final isCompleted = status == ActivityStatus.completed; // ← ActivityStatus

    if (status == ActivityStatus.todo)
      return const SizedBox(); // ← no badge for todo

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isInProgress
            ? const Color(0xFFFF8A14).withOpacity(0.15)
            : const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        isInProgress ? 'In Progress' : 'Completed',
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
          color: isInProgress
              ? const Color(0xFFFF8A14)
              : const Color(0xFF4CAF50),
        ),
      ),
    );
  }
}
