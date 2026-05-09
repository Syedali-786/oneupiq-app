import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:oneupiq/widgets/button.dart";
import "package:oneupiq/widgets/plan_card_widget.dart";
import "package:oneupiq/screens/signupscreens/gender_pageview.dart";

class Subscription extends StatefulWidget {
  const Subscription({super.key});
  @override
  State<Subscription> createState() => _SubscriptionState();
}

class _SubscriptionState extends State<Subscription> {
  int selectedPlan = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              // height: 507.h,
              // width: 430.w,
              child: Image.asset(
                'assets/images/subscription_pic.png',
                fit: BoxFit.fill,
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.sp),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    "assets/images/premium.png",
                    // height: 37.63.h,
                    width: 184.14.w,
                  ),
                  SizedBox(height: 20.h),
                  Image.asset(
                    "assets/images/Upgrade Your Plan.png",
                    height: 30.h,
                    width: 368.w,
                  ),
                  SizedBox(height: 35.h),

                  PlanCard(
                    title: "Monthly",
                    price: "\$ 70.00",
                    weeklyPrice: "\$ 18.00 / week",
                    tag: "🔥 Popular",
                    isSelected: selectedPlan == 0,
                    onTap: () {
                      setState(() {
                        selectedPlan = 0;
                      });
                    },
                  ),
                  SizedBox(height: 20.h),
                  PlanCard(
                    title: "Weekly",
                    price: "\$ 44.00",
                    weeklyPrice: "\$ 18.00 / week",
                    tag: "30% OFF",
                    isSelected: selectedPlan == 1,
                    onTap: () {
                      setState(() {
                        selectedPlan = 1;
                      });
                    },
                  ),
                  SizedBox(height: 35.h),
                  PrimaryButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PageViewExample(),
                        ),
                      );
                    },
                    text: "Subscribe",
                  ),
                  SizedBox(height: 23.h),
                  Text(
                    "Term of Use | Privacy Policy",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF747474),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
