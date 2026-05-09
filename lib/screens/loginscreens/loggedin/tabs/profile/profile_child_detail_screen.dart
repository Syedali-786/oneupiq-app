import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/image_selection.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/delete_dialog_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/delete_success_dialog.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/child_edit_screen.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/child_preferences.dart';

class ProfileChildDetailScreen extends StatelessWidget {
  final String childName;
  final String childAge;
  final String childImagePath;

  const ProfileChildDetailScreen({
    super.key,
    required this.childName,
    required this.childAge,
    required this.childImagePath,
  });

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
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'Child Details',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  // ── Delete Icon ──
                  AppImage(
                    'assets/images/trash.png',
                    height: 24.h,
                    width: 24.w,
                    onPressed: () => _showDeleteDialog(context),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  children: [
                    // ── Profile Card ──
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 24.h),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          // ── Avatar ──
                          CircleAvatar(
                            radius: 70.r,
                            backgroundImage: AssetImage(childImagePath),
                          ),

                          SizedBox(height: 12.h),

                          // ── Name ──
                          Text(
                            childName,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1A1A2E),
                            ),
                          ),

                          SizedBox(height: 4.h),

                          // ── Age ──
                          Text(
                            childAge,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xFF747474),
                            ),
                          ),

                          SizedBox(height: 16.h),

                          // ── Edit Button ──
                          PrimaryButton(
                            text: 'Edit',
                            width: 192.w,
                            height: 48.h,
                            backgroundColor: Colors.white,
                            textColor: const Color(0xFF2F6EAA),
                            borderColor: const Color(0xFF2F6EAA),
                            borderWidth: 1.5,
                            borderRadius: 50,
                            textSize: 14,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditChildScreen(
                                    childName: childName,
                                    childImagePath: childImagePath,
                                    dateOfBirth:
                                        '', // pass actual date if available
                                    gender: '',
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // ── Preferences Row ──
                    GestureDetector(
                      onTap: () {
                        // TODO: Navigate to Preferences
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PreferencesScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 16.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/preferences.png', // Replace with actual icon path
                              color: const Color(0xFF2F6EAA),
                              height: 24.h,
                              width: 24.w,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                'Preferences',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Colors.grey.shade400,
                              size: 20.sp,
                            ),
                          ],
                        ),
                      ),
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

  // ── Delete Confirmation Dialog ──
  // In ProfileChildDetailScreen _showDeleteDialog:
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) => DeleteDialog(
        title: 'Delete',
        message: 'Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem',
        onDelete: () {
          // Show success dialog after delete
          showDialog(
            context: context,
            barrierColor: Colors.black.withOpacity(0.5),
            builder: (context) => SuccessDialog(
              title: 'User Deleted',
              message: 'Lorem ipsum Lorem ipsum Lorem ipsum Lorem ipsum Lorem',
            ),
          );

          Future.delayed(const Duration(seconds: 2), () {
            Navigator.pop(context);
            Navigator.pop(context);
          });
        },
      ),
    );
  }
}
