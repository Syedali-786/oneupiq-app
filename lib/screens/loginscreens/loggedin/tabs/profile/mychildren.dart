import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/profile/profile_child_detail_screen.dart';
import 'package:oneupiq/models/profile_child_detaildata.dart';

class ProfileMyChildrenScreen extends StatelessWidget {
  const ProfileMyChildrenScreen({super.key});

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
                    'My Child',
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

            // ── Children List ──
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: profileChildren.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  return PrimaryButton(
                    height: 70.h,
                    alignment: MainAxisAlignment.start,
                    textAlign: TextAlign.start,
                    borderRadius: 10.r,
                    borderColor: Color(0xFFFFFFFF),
                    imagePath: profileChildren[index].imagePath,
                    text: profileChildren[index].name,
                    backgroundColor: Color(0xFFFFFFFF),
                    textSize: 16.sp,
                    textColor: Colors.black,
                    imageSize: 34,
                    paddingLeft: 18,
                    paddingRight: 23,
                    showArrow: true,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfileChildDetailScreen(
                            childName: profileChildren[index].name,
                            childAge: profileChildren[index]
                                .age, // ← add age to your model
                            childImagePath: profileChildren[index].imagePath,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────
// ── Data Model ──
// // ────────────────────────────────────────────────
// class _ProfileChildData {
//   final String name;
//   final String imagePath;

//   const _ProfileChildData({required this.name, required this.imagePath});
// }

// // ── Sample Data ──
// const List<_ProfileChildData> _profileChildren = [
//   _ProfileChildData(name: 'Adrian', imagePath: 'assets/images/adrian.png'),
//   _ProfileChildData(name: 'Ema', imagePath: 'assets/images/aaron.png'),
//   _ProfileChildData(name: 'Brian', imagePath: 'assets/images/colin.png'),
// ];
