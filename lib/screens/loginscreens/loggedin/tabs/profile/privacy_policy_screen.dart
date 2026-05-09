import 'package:flutter/material.dart';
import "package:oneupiq/widgets/privacy_policy_widget.dart";
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10.h),

            // ── App Bar ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_ios, size: 18.sp),
                  ),

                  Expanded(
                    child: Center(
                      child: Text(
                        "Privacy Policy",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1A1A2E),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 18.w), // balance spacing
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // ── Content ──
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    PolicySection(
                      index: "1.",
                      title: "Lorem ipsum Lorem ipsum",
                    ),
                    PolicySection(
                      index: "2.",
                      title: "Lorem ipsum Lorem ipsum",
                    ),
                    PolicySection(
                      index: "3.",
                      title: "Lorem ipsum Lorem ipsum",
                    ),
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
