import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/contact_us_itemwidget.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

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
                    'Contact Us',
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
                      'Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem Ipsum Lorem.',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xFF747474),
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // ── Contact Items ──
                    ContactItem(
                      imagePath: "assets/images/chattous.png",
                      title: 'Chat to us',
                      subtitle: 'abc@gmail.com',
                      onTap: () {},
                    ),

                    SizedBox(height: 14.h),

                    ContactItem(
                      imagePath: "assets/images/phone.png",
                      title: 'Phone',
                      subtitle: '+13123232323',
                      onTap: () {},
                    ),

                    SizedBox(height: 14.h),

                    ContactItem(
                      imagePath: "assets/images/website.png",
                      title: 'Website',
                      subtitle: 'www.ecofreezelogistics.com',
                      onTap: () {},
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),

            // ── Contact Us Button ──
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
              child: PrimaryButton(
                text: 'Contact Us',
                onPressed: () {
                  Navigator.pop(context);
                  // TODO: Handle contact
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
