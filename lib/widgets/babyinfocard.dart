import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/image_avatar.dart';

class BabyInfoCard extends StatelessWidget {
  final File? image;
  final TextEditingController nameController;
  final TextEditingController dateController;
  final String gender;

  const BabyInfoCard({
    super.key,
    required this.nameController,
    required this.dateController,
    required this.gender,
    this.image,
  });

  String _calculateAge(String dateText) {
    if (dateText.isEmpty) return '-';
    final parts = dateText.split('/');
    if (parts.length != 3) return '-';
    final birthDate = DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
    final days = DateTime.now().difference(birthDate).inDays;
    if (days < 7) return '$days days';
    if (days < 30) {
      final weeks = (days / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'}';
    }
    if (days < 365) {
      final months = (days / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'}';
    }
    final years = (days / 365).floor();
    return '$years ${years == 1 ? 'year' : 'years'}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          // ── Avatar + Name ──
          Row(
            children: [
              ImagePickerAvatar(
                image: image,
                radius: 17,
                onTap: () {},
                iconWidth: 34,
                iconHeight: 34,
              ),
              SizedBox(width: 10.w),
              ValueListenableBuilder(
                valueListenable: nameController,
                builder: (context, value, child) {
                  return Text(
                    nameController.text.trim().isEmpty
                        ? 'Baby'
                        : nameController.text.trim(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ],
          ),

          SizedBox(height: 25.h),

          // ── Gender + Age ──
          Row(
            children: [
              // ── Gender ──
              Image.asset(
                gender == 'Boy'
                    ? "assets/images/boy.png"
                    : "assets/images/girl.png",
                height: 38.h,
                width: 38.w,
              ),
              SizedBox(width: 15.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Gender",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF747474),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    gender.isEmpty ? '-' : gender,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // ── Age ──
              Image.asset("assets/images/kid.png", height: 38.h, width: 38.w),
              SizedBox(width: 15.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Age",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF747474),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: dateController,
                    builder: (context, value, child) {
                      return Text(
                        _calculateAge(dateController.text),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
