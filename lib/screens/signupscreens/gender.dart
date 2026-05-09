import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/progress_bar.dart';
import 'package:oneupiq/widgets/user_card.dart';
import 'package:oneupiq/screens/signupscreens/babyparents.dart';

class WhoUsingScreen extends StatefulWidget {
  const WhoUsingScreen({super.key});

  @override
  State<WhoUsingScreen> createState() => _WhoUsingScreenState();
}

class _WhoUsingScreenState extends State<WhoUsingScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),

            /// Top Bar
            Padding(
              padding: EdgeInsets.only(right: 20.w),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),

                  /// Progress Bar
                  Expanded(
                    child: SegmentedProgressBar(
                      totalSteps: 2,
                      currentStep: 1,
                      height: 6.h,
                      spacing: 6.w,
                    ),
                  ),

                  SizedBox(width: 10.w),

                  /// Skip
                  Text(
                    "Skip",
                    style: TextStyle(fontSize: 14.sp, color: Color(0xFF747474)),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25.h),

            /// Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 29.w),
              child: Text(
                "Who’s going to use this\naccount?",
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
              ),
            ),

            SizedBox(height: 25.h),

            /// Mom Card
            UserCard(
              name: "Mom",
              image: "assets/images/mom 1.png",
              isSelected: selectedIndex == 0,
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionDuration: Duration.zero,
                    reverseTransitionDuration: Duration.zero,
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const BabysParents(),
                  ),
                );
              },
            ),

            SizedBox(height: 19.h),

            /// Dad Card
            UserCard(
              name: "Dad",
              image: "assets/images/father 1.png",
              isSelected: selectedIndex == 1,
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration: Duration.zero,
                      reverseTransitionDuration: Duration.zero,
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const BabysParents(),
                    ),
                  );
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
