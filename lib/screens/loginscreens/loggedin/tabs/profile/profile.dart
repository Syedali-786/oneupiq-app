import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/image_selection.dart";
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/edit.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/mychildren.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/feedback_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/contact_us_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/privacy_policy_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/delete_acount_page.dart';
import "package:oneupiq/widgets/profile_menu.dart";
import 'package:shared_preferences/shared_preferences.dart';
import "package:oneupiq/widgets/about_term_widget.dart";
import "package:oneupiq/screens/loginscreens/login.dart";

const List<String> _paragraphs = [
  'OneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.OneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities.',
  'OneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.\nOneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.',
  'OneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.\nOneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.\nOneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests.',
  'OneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.\nOneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.',
];

class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final File? userImage;

  const ProfileScreen({
    super.key,
    this.userName = 'Jennifer T',
    this.userEmail = 'jennifert@gmail.com',
    this.userImage,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _activityReminders = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 8.h),

        // ── Title ──
        Text(
          'Profile',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
        ),

        SizedBox(height: 16.h),

        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                // ── Profile Card ──
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.center, // ← center vertically
                    children: [
                      // ── Avatar ──
                      CircleAvatar(
                        radius: 45.r, // ← smaller radius
                        backgroundColor: const Color(0xFFD9E6F5),
                        backgroundImage: widget.userImage != null
                            ? FileImage(widget.userImage!)
                            : null,
                        child: widget.userImage == null
                            ? Icon(
                                Icons.person,
                                size: 30.sp,
                                color: const Color(0xFF2F6EAA),
                              )
                            : null,
                      ),

                      SizedBox(width: 14.w),

                      // ── Name + Email ──
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.userName,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              widget.userEmail,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: const Color(0xFF747474),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ── Edit Icon ──
                      AppImage(
                        'assets/images/edit.png',
                        width: 24.w,
                        height: 24.h,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfileScreen(
                                userName: widget.userName,
                                userImage: widget.userImage,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 14.h),

                // ── Menu Items ──
                ProfileMenuItem(
                  imagePath: "assets/images/nav_child_active.png",
                  imageSize: 24,
                  label: 'My Children',
                  showArrow: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfileMyChildrenScreen(),
                      ),
                    );
                  },
                ),

                SizedBox(height: 25.h),

                // ── Activity Reminders (with toggle) ──
                Container(
                  height: 54.h,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 14.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Row(
                    children: [
                      AppImage(
                        'assets/images/activityreminder.png',
                        width: 24.w,
                        height: 24.h,
                      ),
                      SizedBox(width: 14.w),
                      Expanded(
                        child: Text(
                          'Activity Reminders',
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Switch(
                        value: _activityReminders,
                        onChanged: (val) =>
                            setState(() => _activityReminders = val),
                        activeColor: Colors.white,
                        activeTrackColor: const Color(0xFF2F6EAA),
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.grey.shade300,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25.h),

                ProfileMenuItem(
                  imagePath: "assets/images/feedback.png",
                  imageSize: 24,
                  label: 'Feedback',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FeedbackScreen()),
                    );
                  },
                ),

                SizedBox(height: 25.h),

                ProfileMenuItem(
                  imagePath: "assets/images/contactus.png",
                  imageSize: 24,
                  label: 'Contact Us',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ContactUsScreen(),
                      ),
                    );
                  },
                ),

                SizedBox(height: 25.h),

                ProfileMenuItem(
                  imagePath: "assets/images/aboutapp.png",
                  imageSize: 24,
                  label: 'About App',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TextContentScreen(
                          title: 'About App',
                          paragraphs: [
                            'OneUpIQ helps parents nurture their child\'s growth with fun, research-backed activities tailored to age, abilities, and interests. Track progress, explore daily play ideas, and watch your child build confidence — one small step at a time.',
                          ],
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 25.h),

                ProfileMenuItem(
                  imagePath: "assets/images/privacypolicy.png",
                  imageSize: 24,
                  label: 'Privacy Policy',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PrivacyPolicyScreen(),
                      ),
                    );
                  },
                ),

                SizedBox(height: 25.h),

                ProfileMenuItem(
                  imagePath: "assets/images/termofuse.png",
                  imageSize: 24,
                  label: 'Terms of Use',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TextContentScreen(
                          title: 'Terms of Use',
                          paragraphs: _paragraphs,
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 25.h),

                ProfileMenuItem(
                  icon: Icons.logout,
                  label: 'Log Out',
                  onTap: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();

                    await prefs.setBool(
                      "isLoggedIn",
                      false,
                    ); // 🔥 THIS IS THE KEY LINE
                    await prefs.remove("email"); // optional cleanup

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  },
                ),
                SizedBox(height: 25.h),

                ProfileMenuItem(
                  imagePath: "assets/images/deleteaccount.png",
                  imageSize: 24,
                  label: 'Delete Account',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DeleteAccountPage(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 25.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
