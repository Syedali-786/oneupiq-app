import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/image_selection.dart';

class NotificationCard extends StatelessWidget {
  final NotificationData notification;

  const NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppImage(
            "assets/images/colored_noti.png",
            height: 34,
            width: 34,
          ), // ── Icon ──

          SizedBox(width: 12.w),

          // ── Title + Message ──
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A2E),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  notification.message,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF747474),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationData {
  final String title;
  final String message;

  const NotificationData({required this.title, required this.message});
}

// ── Sample Data ──
const List<NotificationData> notifications = [
  NotificationData(
    title: 'Activity Reminder',
    message:
        'This is an activity reminder. You have been sent this notification to make sure about upcoming activity.',
  ),
  NotificationData(
    title: 'Activity Reminder',
    message:
        'This is an activity reminder. You have been sent this notification to make sure about upcoming activity.',
  ),
  NotificationData(
    title: 'Activity Reminder',
    message:
        'This is an activity reminder. You have been sent this notification to make sure about upcoming activity.',
  ),
  NotificationData(
    title: 'Activity Reminder',
    message:
        'This is an activity reminder. You have been sent this notification to make sure about upcoming activity.',
  ),
  NotificationData(
    title: 'Activity Reminder',
    message:
        'This is an activity reminder. You have been sent this notification to make sure about upcoming activity.',
  ),
  NotificationData(
    title: 'Activity Reminder',
    message:
        'This is an activity reminder. You have been sent this notification to make sure about upcoming activity.',
  ),
];
