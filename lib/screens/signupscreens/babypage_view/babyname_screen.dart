import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';
import 'package:oneupiq/widgets/button.dart';

class NamePage extends StatelessWidget {
  final PageController controller;
  final TextEditingController nameController; // ← add this
  const NamePage({
    super.key,
    required this.controller,
    required this.nameController, // ← add this
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque, // 👈 IMPORTANT
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 25.h),
            Text(
              "What is your baby's name?",
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 30.h),
            CustomTextField(
              controller: nameController, // ← pass controller here
              hintText: "Enter Name",
              fillColor: Colors.transparent,
              hintTextSize: 24.sp,
              hintTextWeight: FontWeight.w600,
              contentPadding: EdgeInsets.only(bottom: 8.h),
            ),
            const Spacer(),
            PrimaryButton(
              text: "Next",
              onPressed: () => controller.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.ease,
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
