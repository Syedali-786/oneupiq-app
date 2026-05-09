import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/delete_success_dialog.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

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
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'Feedback',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(width: 40.w),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // ── Scrollable Content ──
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Subtitle ──
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse elementum dictum augue et',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xFF747474),
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // ── Description Label ──
                    Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A2E),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: _descriptionController,
                      hintText: 'Enter your feedback here',
                      maxLines: 6,
                      height: 111.h,
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
              child: PrimaryButton(
                text: 'Send Feedback',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) =>
                        SuccessDialog(title: 'Feedback Submitted'),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.pop(context); // close dialog
                    Navigator.pop(context); // go back to previous screen
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
