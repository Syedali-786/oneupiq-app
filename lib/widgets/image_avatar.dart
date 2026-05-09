import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImagePickerAvatar extends StatelessWidget {
  final File? image;
  final VoidCallback onTap;
  final double radius;
  final Color backgroundColor;
  final double iconWidth; // ← add this
  final double iconHeight; // ← add this

  const ImagePickerAvatar({
    super.key,
    required this.image,
    required this.onTap,
    this.radius = 65,
    this.backgroundColor = const Color(0xFFD9E6F5),
    this.iconWidth = 34, // ← default keeps existing size
    this.iconHeight = 34, // ← default keeps existing size
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: radius.r,
        backgroundColor: backgroundColor,
        backgroundImage: image != null ? FileImage(image!) : null,
        child: image == null
            ? Image.asset(
                "assets/images/Camera.png",
                height: iconHeight.h, // ← uses param
                width: iconWidth.w, // ← uses param
              )
            : null,
      ),
    );
  }
}
