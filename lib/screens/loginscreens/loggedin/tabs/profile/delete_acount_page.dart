import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/image_selection.dart";
import "package:oneupiq/widgets/textfield_widget.dart";
import "package:oneupiq/widgets/button.dart";
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oneupiq/screens/loginscreens/login.dart';

class DeleteAccountPage extends StatelessWidget {
  const DeleteAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF0073AA);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 20.sp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Delete App',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),
                    // Warning Header
                    Row(
                      children: [
                        AppImage(
                          "assets/images/warning.png",
                          width: 23.06.w,
                          height: 20.5.h,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            'Delete your account will:',
                            style: TextStyle(
                              color: primaryBlue,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    // Content Body
                    _buildBodyText(
                      "OneUpIQ helps parents nurture their child's growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.",
                    ),
                    SizedBox(height: 15.h),
                    _buildBodyText(
                      "OneUpIQ helps parents nurture their child's growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.",
                    ),
                    SizedBox(height: 30.h),
                    // Password Label
                    Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1C1F1E),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    // Password Field
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: CustomTextField(
                        hintText: 'Enter your password',
                        hintTextSize: 16.sp,
                        showEyeIcon: true,
                        prefixImagePath: "assets/images/Lock 2.png",
                        prefixImageSize: 24,
                        isPassword: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 14.h,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: PrimaryButton(
                text: "Delete Account",
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();

                  await prefs.clear(); // logout user

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                    (route) => false,
                  );
                },
                backgroundColor: primaryBlue,
                textColor: Colors.white,
                textSize: 16,
                textWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyText(String text) {
    return Text(
      text,
      style: TextStyle(color: Color(0xFF747474), fontSize: 14.sp),
    );
  }
}
